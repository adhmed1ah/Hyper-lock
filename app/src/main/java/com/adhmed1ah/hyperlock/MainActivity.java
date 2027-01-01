package com.adhmed1ah.hyperlock;

import android.app.Activity;
import android.app.AlertDialog;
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
        new AlertDialog.Builder(this)
                .setTitle("تنسيق الساعة")
                .setMessage("اختيار 12 أو 24 ساعة يتم من إعداد التاريخ والوقت في Android.")
                .setPositiveButton("فتح الإعدادات", (dialog, which) -> openDateSettings())
                .setNegativeButton("إلغاء", null)
                .show();
    }

    private void openDateSettings() {
        try {
            startActivity(new Intent(Settings.ACTION_DATE_SETTINGS));
        } catch (ActivityNotFoundException exception) {
            showMessage("إعداد التاريخ والوقت غير متاح على هذا الجهاز.");
        }
    }

    private void showStatusBarInfo() {
        new AlertDialog.Builder(this)
                .setTitle("شريط الحالة")
                .setMessage("يمكن تغيير تنسيق الساعة من إعدادات التاريخ والوقت. " +
                        "أما تغيير موضع الساعة أو شكل الأيقونات وألوانها فغير متاح " +
                        "لتطبيق Android عادي دون تعديل نظام الجهاز.")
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
