package com.adhmed1ah.hyperlock;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.EditText;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import java.util.HashSet;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.Set;

public class MainActivity extends Activity {
    private static final int BACKGROUND = Color.rgb(17, 20, 15);
    private static final int SURFACE = Color.rgb(29, 34, 26);
    private static final int MUTED = Color.rgb(168, 177, 158);
    private static final int ACCENT = Color.rgb(183, 243, 107);
    private static final String PREFERENCES = "hyper_lock_preferences";
    private static final String FAVORITES_KEY = "favorites";

    private final List<Module> modules = new ArrayList<>();
    private final Set<String> favorites = new HashSet<>();
    private LinearLayout cardContainer;
    private EditText searchField;
    private TextView summary;
    private String selectedFilter = "الكل";

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        getWindow().setStatusBarColor(BACKGROUND);
        getWindow().setNavigationBarColor(BACKGROUND);
        favorites.addAll(getSharedPreferences(PREFERENCES, MODE_PRIVATE)
                .getStringSet(FAVORITES_KEY, new HashSet<>()));
        loadModules();
        renderScreen();
        renderModules();
    }

    @Override
    protected void onResume() {
        super.onResume();
        if (cardContainer != null) {
            renderModules();
        }
    }

    private void loadModules() {
        modules.add(new Module("الثيمات", "تغيير مظهر النظام والخلفيات والأيقونات",
                "التخصيص", "com.android.thememanager"));
        modules.add(new Module("مركز الأمان", "إعدادات الأمان والصيانة على أجهزة Xiaomi",
                "النظام", "com.miui.securitycenter"));
        modules.add(new Module("مشغّل النظام", "إعدادات الشاشة الرئيسية والتطبيقات",
                "النظام", "com.miui.home"));
        modules.add(new Module("المعرض", "عرض الصور ومقاطع الفيديو وإدارتها",
                "الوسائط", "com.miui.gallery"));
        modules.add(new Module("مدير الملفات", "استعراض الملفات والمجلدات على جهازك",
                "النظام", "com.android.fileexplorer"));
        modules.add(new Module("الموسيقى", "مشغّل الموسيقى على جهازك",
                "الوسائط", "com.miui.player"));
        modules.add(new Module("الطقس", "عرض حالة الطقس والتوقعات",
                "الأدوات", "com.miui.weather2"));
    }

    private void renderScreen() {
        LinearLayout page = new LinearLayout(this);
        page.setOrientation(LinearLayout.VERTICAL);
        page.setLayoutDirection(View.LAYOUT_DIRECTION_RTL);
        page.setPadding(dp(20), dp(18), dp(20), dp(12));
        page.setBackgroundColor(BACKGROUND);

        TextView eyebrow = text("مساحة أدواتك", 13, MUTED, false);
        page.addView(eyebrow);

        TextView title = text("Hyper Lock", 30, Color.WHITE, true);
        LinearLayout.LayoutParams titleParams = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        titleParams.topMargin = dp(4);
        page.addView(title, titleParams);

        TextView intro = text("اختصارات مرتبة لتخصيص جهازك", 15, MUTED, false);
        LinearLayout.LayoutParams introParams = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        introParams.topMargin = dp(5);
        page.addView(intro, introParams);

        summary = text("", 14, ACCENT, true);
        summary.setPadding(dp(14), dp(14), dp(14), dp(14));
        summary.setBackground(rounded(SURFACE, 16));
        LinearLayout.LayoutParams summaryParams = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        summaryParams.topMargin = dp(20);
        page.addView(summary, summaryParams);

        searchField = new EditText(this);
        searchField.setSingleLine(true);
        searchField.setTextSize(15);
        searchField.setTextColor(Color.WHITE);
        searchField.setHintTextColor(MUTED);
        searchField.setHint("ابحث عن أداة");
        searchField.setPadding(dp(14), 0, dp(14), 0);
        searchField.setBackground(rounded(SURFACE, 14));
        LinearLayout.LayoutParams searchParams = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(50));
        searchParams.topMargin = dp(16);
        page.addView(searchField, searchParams);
        searchField.addTextChangedListener(new SimpleTextWatcher(this::renderModules));

        LinearLayout filters = new LinearLayout(this);
        filters.setOrientation(LinearLayout.HORIZONTAL);
        filters.setGravity(Gravity.START);
        String[] filterNames = {"الكل", "المثبتة", "المفضلة", "التخصيص", "النظام", "الوسائط", "الأدوات"};
        for (String filterName : filterNames) {
            Button filter = new Button(this);
            filter.setText(filterName);
            filter.setTextSize(12);
            filter.setAllCaps(false);
            filter.setTextColor(filterName.equals(selectedFilter) ? BACKGROUND : Color.WHITE);
            filter.setBackground(rounded(filterName.equals(selectedFilter) ? ACCENT : SURFACE, 18));
            filter.setPadding(dp(8), 0, dp(8), 0);
            LinearLayout.LayoutParams filterParams = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, dp(38));
            filterParams.topMargin = dp(12);
            filterParams.rightMargin = dp(6);
            filters.addView(filter, filterParams);
            filter.setOnClickListener(view -> {
                selectedFilter = filterName;
                for (int i = 0; i < filters.getChildCount(); i++) {
                    Button button = (Button) filters.getChildAt(i);
                    boolean selected = button.getText().toString().equals(selectedFilter);
                    button.setTextColor(selected ? BACKGROUND : Color.WHITE);
                    button.setBackground(rounded(selected ? ACCENT : SURFACE, 18));
                }
                renderModules();
            });
        }
        HorizontalScrollView filterScroll = new HorizontalScrollView(this);
        filterScroll.setHorizontalScrollBarEnabled(false);
        filterScroll.addView(filters);
        page.addView(filterScroll);

        ScrollView scroll = new ScrollView(this);
        scroll.setFillViewport(false);
        cardContainer = new LinearLayout(this);
        cardContainer.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams cardsParams = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        cardsParams.topMargin = dp(8);
        cardContainer.setLayoutParams(cardsParams);
        scroll.addView(cardContainer);
        page.addView(scroll, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1));

        setContentView(page);
    }

    private void renderModules() {
        if (cardContainer == null) {
            return;
        }
        cardContainer.removeAllViews();

        int installedCount = 0;
        for (Module module : modules) {
            module.installed = getPackageManager().getLaunchIntentForPackage(module.packageName) != null;
            if (module.installed) {
                installedCount++;
            }
        }
        summary.setText(installedCount + " من " + modules.size() + " أدوات متاحة على جهازك");

        String query = searchField.getText().toString().trim().toLowerCase(Locale.ROOT);
        int visibleCount = 0;
        for (Module module : modules) {
            boolean matchesFilter = "الكل".equals(selectedFilter)
                    || ("المثبتة".equals(selectedFilter) && module.installed)
                    || ("المفضلة".equals(selectedFilter) && favorites.contains(module.packageName))
                    || selectedFilter.equals(module.category);
            boolean matchesSearch = module.name.toLowerCase(Locale.ROOT).contains(query)
                    || module.description.toLowerCase(Locale.ROOT).contains(query)
                    || module.category.toLowerCase(Locale.ROOT).contains(query);
            if (matchesFilter && matchesSearch) {
                cardContainer.addView(createCard(module));
                visibleCount++;
            }
        }
        if (visibleCount == 0) {
            TextView empty = text("لا توجد أدوات تطابق البحث", 14, MUTED, false);
            empty.setGravity(Gravity.CENTER);
            empty.setPadding(dp(12), dp(30), dp(12), dp(30));
            cardContainer.addView(empty);
        }
    }

    private View createCard(Module module) {
        LinearLayout card = new LinearLayout(this);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setPadding(dp(16), dp(15), dp(16), dp(15));
        card.setBackground(rounded(SURFACE, 18));

        LinearLayout.LayoutParams cardParams = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        cardParams.bottomMargin = dp(10);
        card.setLayoutParams(cardParams);

        LinearLayout heading = new LinearLayout(this);
        heading.setGravity(Gravity.CENTER_VERTICAL);
        heading.setOrientation(LinearLayout.HORIZONTAL);

        TextView name = text(module.name, 17, Color.WHITE, true);
        heading.addView(name, new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1));
        TextView category = text(module.category, 11, ACCENT, true);
        category.setPadding(dp(9), dp(5), dp(9), dp(5));
        category.setBackground(rounded(Color.rgb(47, 62, 37), 14));
        heading.addView(category);
        Button favorite = new Button(this);
        favorite.setText(favorites.contains(module.packageName) ? "★" : "☆");
        favorite.setTextSize(20);
        favorite.setAllCaps(false);
        favorite.setTextColor(ACCENT);
        favorite.setMinWidth(dp(42));
        favorite.setPadding(0, 0, 0, 0);
        favorite.setBackgroundColor(Color.TRANSPARENT);
        favorite.setContentDescription(favorites.contains(module.packageName)
                ? "إزالة من المفضلة" : "إضافة إلى المفضلة");
        heading.addView(favorite);
        card.addView(heading);
        favorite.setOnClickListener(view -> {
            if (!favorites.add(module.packageName)) {
                favorites.remove(module.packageName);
            }
            getSharedPreferences(PREFERENCES, MODE_PRIVATE).edit()
                    .putStringSet(FAVORITES_KEY, new HashSet<>(favorites))
                    .apply();
            renderModules();
        });

        TextView description = text(module.description, 13, MUTED, false);
        LinearLayout.LayoutParams descriptionParams = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        descriptionParams.topMargin = dp(8);
        card.addView(description, descriptionParams);

        Button launch = new Button(this);
        launch.setAllCaps(false);
        launch.setTextSize(13);
        launch.setGravity(Gravity.CENTER);
        launch.setText(module.installed ? "فتح الأداة" : "غير متاحة على هذا الجهاز");
        launch.setTextColor(module.installed ? BACKGROUND : MUTED);
        launch.setEnabled(module.installed);
        launch.setBackground(rounded(module.installed ? ACCENT : Color.rgb(50, 55, 47), 12));
        LinearLayout.LayoutParams launchParams = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(42));
        launchParams.topMargin = dp(13);
        card.addView(launch, launchParams);
        launch.setOnClickListener(view -> openModule(module));
        return card;
    }

    private void openModule(Module module) {
        Intent launchIntent = getPackageManager().getLaunchIntentForPackage(module.packageName);
        if (launchIntent == null) {
            Toast.makeText(this, "تعذر العثور على الأداة على هذا الجهاز", Toast.LENGTH_SHORT).show();
            renderModules();
            return;
        }
        try {
            startActivity(launchIntent);
        } catch (ActivityNotFoundException exception) {
            Toast.makeText(this, "تعذر فتح الأداة", Toast.LENGTH_SHORT).show();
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
        final String description;
        final String category;
        final String packageName;
        boolean installed;

        Module(String name, String description, String category, String packageName) {
            this.name = name;
            this.description = description;
            this.category = category;
            this.packageName = packageName;
        }
    }
}
