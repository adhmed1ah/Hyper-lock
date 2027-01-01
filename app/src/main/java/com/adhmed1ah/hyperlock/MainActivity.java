package com.adhmed1ah.hyperlock;

import static android.content.pm.PackageManager.PERMISSION_GRANTED;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ActivityNotFoundException;
import android.content.ComponentName;
import android.content.Intent;
import android.content.ServiceConnection;
import android.graphics.Color;
import android.graphics.Typeface;
import android.media.AudioManager;
import android.os.Bundle;
import android.os.IBinder;
import android.os.RemoteException;
import android.provider.Settings;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextView;
import android.widget.Toast;

import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

import rikka.shizuku.Shizuku;

public class MainActivity extends Activity {
    private static final int BACKGROUND = Color.rgb(17, 17, 17);
    private static final int SURFACE = Color.rgb(31, 31, 31);
    private static final int MUTED = Color.rgb(166, 166, 166);
    private static final int ACCENT = Color.rgb(183, 243, 107);
    private static final int SHIZUKU_PERMISSION_REQUEST = 701;

    private final ExecutorService worker = Executors.newSingleThreadExecutor();
    private LinearLayout moduleContainer;
    private ISystemSettingsService systemSettingsService;
    private String pendingClockFormat;
    private boolean serviceBinding;

    private final Shizuku.OnRequestPermissionResultListener permissionListener =
            (requestCode, grantResult) -> {
                if (requestCode != SHIZUKU_PERMISSION_REQUEST) {
                    return;
                }
                if (grantResult == PERMISSION_GRANTED) {
                    bindSettingsService();
                } else {
                    showMessage("لم تمنح Hyper Lock صلاحية Shizuku.");
                }
            };

    private final ServiceConnection settingsConnection = new ServiceConnection() {
        @Override
        public void onServiceConnected(ComponentName name, IBinder binder) {
            systemSettingsService = ISystemSettingsService.Stub.asInterface(binder);
            serviceBinding = false;
            applyPendingClockFormat();
        }

        @Override
        public void onServiceDisconnected(ComponentName name) {
            systemSettingsService = null;
            serviceBinding = false;
        }
    };

    private final Shizuku.OnBinderDeadListener binderDeadListener = () -> {
        systemSettingsService = null;
        serviceBinding = false;
        runOnUiThread(() -> showMessage("Shizuku غير متصل. شغّله ثم أعد المحاولة."));
    };

    private final Shizuku.OnBinderReceivedListener binderReceivedListener = () -> {
        if (pendingClockFormat != null) {
            runOnUiThread(() -> requestClockFormat(pendingClockFormat));
        }
    };

