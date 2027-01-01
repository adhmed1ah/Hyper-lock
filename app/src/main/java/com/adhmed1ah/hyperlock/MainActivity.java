package com.adhmed1ah.hyperlock;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.net.Uri;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import java.util.ArrayList;
import java.util.List;

public class MainActivity extends Activity {
    private static final int BACKGROUND = Color.rgb(17, 17, 17);
    private static final int SURFACE = Color.rgb(31, 31, 31);
    private static final int MUTED = Color.rgb(166, 166, 166);
    private static final int ACCENT = Color.rgb(183, 243, 107);

    private final List<Module> modules = new ArrayList<>();
    private LinearLayout moduleContainer;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        getWindow().setStatusBarColor(BACKGROUND);
        getWindow().setNavigationBarColor(BACKGROUND);
        loadModules();
        renderScreen();
        renderModules();
    }

    @Override
    protected void onResume() {
        super.onResume();
        if (moduleContainer != null) {
            renderModules();
        }
    }

    private void loadModules() {
        modules.add(new Module("Themes", "T", 0xFF2939C9,
                "com.android.thememanager"));
        modules.add(new Module("Security", "S", 0xFF008C79,
                "com.miui.securitycenter"));
        modules.add(new Module("System Launcher", "H", 0xFF4058E8,
                "com.miui.home"));
        modules.add(new Module("Gallery", "G", 0xFF12A98C,
                "com.miui.gallery"));
        modules.add(new Module("File Manager", "F", 0xFF2675D9,
                "com.android.fileexplorer"));
        modules.add(new Module("Music", "M", 0xFF8A5AE8,
                "com.miui.player"));
        modules.add(new Module("Weather", "W", 0xFF249AD6,
                "com.miui.weather2"));
        modules.add(new Module("Browser", "B", 0xFF20A67A,
                "com.android.browser"));
        modules.add(new Module("Notes", "N", 0xFFFF9C42,
                "com.miui.notes"));
        modules.add(new Module("Calculator", "÷", 0xFF5971DF,
                "com.miui.calculator"));
        modules.add(new Module("Recorder", "R", 0xFFDB5D75,
                "com.android.soundrecorder"));
        modules.add(new Module("Compass", "C", 0xFF15A89C,
                "com.miui.compass"));
        modules.add(new Module("ShareMe", "↗", 0xFF28B87E,
                "com.xiaomi.midrop"));
        modules.add(new Module("Mi Remote", "⌁", 0xFF9A69E8,
                "com.duokan.phone.remotecontroller"));
    }

    private void renderScreen() {
        LinearLayout page = new LinearLayout(this);
        page.setOrientation(LinearLayout.VERTICAL);
        page.setLayoutDirection(View.LAYOUT_DIRECTION_LTR);
        page.setPadding(dp(20), dp(12), dp(20), dp(12));
        page.setBackgroundColor(BACKGROUND);

        LinearLayout header = new LinearLayout(this);
        header.setGravity(Gravity.CENTER_VERTICAL);
        header.setOrientation(LinearLayout.HORIZONTAL);
        TextView title = text("Hyper Lock", 30, Color.WHITE, true);
        header.addView(title, new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1));

        Button store = new Button(this);
        store.setText("↓");
        store.setTextSize(30);
        store.setTextColor(Color.WHITE);
        store.setAllCaps(false);
        store.setMinWidth(dp(52));
        store.setBackgroundColor(Color.TRANSPARENT);
        store.setContentDescription("البحث عن تطبيقات Xiaomi في المتجر");
        header.addView(store);
        store.setOnClickListener(view -> openStoreSearch(null));
        page.addView(header, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(86)));

        ScrollView scroll = new ScrollView(this);
        scroll.setFillViewport(false);
        moduleContainer = new LinearLayout(this);
        moduleContainer.setOrientation(LinearLayout.VERTICAL);
        moduleContainer.setPadding(dp(16), dp(8), dp(16), dp(8));
        moduleContainer.setBackgroundColor(SURFACE);
        LinearLayout.LayoutParams modulesParams = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        modulesParams.topMargin = dp(8);
        moduleContainer.setLayoutParams(modulesParams);
        scroll.addView(moduleContainer);
        page.addView(scroll, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1));

        setContentView(page);
    }

    private void renderModules() {
        if (moduleContainer == null) {
            return;
        }
        moduleContainer.removeAllViews();
        for (Module module : modules) {
            module.installed = getPackageManager().getLaunchIntentForPackage(module.packageName) != null;
            moduleContainer.addView(createModuleRow(module));
        }
    }

    private View createModuleRow(Module module) {
        LinearLayout row = new LinearLayout(this);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setLayoutDirection(View.LAYOUT_DIRECTION_LTR);
        row.setMinimumHeight(dp(104));
        row.setPadding(dp(16), dp(10), dp(16), dp(10));

        TextView icon = text(module.icon, 26, Color.WHITE, true);
        icon.setGravity(Gravity.CENTER);
        icon.setBackground(rounded(module.iconColor, 22));
        row.addView(icon, new LinearLayout.LayoutParams(dp(64), dp(64)));

        LinearLayout labels = new LinearLayout(this);
        labels.setOrientation(LinearLayout.VERTICAL);
        labels.setPadding(dp(18), 0, 0, 0);
        TextView name = text(module.name, 19, Color.WHITE, false);
        labels.addView(name);
        TextView status = text(module.installed ? "مثبّت · اضغط للفتح" : "غير مثبّت على جهازك",
                12, module.installed ? ACCENT : MUTED, false);
        LinearLayout.LayoutParams statusParams = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        statusParams.topMargin = dp(4);
        labels.addView(status, statusParams);
        row.addView(labels, new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1));

        row.setContentDescription(module.name + ", "
                + (module.installed ? "مثبّت" : "غير مثبّت"));
        row.setOnClickListener(view -> {
            if (module.installed) {
                openModule(module);
            } else {
                openStoreSearch(module.name);
            }
        });
        return row;
    }

    private void openModule(Module module) {
        Intent launchIntent = getPackageManager().getLaunchIntentForPackage(module.packageName);
        if (launchIntent == null) {
            renderModules();
            openStoreSearch(module.name);
            return;
        }
        try {
            startActivity(launchIntent);
        } catch (ActivityNotFoundException exception) {
            Toast.makeText(this, "تعذر فتح الأداة", Toast.LENGTH_SHORT).show();
        }
    }

    private void openStoreSearch(String appName) {
        String query = appName == null ? "Xiaomi HyperOS apps" : appName + " Xiaomi";
        Uri storeUri = Uri.parse("https://play.google.com/store/search?q="
                + Uri.encode(query) + "&c=apps");
        try {
            startActivity(new Intent(Intent.ACTION_VIEW, storeUri));
        } catch (ActivityNotFoundException exception) {
            Toast.makeText(this, "تعذر فتح متجر التطبيقات", Toast.LENGTH_SHORT).show();
        }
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

    private GradientDrawable rounded(int color, int radiusDp) {
        GradientDrawable drawable = new GradientDrawable();
        drawable.setColor(color);
        drawable.setCornerRadius(dp(radiusDp));
        return drawable;
    }

    private int dp(int value) {
        return Math.round(value * getResources().getDisplayMetrics().density);
    }

    private static final class Module {
        final String name;
        final String icon;
        final int iconColor;
        final String packageName;
        boolean installed;

        Module(String name, String icon, int iconColor, String packageName) {
            this.name = name;
            this.icon = icon;
            this.iconColor = iconColor;
            this.packageName = packageName;
        }
    }
}
