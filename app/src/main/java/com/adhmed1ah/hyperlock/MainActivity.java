package com.adhmed1ah.hyperlock;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.Typeface;
import android.media.AudioManager;
import android.os.Bundle;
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

public class MainActivity extends Activity {
    private static final int BACKGROUND = Color.rgb(17, 17, 17);
    private static final int SURFACE = Color.rgb(31, 31, 31);
    private static final int MUTED = Color.rgb(166, 166, 166);
    private static final int ACCENT = Color.rgb(183, 243, 107);
    private LinearLayout moduleContainer;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        getWindow().setStatusBarColor(BACKGROUND);
        getWindow().setNavigationBarColor(BACKGROUND);
        renderScreen();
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

        Button settings = new Button(this);
        settings.setText("⚙");
        settings.setTextSize(24);
        settings.setTextColor(Color.WHITE);
        settings.setAllCaps(false);
        settings.setMinWidth(dp(52));
        settings.setBackgroundColor(Color.TRANSPARENT);
        settings.setContentDescription("إعداد التاريخ والوقت");
        header.addView(settings);
        settings.setOnClickListener(view -> openDateSettings());
        page.addView(header, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(86)));

        ScrollView scroll = new ScrollView(this);
        LinearLayout list = new LinearLayout(this);
        list.setOrientation(LinearLayout.VERTICAL);
        list.setPadding(dp(12), dp(8), dp(12), dp(8));
        list.setBackgroundColor(SURFACE);
        scroll.addView(list);

        addModule(list, "تنسيق الساعة", R.drawable.ic_clock_style,
                "اختيار التنسيق من إعدادات Android", this::showClockOptions);
        addModule(list, "شريط الحالة", R.drawable.ic_status_bar,
                "فتح إعدادات الشاشة المتاحة", this::showStatusBarInfo);
        addModule(list, "لوحة الصوت", R.drawable.ic_sound_panel,
                "تحكم فعلي بمستويات صوت الجهاز", this::showVolumePanel);
        addModule(list, "إشعارات Hyper Lock", R.drawable.ic_notification_history,
                "إعدادات إشعارات التطبيق", this::openNotificationSettings);
        page.addView(scroll, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1));

        TextView note = text("تغييرات System UI محمية بواسطة Android",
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

        content.addView(text("تنسيق الساعة", 18, Color.WHITE, true),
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

        content.addView(text("خيارات متاحة", 18, Color.WHITE, true),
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
        heading.addView(text(title, 24, Color.WHITE, true));
        heading.addView(text(subtitle, 12, MUTED, false));
        header.addView(heading, new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1));

        Button back = new Button(this);
        back.setText("←");
        back.setTextSize(24);
        back.setTextColor(Color.WHITE);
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

        row.addView(text(title, 15, Color.WHITE, false),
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
        button.setTextColor(BACKGROUND);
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