    private final Shizuku.UserServiceArgs settingsServiceArgs =
            new Shizuku.UserServiceArgs(new ComponentName(
                    BuildConfig.APPLICATION_ID, SystemSettingsService.class.getName()))
                    .daemon(false)
                    .processNameSuffix("settings")
                    .debuggable(BuildConfig.DEBUG)
                    .version(BuildConfig.VERSION_CODE);

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        getWindow().setStatusBarColor(BACKGROUND);
        getWindow().setNavigationBarColor(BACKGROUND);
        Shizuku.addRequestPermissionResultListener(permissionListener);
        Shizuku.addBinderReceivedListenerSticky(binderReceivedListener);
        Shizuku.addBinderDeadListener(binderDeadListener);
        renderScreen();
    }

    @Override
    protected void onDestroy() {
        Shizuku.removeRequestPermissionResultListener(permissionListener);
        Shizuku.removeBinderReceivedListener(binderReceivedListener);
        Shizuku.removeBinderDeadListener(binderDeadListener);
        if (serviceBinding || systemSettingsService != null) {
            try {
                Shizuku.unbindUserService(settingsServiceArgs, settingsConnection, true);
            } catch (RuntimeException exception) {
                android.util.Log.w("HyperLock", "Could not stop the Shizuku service", exception);
            }
        }
        worker.shutdownNow();
        super.onDestroy();
    }

    private void renderScreen() {
        LinearLayout page = new LinearLayout(this);
        page.setOrientation(LinearLayout.VERTICAL);
        page.setLayoutDirection(View.LAYOUT_DIRECTION_LTR);
        page.setPadding(dp(20), dp(12), dp(20), dp(12));
        page.setBackgroundColor(BACKGROUND);

        LinearLayout header = new LinearLayout(this);
        header.setGravity(Gravity.CENTER_VERTICAL);
        TextView title = text("Hyper Lock", 30, Color.WHITE, true);
        header.addView(title, new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1));

        Button help = new Button(this);
        help.setText("↓");
        help.setTextSize(30);
        help.setTextColor(Color.WHITE);
        help.setAllCaps(false);
        help.setMinWidth(dp(52));
        help.setBackgroundColor(Color.TRANSPARENT);
        help.setContentDescription("تعليمات Shizuku");
        header.addView(help);
        help.setOnClickListener(view -> showShizukuHelp());
        page.addView(header, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(86)));

        ScrollView scroll = new ScrollView(this);
        LinearLayout list = new LinearLayout(this);
        list.setOrientation(LinearLayout.VERTICAL);
        list.setPadding(dp(12), dp(8), dp(12), dp(8));
        list.setBackgroundColor(SURFACE);
        scroll.addView(list);

        addModule(list, "تنسيق الساعة", R.drawable.ic_clock_style,
                "12 / 24 ساعة عبر Shizuku", this::showClockOptions);
        addModule(list, "شريط الحالة", R.drawable.ic_status_bar,
                "إعدادات النظام المتاحة دون root", this::showStatusBarInfo);
        addModule(list, "لوحة الصوت", R.drawable.ic_sound_panel,
                "تحكم فعلي بمستويات صوت الجهاز", this::showVolumePanel);
        addModule(list, "إشعارات Hyper Lock", R.drawable.ic_notification_history,
                "إعدادات إشعارات التطبيق", this::openNotificationSettings);
        page.addView(scroll, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1));

        TextView note = text("تخصيص شكل System UI يحتاج root وLSPosed",
                12, MUTED, false);
        note.setGravity(Gravity.CENTER);
        note.setPadding(dp(8), dp(12), dp(8), dp(6));
        page.addView(note);
        setContentView(page);
    }

    private void addModule(LinearLayout list, String title, int iconResource,
                           String subtitle, Runnable action) {
        LinearLayout row = new LinearLayout(this);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setLayoutDirection(View.LAYOUT_DIRECTION_LTR);
        row.setMinimumHeight(dp(104));
        row.setPadding(dp(14), dp(10), dp(14), dp(10));

        ImageView icon = new ImageView(this);
        icon.setImageResource(iconResource);
        row.addView(icon, new LinearLayout.LayoutParams(dp(68), dp(68)));

        LinearLayout labels = new LinearLayout(this);
        labels.setOrientation(LinearLayout.VERTICAL);
        labels.setPadding(dp(18), 0, 0, 0);
        labels.addView(text(title, 19, Color.WHITE, false));
        TextView detail = text(subtitle, 12, MUTED, false);
        LinearLayout.LayoutParams detailParams = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        detailParams.topMargin = dp(4);
        labels.addView(detail, detailParams);
        row.addView(labels, new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1));

        row.setContentDescription(title + ". " + subtitle);
        row.setOnClickListener(view -> action.run());
        list.addView(row);
    }

    private void showClockOptions() {
        String[] options = {"استخدام إعداد النظام", "تنسيق 12 ساعة", "تنسيق 24 ساعة"};
        String[] values = {"auto", "12", "24"};
        new AlertDialog.Builder(this)
                .setTitle("تنسيق الساعة")
                .setItems(options, (dialog, which) -> requestClockFormat(values[which]))
                .setNegativeButton("إلغاء", null)
                .show();
    }

    private void requestClockFormat(String format) {
        pendingClockFormat = format;
        if (!Shizuku.pingBinder()) {
            showShizukuHelp();
            return;
        }
        try {
            if (Shizuku.checkSelfPermission() == PERMISSION_GRANTED) {
                bindSettingsService();
            } else {
                Shizuku.requestPermission(SHIZUKU_PERMISSION_REQUEST);
            }
        } catch (IllegalStateException | SecurityException exception) {
            showMessage("تعذر الاتصال بـ Shizuku. تأكد من تشغيله ثم أعد المحاولة.");
        }
    }

    private void bindSettingsService() {
        if (pendingClockFormat == null || serviceBinding || systemSettingsService != null) {
            if (systemSettingsService != null) {
                applyPendingClockFormat();
            }
            return;
        }
        try {
            serviceBinding = true;
            Shizuku.bindUserService(settingsServiceArgs, settingsConnection);
        } catch (RuntimeException exception) {
            serviceBinding = false;
            showMessage("تعذر تشغيل خدمة Shizuku: " + exception.getMessage());
        }
    }

    private void applyPendingClockFormat() {
        if (systemSettingsService == null || pendingClockFormat == null) {
            return;
        }
        String format = pendingClockFormat;
        pendingClockFormat = null;
        worker.execute(() -> {
            try {
                String result = systemSettingsService.setClockFormat(format);
                runOnUiThread(() -> showMessage(result));
            } catch (RemoteException exception) {
                runOnUiThread(() -> showMessage(
                        "فشل تعديل تنسيق الساعة عبر Shizuku: " + exception.getMessage()));
            }
        });
    }

    private void showStatusBarInfo() {
        new AlertDialog.Builder(this)
                .setTitle("شريط الحالة")
                .setMessage("يمكن تغيير تنسيق الساعة 12/24 من وحدة «تنسيق الساعة». " +
                        "تغيير موضع الساعة أو شكل الأيقونات أو ألوان شريط الحالة يحتاج " +
                        "وحدة تعديل System UI بصلاحيات root وLSPosed؛ Shizuku عبر ADB لا يكفي.")
                .setPositiveButton("فتح إعدادات الشاشة", (dialog, which) ->
                        launchSettings(Settings.ACTION_DISPLAY_SETTINGS))
                .setNegativeButton("حسنًا", null)
                .show();
    }

    private void showVolumePanel() {
        AudioManager audio = (AudioManager) getSystemService(AUDIO_SERVICE);
        if (audio == null) {
            showMessage("تعذر الوصول إلى إعدادات الصوت في هذا الجهاز.");
            return;
        }

        LinearLayout content = new LinearLayout(this);
        content.setOrientation(LinearLayout.VERTICAL);
        content.setPadding(dp(22), dp(8), dp(22), dp(4));
        addVolumeSlider(content, audio, "الوسائط", AudioManager.STREAM_MUSIC);
        addVolumeSlider(content, audio, "نغمة الرنين", AudioManager.STREAM_RING);
        addVolumeSlider(content, audio, "المنبّه", AudioManager.STREAM_ALARM);
        new AlertDialog.Builder(this)
                .setTitle("لوحة الصوت")
                .setView(content)
                .setPositiveButton("تم", null)
                .show();
    }

    private void addVolumeSlider(LinearLayout container, AudioManager audio,
                                 String label, int stream) {
        TextView title = text(label, 15, Color.WHITE, false);
        LinearLayout.LayoutParams titleParams = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        titleParams.topMargin = dp(12);
        container.addView(title, titleParams);

        SeekBar slider = new SeekBar(this);
        slider.setMax(audio.getStreamMaxVolume(stream));
        slider.setProgress(audio.getStreamVolume(stream));
        slider.setProgressTintList(android.content.res.ColorStateList.valueOf(ACCENT));
        slider.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override
            public void onProgressChanged(SeekBar seekBar, int progress, boolean fromUser) {
                if (fromUser) {
                    audio.setStreamVolume(stream, progress, 0);
                }
            }

            @Override
            public void onStartTrackingTouch(SeekBar seekBar) {
            }

            @Override
            public void onStopTrackingTouch(SeekBar seekBar) {
            }
        });
        container.addView(slider);
    }

    private void openNotificationSettings() {
        Intent intent = new Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS)
                .putExtra(Settings.EXTRA_APP_PACKAGE, getPackageName());
        try {
            startActivity(intent);
        } catch (ActivityNotFoundException exception) {
            showMessage("إعدادات إشعارات التطبيق غير متاحة على هذا الجهاز.");
        }
    }

    private void launchSettings(String action) {
        try {
            startActivity(new Intent(action));
        } catch (ActivityNotFoundException exception) {
            showMessage("إعداد النظام المطلوب غير متاح على هذا الجهاز.");
        }
    }

    private void showShizukuHelp() {
        new AlertDialog.Builder(this)
                .setTitle("يلزم تشغيل Shizuku")
                .setMessage("ثبّت Shizuku وشغّله من Wireless debugging، ثم ارجع إلى Hyper Lock " +
                        "ووافق على طلب الصلاحية. تشغيل Shizuku عبر ADB يتوقف بعد إعادة تشغيل الهاتف.")
                .setPositiveButton("فتح Shizuku", (dialog, which) -> {
                    Intent launch = getPackageManager()
                            .getLaunchIntentForPackage("moe.shizuku.privileged.api");
                    if (launch != null) {
                        startActivity(launch);
                    } else {
                        openUrl("https://shizuku.rikka.app/download/");
                    }
                })
                .setNegativeButton("حسنًا", null)
                .show();
    }

    private void openUrl(String url) {
        try {
            startActivity(new Intent(Intent.ACTION_VIEW, android.net.Uri.parse(url)));
        } catch (ActivityNotFoundException exception) {
            showMessage("تعذر فتح رابط التنزيل.");
        }
    }

    private void showMessage(String message) {
        Toast.makeText(this, message, Toast.LENGTH_LONG).show();
    }

    private TextView text(String value, int sizeSp, int color, boolean bold) {
        TextView view = new TextView(this);
        view.setText(value);
        view.setTextSize(sizeSp);
        view.setTextColor(color);
        if (bold) {
            view.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
        }
        view.setTextDirection(View.TEXT_DIRECTION_FIRST_STRONG);
        return view;
    }

    private int dp(int value) {
        return Math.round(value * getResources().getDisplayMetrics().density);
    }
}
