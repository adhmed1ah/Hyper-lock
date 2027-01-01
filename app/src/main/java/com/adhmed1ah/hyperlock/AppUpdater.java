package com.adhmed1ah.hyperlock;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.DownloadManager;
import android.content.Context;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.os.Environment;
import android.widget.Toast;

import org.json.JSONObject;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

final class AppUpdater {
    private static final String RELEASE_API =
            "https://api.github.com/repos/adhmed1ah/Hyper-lock/releases/latest";
    private static final String APK_ASSET_NAME = "hyper-lock.apk";
    private static final String PREFS = "app_updates";
    private static final long CHECK_INTERVAL_MS = 24 * 60 * 60 * 1000L;
    private static final ExecutorService EXECUTOR = Executors.newSingleThreadExecutor();
    private static final Handler MAIN_THREAD = new Handler(Looper.getMainLooper());

    private AppUpdater() {
    }

    static void check(Activity activity, boolean userInitiated) {
        android.content.SharedPreferences preferences =
                activity.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
        long lastCheck = preferences.getLong("last_check", 0);
        if (!userInitiated && System.currentTimeMillis() - lastCheck < CHECK_INTERVAL_MS) {
            return;
        }
        preferences.edit().putLong("last_check", System.currentTimeMillis()).apply();

        EXECUTOR.execute(() -> {
            try {
                Release release = fetchLatestRelease();
                if (release == null
                        || compareVersions(release.version, BuildConfig.VERSION_NAME) <= 0) {
                    if (userInitiated) {
                        showMessage(activity, "لا يوجد إصدار أحدث منشور حاليًا.");
                    }
                    return;
                }
                MAIN_THREAD.post(() -> showUpdateDialog(activity, release));
            } catch (Exception exception) {
                if (userInitiated) {
                    showMessage(activity, "تعذّر التحقق من التحديث. تحقق من اتصال الإنترنت.");
                }
            }
        });
    }

    private static Release fetchLatestRelease() throws Exception {
        HttpURLConnection connection =
                (HttpURLConnection) new URL(RELEASE_API).openConnection();
        connection.setRequestMethod("GET");
        connection.setConnectTimeout(10000);
        connection.setReadTimeout(10000);
        connection.setRequestProperty("Accept", "application/vnd.github+json");
        connection.setRequestProperty("User-Agent", "Hyper-Lock-Android");
        try {
            int responseCode = connection.getResponseCode();
            if (responseCode == HttpURLConnection.HTTP_NOT_FOUND) {
                return null;
            }
            if (responseCode != HttpURLConnection.HTTP_OK) {
                throw new IllegalStateException("GitHub release lookup failed");
            }
            StringBuilder response = new StringBuilder();
            try (BufferedReader reader = new BufferedReader(
                    new InputStreamReader(connection.getInputStream()))) {
                String line;
                while ((line = reader.readLine()) != null) {
                    response.append(line);
                }
            }
            JSONObject release = new JSONObject(response.toString());
            String version = release.optString("tag_name", "").replaceFirst("^[vV]", "");
            String downloadUrl = null;
            org.json.JSONArray assets = release.optJSONArray("assets");
            if (assets != null) {
                for (int i = 0; i < assets.length(); i++) {
                    JSONObject asset = assets.getJSONObject(i);
                    if (APK_ASSET_NAME.equals(asset.optString("name"))) {
                        downloadUrl = asset.optString("browser_download_url", null);
                        break;
                    }
                }
            }
            if (version.isEmpty() || downloadUrl == null || downloadUrl.isEmpty()) {
                if (!version.isEmpty()) {
                    throw new IllegalStateException("Latest release has no update APK");
                }
                return null;
            }
            return new Release(version, downloadUrl);
        } finally {
            connection.disconnect();
        }
    }

    private static int compareVersions(String first, String second) {
        String[] firstParts = first.split("\\.");
        String[] secondParts = second.split("\\.");
        int count = Math.max(firstParts.length, secondParts.length);
        for (int i = 0; i < count; i++) {
            int firstPart = i < firstParts.length ? parseVersionPart(firstParts[i]) : 0;
            int secondPart = i < secondParts.length ? parseVersionPart(secondParts[i]) : 0;
            if (firstPart != secondPart) {
                return Integer.compare(firstPart, secondPart);
            }
        }
        return 0;
    }

    private static int parseVersionPart(String part) {
        int end = 0;
        while (end < part.length() && Character.isDigit(part.charAt(end))) {
            end++;
        }
        if (end == 0) {
            return 0;
        }
        try {
            return Integer.parseInt(part.substring(0, end));
        } catch (NumberFormatException exception) {
            return 0;
        }
    }

    private static void showUpdateDialog(Activity activity, Release release) {
        if (activity.isFinishing() || activity.isDestroyed()) {
            return;
        }
        new AlertDialog.Builder(activity)
                .setTitle("يتوفر تحديث جديد")
                .setMessage("الإصدار " + release.version
                        + " جاهز للتنزيل. سيحدّث النسخة الحالية ويحفظ بياناتها إذا كان "
                        + "توقيع APK مطابقًا. سيطلب Android تأكيد التثبيت.")
                .setPositiveButton("تنزيل التحديث", (dialog, which) ->
                        downloadUpdate(activity, release))
                .setNegativeButton("لاحقًا", null)
                .show();
    }

    private static void downloadUpdate(Activity activity, Release release) {
        DownloadManager manager =
                (DownloadManager) activity.getSystemService(Context.DOWNLOAD_SERVICE);
        DownloadManager.Request request = new DownloadManager.Request(
                Uri.parse(release.downloadUrl));
        request.setTitle("تحديث Hyper Lock " + release.version);
        request.setDescription("اكتمل التنزيل؟ افتح إشعار التنزيل لبدء التثبيت.");
        request.setMimeType("application/vnd.android.package-archive");
        request.setNotificationVisibility(
                DownloadManager.Request.VISIBILITY_VISIBLE_NOTIFY_COMPLETED);
        request.setDestinationInExternalPublicDir(Environment.DIRECTORY_DOWNLOADS,
                "hyper-lock-" + release.version + ".apk");
        manager.enqueue(request);
        Toast.makeText(activity, "بدأ تنزيل التحديث. افتح إشعار التنزيل عند اكتماله.",
                Toast.LENGTH_LONG).show();
    }

    private static void showMessage(Activity activity, String message) {
        MAIN_THREAD.post(() -> {
            if (!activity.isFinishing() && !activity.isDestroyed()) {
                Toast.makeText(activity, message, Toast.LENGTH_LONG).show();
            }
        });
    }

    private static final class Release {
        final String version;
        final String downloadUrl;

        Release(String version, String downloadUrl) {
            this.version = version;
            this.downloadUrl = downloadUrl;
        }
    }
}
