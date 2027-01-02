package com.adhmed1ah.hyperlock;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.Typeface;
import android.media.AudioManager;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.provider.Settings;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextView;
import android.widget.Toast;

public class MainActivity extends Activity {
    private static final int BACKGROUND = Color.rgb(246, 246, 255);
    private static final int SURFACE = Color.rgb(255, 255, 255);
    private static final int MUTED = Color.rgb(102, 108, 132);
    private static final int ACCENT = Color.rgb(84, 69, 244);
    private LinearLayout moduleContainer;
    private TextView emptySearchResult;
    private boolean splashShown;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        getWindow().setStatusBarColor(BACKGROUND);
        getWindow().setNavigationBarColor(BACKGROUND);
        int systemUiVisibility = View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR;
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            systemUiVisibility |= View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR;
        }
        getWindow().getDecorView().setSystemUiVisibility(systemUiVisibility);
        showBrandSplash();
    }

    private void showBrandSplash() {
        splashShown = true;
        BrandSplashView splash = new BrandSplashView(this);
        setContentView(splash);
        splash.postDelayed(() -> {
            if (!isFinishing() && splashShown) {
                splashShown = false;
                renderScreen();
            }
        }, 1700);
    }

    private void renderScreen() {
        LinearLayout page = new LinearLayout(this);
        page.setOrientation(LinearLayout.VERTICAL);
        page.setLayoutDirection(View.LAYOUT_DIRECTION_LTR);
        page.setPadding(dp(20), dp(12), dp(20), dp(12));
        page.setBackgroundColor(BACKGROUND);

        LinearLayout header = new LinearLayout(this);
        header.setGravity(Gravity.CENTER_VERTICAL);
        LinearLayout titleBlock = new LinearLayout(this);
        titleBlock.setOrientation(LinearLayout.VERTICAL);
        titleBlock.addView(text("Hyper Lock", 28, Color.rgb(31, 35, 57), true));
        titleBlock.addView(text("تخصيص هاتفك، وحدةً بعد وحدة", 13, MUTED, false));
        header.addView(titleBlock, new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1));

        Button updates = new Button(this);
        updates.setText("↻");
        updates.setTextSize(24);
        updates.setTextColor(Color.rgb(52, 56, 91));
        updates.setAllCaps(false);
        updates.setMinWidth(dp(52));
        updates.setBackgroundColor(Color.TRANSPARENT);
        updates.setContentDescription("التحقق من التحديثات");
        header.addView(updates);
        updates.setOnClickListener(view -> AppUpdater.check(this, true));

        Button settings = new Button(this);
        settings.setText("⚙");
        settings.setTextSize(24);
        settings.setTextColor(Color.rgb(52, 56, 91));
        settings.setAllCaps(false);
        settings.setMinWidth(dp(52));
        settings.setBackgroundColor(Color.TRANSPARENT);
        settings.setContentDescription("إعداد التاريخ والوقت");
        header.addView(settings);
        settings.setOnClickListener(view -> openDateSettings());
        page.addView(header, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(76)));

        EditText search = new EditText(this);
        search.setSingleLine(true);
        search.setTextSize(15);
        search.setTextColor(Color.rgb(31, 35, 57));
        search.setHintTextColor(MUTED);
        search.setHint("ابحث عن وحدة");
        search.setPadding(dp(16), 0, dp(16), 0);
        search.setBackground(rounded(SURFACE, 16));
        search.setContentDescription("البحث عن وحدة");
        LinearLayout.LayoutParams searchParams = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(52));
        searchParams.topMargin = dp(8);
        searchParams.bottomMargin = dp(12);
        page.addView(search, searchParams);

        ScrollView scroll = new ScrollView(this);
        scroll.setFillViewport(true);
        scroll.setClipToPadding(false);
        LinearLayout list = new LinearLayout(this);
        list.setOrientation(LinearLayout.VERTICAL);
        list.setPadding(0, dp(4), 0, dp(8));
        moduleContainer = list;
        scroll.addView(list);

        addSectionHeading(list, "وحدات Hyper Lock");
        addModule(list, "تنسيق الساعة", R.drawable.ic_clock_style,
                "اختيار التنسيق من إعدادات Android", this::showClockOptions);
        addModule(list, "شريط الحالة", R.drawable.ic_status_bar,
                "فتح إعدادات الشاشة المتاحة", this::showStatusBarInfo);
        addModule(list, "لوحة الصوت", R.drawable.ic_sound_panel,
                "تحكم فعلي بمستويات صوت الجهاز", this::showVolumePanel);
        addModule(list, "إشعارات Hyper Lock", R.drawable.ic_notification_history,
                "إعدادات إشعارات التطبيق", this::openNotificationSettings);

        addSectionHeading(list, "استكشف الوحدات");
        addCatalogIcon(list, "LockStar", "12", 0xFF4A58DA);
        addCatalogIcon(list, "QuickStar", "◷", 0xFF176F7A);
        addCatalogIcon(list, "Routines+", "✓", 0xFF5E43D3);
        addCatalogIcon(list, "ClockFace", "▣", 0xFF3D5ED4);
        addCatalogIcon(list, "MultiStar", "▥", 0xFF2DAD6D);
        addCatalogIcon(list, "NavStar", "⇧", 0xFF126FD1);
        addCatalogIcon(list, "Nice Shot", "◎", 0xFF1DB3AE);
        addCatalogIcon(list, "Home Up", "⌂", 0xFF4771DA);
        addCatalogIcon(list, "NotiStar", "▤", 0xFFE35E76);
        addCatalogIcon(list, "RegiStar", "✦", 0xFF3A77D8);
        addCatalogIcon(list, "EdgeLighting+", "✷", 0xFF7771E8);
        addCatalogIcon(list, "App Booster", "↗", 0xFFE7A832);
        addCatalogIcon(list, "Battery Guardian", "◆", 0xFF8063C9);
        addCatalogIcon(list, "Battery Tracker", "ϟ", 0xFF4EB2BC);
        addCatalogIcon(list, "Thermal Guardian", "♨", 0xFFF08B54);
        addCatalogIcon(list, "Memory Guardian", "◉", 0xFF5D85D8);
        addCatalogIcon(list, "Media File Guardian", "▰", 0xFF36A06B);
        addCatalogIcon(list, "Good Guardians", "●", 0xFFE6E9EC);
        addCatalogIcon(list, "Good Guardians Agent", "●", 0xFFE6E9EC);
        addCatalogIcon(list, "Theme Park", "P", 0xFFDD6B58);
        addCatalogIcon(list, "Nice Catch", "✓", 0xFF29A875);
        addCatalogIcon(list, "One Hand Operation+", "◫", 0xFFB25CBE);
        addCatalogIcon(list, "Edge touch", "▯", 0xFF32A99C);
        addCatalogIcon(list, "SoundAssistant", "≡", 0xFF7B68DD);
        addCatalogIcon(list, "Wonderland", "⌂", 0xFF79A7EC);
        addCatalogIcon(list, "KeysCafe", "▦", 0xFFCC61C0);
        addCatalogIcon(list, "Pentastic", "✎", 0xFF9A67C7);
        addCatalogIcon(list, "Good Lock", "▢", 0xFFDB3B72);
        addCatalogIcon(list, "Camera Assistant", "◉", 0xFF4A85D9);
        page.addView(scroll, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1));

        emptySearchResult = text("لا توجد وحدات مطابقة للبحث", 14, MUTED, false);
        emptySearchResult.setGravity(Gravity.CENTER);
        emptySearchResult.setVisibility(View.GONE);
        page.addView(emptySearchResult, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1));

        search.addTextChangedListener(new TextWatcher() {
            @Override
            public void beforeTextChanged(CharSequence value, int start, int count, int after) {
            }

            @Override
            public void onTextChanged(CharSequence value, int start, int before, int count) {
                filterModules(value.toString());
            }

            @Override
            public void afterTextChanged(Editable value) {
            }
        });

        TextView note = text("تغييرات System UI محمية بواسطة Android",
                12, MUTED, false);
        note.setGravity(Gravity.CENTER);
        note.setPadding(dp(8), dp(12), dp(8), dp(6));
        page.addView(note);
        setContentView(page);
        AppUpdater.check(this, false);
    }

    private void addSectionHeading(LinearLayout list, String title) {
        TextView heading = text(title, 16, ACCENT, true);
        heading.setPadding(dp(4), dp(14), dp(4), dp(10));
        heading.setTag(null);
        list.addView(heading, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
    }

    private void filterModules(String query) {
        String normalizedQuery = query.trim().toLowerCase(java.util.Locale.ROOT);
        int matchingModules = 0;
        for (int i = 0; i < moduleContainer.getChildCount(); i++) {
            View child = moduleContainer.getChildAt(i);
            Object tag = child.getTag();
            if (tag instanceof String) {
                boolean matches = ((String) tag).toLowerCase(java.util.Locale.ROOT)
                        .contains(normalizedQuery);
                child.setVisibility(matches ? View.VISIBLE : View.GONE);
                if (matches) {
                    matchingModules++;
                }
            } else {
                child.setVisibility(normalizedQuery.isEmpty() ? View.VISIBLE : View.GONE);
            }
        }
        boolean noMatches = !normalizedQuery.isEmpty() && matchingModules == 0;
        ((View) moduleContainer.getParent())
                .setVisibility(noMatches ? View.GONE : View.VISIBLE);
        emptySearchResult.setVisibility(noMatches ? View.VISIBLE : View.GONE);
    }

    private void addModule(LinearLayout list, String title, int iconResource,
                           String subtitle, Runnable action) {
        LinearLayout row = new LinearLayout(this);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setLayoutDirection(View.LAYOUT_DIRECTION_LTR);
        row.setMinimumHeight(dp(94));
        row.setPadding(dp(12), dp(10), dp(12), dp(10));
        row.setBackground(rounded(SURFACE, 18));

        ImageView icon = new ImageView(this);
        icon.setImageResource(iconResource);
        row.addView(icon, new LinearLayout.LayoutParams(dp(64), dp(64)));

        LinearLayout labels = new LinearLayout(this);
        labels.setOrientation(LinearLayout.VERTICAL);
        labels.setPadding(dp(14), 0, 0, 0);
        labels.addView(text(title, 17, Color.rgb(31, 35, 57), true));
        TextView detail = text(subtitle, 12, MUTED, false);
        LinearLayout.LayoutParams detailParams = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        detailParams.topMargin = dp(4);
        labels.addView(detail, detailParams);
        row.addView(labels, new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1));

        row.setContentDescription(title + ". " + subtitle);
        row.setTag(title);
        row.setOnClickListener(view -> action.run());
        list.addView(row, moduleCardParams());
    }

    private void addCatalogIcon(LinearLayout list, String title, String glyph,
                                int iconColor) {
        LinearLayout row = new LinearLayout(this);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setLayoutDirection(View.LAYOUT_DIRECTION_LTR);
        row.setMinimumHeight(dp(94));
        row.setPadding(dp(12), dp(10), dp(12), dp(10));
        row.setBackground(rounded(SURFACE, 18));

        CatalogIconView icon = new CatalogIconView(this, title, iconColor);
        row.addView(icon, new LinearLayout.LayoutParams(dp(64), dp(64)));

        LinearLayout labels = new LinearLayout(this);
        labels.setOrientation(LinearLayout.VERTICAL);
        labels.setPadding(dp(14), 0, 0, 0);
        labels.addView(text(title, 17, Color.rgb(31, 35, 57), true));
        labels.addView(text("معاينة وتفاصيل الوحدة",
                12, MUTED, false));
        row.addView(labels, new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1));

        row.setContentDescription(title);
        row.setTag(title);
        row.setOnClickListener(view -> showCatalogDetail(title, iconColor));
        list.addView(row, moduleCardParams());
    }

    private LinearLayout.LayoutParams moduleCardParams() {
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        params.bottomMargin = dp(8);
        return params;
    }

    private void showCatalogDetail(String title, int iconColor) {
        LinearLayout content = new LinearLayout(this);
        content.setOrientation(LinearLayout.VERTICAL);
        content.setPadding(dp(20), dp(8), dp(20), dp(14));

        CatalogPreviewView preview = new CatalogPreviewView(this, title, iconColor);
        LinearLayout.LayoutParams previewParams = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT);
        previewParams.bottomMargin = dp(14);
        content.addView(preview, previewParams);

        content.addView(choiceRow("وضع الوحدة", catalogMode(title)),
                spacedRowParams(dp(8)));
        content.addView(choiceRow("المعاينة", "واجهة أصلية داخل Hyper Lock"),
                spacedRowParams(dp(8)));
        content.addView(choiceRow("التطبيق الفعلي", "تثبيته من متجر التطبيقات"),
                spacedRowParams(dp(8)));

        boolean hasApkMirrorPage = "LockStar".equals(title);
        Button openStore = actionButton(hasApkMirrorPage
                ? "فتح صفحة تنزيل LockStar" : "فتح متجر التطبيقات");
        openStore.setOnClickListener(view -> {
            if (hasApkMirrorPage) {
                openUrl("https://www.apkmirror.com/apk/samsung-electronics-co-ltd/lockstar/samsung-lockstar-9-5-00-0-release/");
            } else {
                openStoreSearch(title);
            }
        });
        content.addView(openStore, spacedRowParams(dp(18)));

        LinearLayout page = new LinearLayout(this);
        page.setOrientation(LinearLayout.VERTICAL);
        page.setPadding(dp(16), dp(10), dp(16), dp(12));
        page.setBackgroundColor(BACKGROUND);

        LinearLayout header = new LinearLayout(this);
        header.setGravity(Gravity.CENTER_VERTICAL);
        header.setMinimumHeight(dp(80));

        CatalogIconView icon = new CatalogIconView(this, title, iconColor);
        header.addView(icon, new LinearLayout.LayoutParams(dp(58), dp(58)));

        LinearLayout heading = new LinearLayout(this);
        heading.setOrientation(LinearLayout.VERTICAL);
        heading.setPadding(dp(14), 0, dp(8), 0);
        heading.addView(text(title, 23, Color.rgb(31, 35, 57), true));
        heading.addView(text(catalogSubtitle(title), 12, MUTED, false));
        header.addView(heading, new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1));

        Button back = new Button(this);
        back.setText("←");
        back.setTextSize(24);
        back.setTextColor(Color.rgb(52, 56, 91));
        back.setAllCaps(false);
        back.setBackgroundColor(Color.TRANSPARENT);
        back.setMinWidth(dp(48));
        back.setContentDescription("العودة");
        back.setOnClickListener(view -> renderScreen());
        header.addView(back);
        page.addView(header);

        ScrollView scroll = new ScrollView(this);
        scroll.setFillViewport(true);
        scroll.addView(content);
        page.addView(scroll, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1));
        setContentView(page);
    }

    private String catalogMode(String title) {
        if (title.contains("Battery") || title.contains("Thermal")
                || title.contains("Memory")) {
            return "مراقبة وحماية";
        }
        if (title.contains("Lock") || title.contains("Clock")
                || title.contains("Face")) {
            return "تخصيص الشاشة";
        }
        if (title.contains("Lighting") || title.contains("Edge")
                || title.contains("touch")) {
            return "إضاءة وحركة";
        }
        if (title.contains("Shot") || title.contains("Camera")) {
            return "التقاط وتحكم";
        }
        if (title.contains("Sound") || title.contains("Assistant")) {
            return "صوت وإشعارات";
        }
        return "تخصيص وميزات";
    }

    private String catalogSubtitle(String title) {
        if (title.contains("Battery")) {
            return "معاينة حالة البطارية والصحة";
        }
        if (title.contains("Lock") || title.contains("Clock")) {
            return "معاينة قوالب الساعة وشاشة القفل";
        }
        if (title.contains("Lighting")) {
            return "معاينة الإضاءة والتأثيرات الجانبية";
        }
        if (title.contains("Home") || title.contains("Nav")) {
            return "معاينة أزرار التنقل والشاشة الرئيسية";
        }
        if (title.contains("Noti")) {
            return "معاينة بطاقات الإشعارات";
        }
        if (title.contains("Sound")) {
            return "معاينة مستويات الصوت والمساعد";
        }
        return "معاينة مخصصة لكل وحدة";
    }

    private void showClockOptions() {
        LinearLayout content = new LinearLayout(this);
        content.setOrientation(LinearLayout.VERTICAL);
        content.setPadding(dp(20), dp(8), dp(20), dp(14));

        LinearLayout preview = new LinearLayout(this);
        preview.setOrientation(LinearLayout.VERTICAL);
        preview.setGravity(Gravity.CENTER);
        preview.setMinimumHeight(dp(170));
        preview.setBackground(rounded(Color.rgb(25, 35, 58), 24));
        preview.addView(text("12:45", 46, Color.WHITE, true));
        preview.addView(text("معاينة الساعة", 13, Color.rgb(177, 194, 230), false));
        content.addView(preview);

        content.addView(text("تنسيق الساعة", 18, Color.rgb(31, 35, 57), true),
                spacedRowParams(dp(18)));
        content.addView(choiceRow("12 ساعة", "12:45 صباحًا"),
                spacedRowParams(dp(8)));
        content.addView(choiceRow("24 ساعة", "12:45"),
                spacedRowParams(dp(8)));

        Button openSettings = actionButton("فتح إعدادات التاريخ والوقت");
        openSettings.setOnClickListener(view -> openDateSettings());
        content.addView(openSettings, spacedRowParams(dp(18)));
        showDetail("تنسيق الساعة", R.drawable.ic_clock_style,
                "اختر شكل وقت النظام من إعدادات Android", content);
    }

    private void openDateSettings() {
        try {
            startActivity(new Intent(Settings.ACTION_DATE_SETTINGS));
        } catch (ActivityNotFoundException exception) {
            showMessage("إعداد التاريخ والوقت غير متاح على هذا الجهاز.");
        }
    }

    private void openStoreSearch(String title) {
        Uri uri = Uri.parse("https://play.google.com/store/search?q="
                + Uri.encode(title) + "&c=apps");
        openUrl(uri);
    }

    private void openUrl(String url) {
        openUrl(Uri.parse(url));
    }

    private void openUrl(Uri uri) {
        try {
            startActivity(new Intent(Intent.ACTION_VIEW, uri));
        } catch (ActivityNotFoundException exception) {
            showMessage("تعذر فتح صفحة التنزيل.");
        }
    }

    private void showStatusBarInfo() {
        LinearLayout content = new LinearLayout(this);
        content.setOrientation(LinearLayout.VERTICAL);
        content.setPadding(dp(20), dp(8), dp(20), dp(14));

        LinearLayout preview = new LinearLayout(this);
        preview.setOrientation(LinearLayout.HORIZONTAL);
        preview.setGravity(Gravity.CENTER_VERTICAL);
        preview.setMinimumHeight(dp(92));
        preview.setPadding(dp(18), 0, dp(18), 0);
        preview.setBackground(rounded(Color.rgb(18, 52, 49), 22));
        preview.addView(text("12:45", 16, Color.WHITE, true),
                new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1));
        preview.addView(text("Wi-Fi  4G  ▰", 14, Color.rgb(177, 245, 222), true));
        content.addView(preview);

        content.addView(text("خيارات متاحة", 18, Color.rgb(31, 35, 57), true),
                spacedRowParams(dp(18)));
        content.addView(choiceRow("تنسيق الساعة", "12 / 24 ساعة"),
                spacedRowParams(dp(8)));
        content.addView(choiceRow("شاشة القفل", "إعدادات العرض"),
                spacedRowParams(dp(8)));
        content.addView(choiceRow("System UI", "يحتاج تعديل النظام"),
                spacedRowParams(dp(8)));

        Button openSettings = actionButton("فتح إعدادات الشاشة");
        openSettings.setOnClickListener(view ->
                launchSettings(Settings.ACTION_DISPLAY_SETTINGS));
        content.addView(openSettings, spacedRowParams(dp(18)));
        showDetail("شريط الحالة", R.drawable.ic_status_bar,
                "معاينة وتوجيهات لاستخدام إعدادات النظام المتاحة", content);
    }

    private void showVolumePanel() {
        AudioManager audio = (AudioManager) getSystemService(AUDIO_SERVICE);
        if (audio == null) {
            showMessage("تعذر الوصول إلى إعدادات الصوت في هذا الجهاز.");
            return;
        }

        LinearLayout content = new LinearLayout(this);
        content.setOrientation(LinearLayout.VERTICAL);
        content.setPadding(dp(20), dp(8), dp(20), dp(14));

        LinearLayout preview = new LinearLayout(this);
        preview.setOrientation(LinearLayout.VERTICAL);
        preview.setGravity(Gravity.CENTER);
        preview.setMinimumHeight(dp(150));
        preview.setBackground(rounded(Color.rgb(45, 34, 92), 24));
        preview.addView(text("الصوت", 28, Color.WHITE, true));
        preview.addView(text("اضبط مستوى الوسائط والتنبيهات", 13,
                Color.rgb(205, 194, 238), false));
        content.addView(preview);

        addVolumeSlider(content, audio, "الوسائط", AudioManager.STREAM_MUSIC);
        addVolumeSlider(content, audio, "نغمة الرنين", AudioManager.STREAM_RING);
        addVolumeSlider(content, audio, "المنبّه", AudioManager.STREAM_ALARM);
        showDetail("لوحة الصوت", R.drawable.ic_sound_panel,
                "مستويات الصوت الفعلية للجهاز", content);
    }

    private void addVolumeSlider(LinearLayout container, AudioManager audio,
                                 String label, int stream) {
        TextView title = text(label, 15, Color.rgb(31, 35, 57), false);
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
        LinearLayout content = new LinearLayout(this);
        content.setOrientation(LinearLayout.VERTICAL);
        content.setPadding(dp(20), dp(8), dp(20), dp(14));

        LinearLayout preview = new LinearLayout(this);
        preview.setOrientation(LinearLayout.HORIZONTAL);
        preview.setGravity(Gravity.CENTER_VERTICAL);
        preview.setMinimumHeight(dp(118));
        preview.setPadding(dp(16), dp(10), dp(16), dp(10));
        preview.setBackground(rounded(Color.rgb(77, 31, 57), 24));
        preview.addView(text("H", 22, Color.WHITE, true),
                new LinearLayout.LayoutParams(dp(46), dp(46)));
        LinearLayout notificationText = new LinearLayout(this);
        notificationText.setOrientation(LinearLayout.VERTICAL);
        notificationText.setPadding(dp(14), 0, 0, 0);
        notificationText.addView(text("Hyper Lock", 16, Color.WHITE, true));
        notificationText.addView(text("معاينة إشعار داخل التطبيق", 13,
                Color.rgb(225, 192, 211), false));
        preview.addView(notificationText);
        content.addView(preview);

        content.addView(choiceRow("إشعارات التطبيق", "مفعّلة أو موقوفة"),
                spacedRowParams(dp(18)));
        content.addView(choiceRow("الصوت والاهتزاز", "حسب إعدادات Android"),
                spacedRowParams(dp(8)));

        Button openSettings = actionButton("فتح إعدادات الإشعارات");
        openSettings.setOnClickListener(view -> {
            Intent intent = new Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS)
                    .putExtra(Settings.EXTRA_APP_PACKAGE, getPackageName());
            try {
                startActivity(intent);
            } catch (ActivityNotFoundException exception) {
                showMessage("إعدادات إشعارات التطبيق غير متاحة على هذا الجهاز.");
            }
        });
        content.addView(openSettings, spacedRowParams(dp(18)));
        showDetail("الإشعارات", R.drawable.ic_notification_history,
                "معاينة وإعدادات إشعارات Hyper Lock", content);
    }

    private void launchSettings(String action) {
        try {
            startActivity(new Intent(action));
        } catch (ActivityNotFoundException exception) {
            showMessage("إعداد النظام المطلوب غير متاح على هذا الجهاز.");
        }
    }

    private void showMessage(String message) {
        Toast.makeText(this, message, Toast.LENGTH_LONG).show();
    }

    private void showDetail(String title, int iconResource, String subtitle,
                            View content) {
        LinearLayout page = new LinearLayout(this);
        page.setOrientation(LinearLayout.VERTICAL);
        page.setPadding(dp(16), dp(10), dp(16), dp(12));
        page.setBackgroundColor(BACKGROUND);

        LinearLayout header = new LinearLayout(this);
        header.setGravity(Gravity.CENTER_VERTICAL);
        header.setMinimumHeight(dp(80));

        ImageView icon = new ImageView(this);
        icon.setImageResource(iconResource);
        header.addView(icon, new LinearLayout.LayoutParams(dp(58), dp(58)));

        LinearLayout heading = new LinearLayout(this);
        heading.setOrientation(LinearLayout.VERTICAL);
        heading.setPadding(dp(14), 0, dp(8), 0);
        heading.addView(text(title, 24, Color.rgb(31, 35, 57), true));
        heading.addView(text(subtitle, 12, MUTED, false));
        header.addView(heading, new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1));

        Button back = new Button(this);
        back.setText("←");
        back.setTextSize(24);
        back.setTextColor(Color.rgb(52, 56, 91));
        back.setAllCaps(false);
        back.setBackgroundColor(Color.TRANSPARENT);
        back.setMinWidth(dp(48));
        back.setContentDescription("العودة");
        back.setOnClickListener(view -> renderScreen());
        header.addView(back);
        page.addView(header);

        ScrollView scroll = new ScrollView(this);
        scroll.setFillViewport(true);
        scroll.addView(content);
        page.addView(scroll, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1));
        setContentView(page);
    }

    private LinearLayout choiceRow(String title, String value) {
        LinearLayout row = new LinearLayout(this);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setMinimumHeight(dp(64));
        row.setPadding(dp(16), dp(10), dp(16), dp(10));
        row.setBackground(rounded(SURFACE, 18));

        row.addView(text(title, 15, Color.rgb(31, 35, 57), false),
                new LinearLayout.LayoutParams(0,
                        ViewGroup.LayoutParams.WRAP_CONTENT, 1));
        row.addView(text(value, 12, MUTED, false));
        return row;
    }

    private Button actionButton(String label) {
        Button button = new Button(this);
        button.setText(label);
        button.setTextSize(14);
        button.setAllCaps(false);
        button.setTextColor(Color.WHITE);
        button.setBackground(rounded(ACCENT, 16));
        return button;
    }

    private LinearLayout.LayoutParams spacedRowParams(int topDp) {
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        params.topMargin = dp(topDp);
        return params;
    }

    private android.graphics.drawable.GradientDrawable rounded(int color, int radiusDp) {
        android.graphics.drawable.GradientDrawable drawable =
                new android.graphics.drawable.GradientDrawable();
        drawable.setColor(color);
        drawable.setCornerRadius(dp(radiusDp));
        return drawable;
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
