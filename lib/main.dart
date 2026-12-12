
import 'package:flutter/material.dart';

void main() => runApp(const HyperLockApp());

const ink = Color(0xFF17191D);
const muted = Color(0xFF777D86);
const canvas = Color(0xFFF5F6F8);
const line = Color(0xFFE9EBEF);

class HyperLockApp extends StatelessWidget {
  const HyperLockApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hyper Lock',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: canvas,
        colorScheme: ColorScheme.fromSeed(
          seedColor: ink,
          brightness: Brightness.light,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: canvas,
          foregroundColor: ink,
          elevation: 0,
          centerTitle: false,
          surfaceTintColor: Colors.transparent,
        ),
        switchTheme: SwitchThemeData(
          thumbColor: WidgetStateProperty.resolveWith((s) =>
            s.contains(WidgetState.selected) ? Colors.white : null),
          trackColor: WidgetStateProperty.resolveWith((s) =>
            s.contains(WidgetState.selected) ? ink : const Color(0xFFD9DCE1)),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class ModuleInfo {
  final String name, subtitle, category;
  final IconData icon;
  final Color tint;
  final List<SettingGroup> groups;

  const ModuleInfo(
    this.name,
    this.subtitle,
    this.category,
    this.icon,
    this.tint,
    this.groups,
  );
}

class SettingGroup {
  final String title;
  final List<SettingItem> items;
  const SettingGroup(this.title, this.items);
}

class SettingItem {
  final String title, detail;
  final IconData icon;
  final bool isSwitch;
  final bool initial;

  const SettingItem(
    this.title,
    this.detail,
    this.icon, {
    this.isSwitch = true,
    this.initial = false,
  });
}

const modules = <ModuleInfo>[
  ModuleInfo('Theme Park', 'Themes, colors and visual styles',
    'Appearance', Icons.palette_outlined, Color(0xFFDB795D), [
    SettingGroup('THEME DESIGN', [
      SettingItem('Create a theme', 'Build a color style for your device',
        Icons.add_circle_outline, isSwitch: false),
      SettingItem('Color palette', 'Preview your selected system colors',
        Icons.color_lens_outlined, isSwitch: false),
      SettingItem('Dark mode preview', 'Preview dark surfaces inside Hyper Lock',
        Icons.dark_mode_outlined),
    ]),
    SettingGroup('CUSTOMIZATION', [
      SettingItem('Icon style preview', 'Show a sample icon style',
        Icons.apps_outlined),
      SettingItem('Quick panel preview', 'Show your selected colors in the preview',
        Icons.dashboard_customize_outlined),
      SettingItem('Keyboard preview', 'Preview keyboard colors',
        Icons.keyboard_outlined),
    ]),
  ]),

  ModuleInfo('Lock Screen', 'Clock and lock screen layout',
    'Appearance', Icons.lock_clock_outlined, Color(0xFF7B78C8), [
    SettingGroup('CLOCK', [
      SettingItem('Show clock preview', 'Display a sample clock in this module',
        Icons.access_time),
      SettingItem('Show date', 'Include the date in the preview',
        Icons.calendar_today_outlined),
      SettingItem('Show weather placeholder', 'Preview a weather information area',
        Icons.cloud_outlined),
    ]),
    SettingGroup('LAYOUT', [
      SettingItem('Notification preview', 'Show sample notification cards',
        Icons.notifications_none),
      SettingItem('Shortcut preview', 'Show lock screen shortcut positions',
        Icons.shortcut),
    ]),
  ]),

  ModuleInfo('Quick Panel', 'Control center layout and appearance',
    'Appearance', Icons.grid_view_rounded, Color(0xFF4C91C8), [
    SettingGroup('CONTROL CENTER', [
      SettingItem('Wi-Fi tile preview', 'Show a sample Wi-Fi tile', Icons.wifi),
      SettingItem('Bluetooth tile preview', 'Show a sample Bluetooth tile',
        Icons.bluetooth),
      SettingItem('Brightness slider', 'Display a brightness preview',
        Icons.brightness_6),
      SettingItem('Media card preview', 'Display a sample media card',
        Icons.music_note),
    ]),
    SettingGroup('STYLE', [
      SettingItem('Rounded tile style', 'Use rounded tiles in the preview',
        Icons.rounded_corner),
      SettingItem('Show tile labels', 'Show labels below preview icons',
        Icons.text_fields),
    ]),
  ]),

  ModuleInfo('Icon Studio', 'App icon appearance preview',
    'Appearance', Icons.apps_rounded, Color(0xFFB56B9A), [
    SettingGroup('ICON LAYOUT', [
      SettingItem('Rounded icon preview', 'Preview rounded app icons',
        Icons.rounded_corner),
      SettingItem('Icon labels', 'Show app names in the sample grid',
        Icons.label_outline),
      SettingItem('Large icon preview', 'Preview larger icons', Icons.zoom_in),
    ]),
    SettingGroup('ICON PACK', [
      SettingItem('Choose icon pack', 'Open available preview styles',
        Icons.collections_outlined, isSwitch: false),
    ]),
  ]),

  ModuleInfo('Volume Panel', 'Volume panel appearance',
    'Sound', Icons.volume_up_outlined, Color(0xFF6884C5), [
    SettingGroup('PANEL', [
      SettingItem('Panel preview', 'Show the sample volume panel', Icons.tune),
      SettingItem('Show media volume', 'Include media volume in preview',
        Icons.music_note),
      SettingItem('Show ringtone volume', 'Include ringtone volume in preview',
        Icons.notifications_active_outlined),
    ]),
    SettingGroup('STYLE', [
      SettingItem('Vertical slider preview', 'Use a vertical sample slider',
        Icons.straighten),
      SettingItem('Show sound mode', 'Show silent, vibrate and sound labels',
        Icons.vibration),
    ]),
  ]),

  ModuleInfo('Home Up', 'Home screen and app drawer layout',
    'Home screen', Icons.home_outlined, Color(0xFF62A77B), [
    SettingGroup('HOME SCREEN', [
      SettingItem('Home grid preview', 'Preview a home screen grid',
        Icons.grid_on),
      SettingItem('App drawer preview', 'Show a sample app drawer', Icons.apps),
      SettingItem('Folder preview', 'Show a sample folder layout',
        Icons.folder_outlined),
    ]),
    SettingGroup('GESTURES', [
      SettingItem('Swipe gesture guide', 'Show a gesture help panel', Icons.swipe),
      SettingItem('Page loop preview', 'Preview home page navigation', Icons.loop),
    ]),
  ]),

  ModuleInfo('Notification Studio', 'Notification cards and alerts',
    'System', Icons.notifications_none, Color(0xFFD49A4D), [
    SettingGroup('NOTIFICATIONS', [
      SettingItem('Notification card preview', 'Display sample notification cards',
        Icons.notifications_active_outlined),
      SettingItem('Group notifications', 'Preview grouped notification cards',
        Icons.dynamic_feed),
      SettingItem('Show app icons', 'Include app icons in sample cards',
        Icons.apps),
    ]),
    SettingGroup('APPEARANCE', [
      SettingItem('Compact card preview', 'Use a compact sample layout',
        Icons.view_agenda_outlined),
    ]),
  ]),

  ModuleInfo('Navigation', 'Navigation bar and gesture guide',
    'System', Icons.smartphone_outlined, Color(0xFF718995), [
    SettingGroup('NAVIGATION PREVIEW', [
      SettingItem('Gesture bar preview', 'Show a sample gesture bar',
        Icons.horizontal_rule),
      SettingItem('Three-button preview', 'Show Android navigation buttons',
        Icons.more_horiz),
      SettingItem('Gesture tutorial', 'Open a guide to Android navigation',
        Icons.help_outline, isSwitch: false),
    ]),
  ]),

  ModuleInfo('Sound Assistant', 'Audio tools and sound information',
    'Sound', Icons.graphic_eq, Color(0xFF9B72B7), [
    SettingGroup('AUDIO TOOLS', [
      SettingItem('Per-app volume guide', 'View Android app volume options',
        Icons.apps, isSwitch: false),
      SettingItem('Bluetooth audio information',
        'View connected audio device guidance',
        Icons.bluetooth_audio, isSwitch: false),
      SettingItem('Volume key guide', 'Learn about volume key behavior',
        Icons.volume_up, isSwitch: false),
    ]),
    SettingGroup('PREVIEW', [
      SettingItem('Show audio panel preview', 'Display a sample audio panel',
        Icons.equalizer),
    ]),
  ]),

  ModuleInfo('Battery Guardian', 'Battery information and care tips',
    'Device', Icons.battery_charging_full, Color(0xFF4C9C91), [
    SettingGroup('BATTERY', [
      SettingItem('Battery tips', 'Show battery care suggestions',
        Icons.tips_and_updates, isSwitch: false),
      SettingItem('Charging information',
        'Open Android battery settings guide',
        Icons.bolt, isSwitch: false),
      SettingItem('Power saving guide',
        'Learn about built-in battery saver',
        Icons.energy_savings_leaf, isSwitch: false),
    ]),
  ]),

  ModuleInfo('App Manager', 'Installed app information and shortcuts',
    'Device', Icons.widgets_outlined, Color(0xFF9A806C), [
    SettingGroup('APP TOOLS', [
      SettingItem('Open app settings',
        'Manage permissions and app details in Android',
        Icons.settings_applications, isSwitch: false),
      SettingItem('Default apps guide',
        'Learn where default apps are managed',
        Icons.apps, isSwitch: false),
      SettingItem('Storage guide',
        'View app storage management options',
        Icons.storage, isSwitch: false),
    ]),
  ]),
];

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int tab = 0;
  String query = '';
  final controller = TextEditingController();

  List<ModuleInfo> get shown {
    final byTab = modules.where((m) {
      if (tab == 0) return true;
      if (tab == 1) {
        return m.category == 'Appearance' || m.category == 'Home screen';
      }
      if (tab == 2) return m.category == 'Sound';
      return m.category == 'System' || m.category == 'Device';
    });

    return byTab.where((m) =>
      ('${m.name} ${m.subtitle}').toLowerCase().contains(query.toLowerCase())
    ).toList();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Hyper Lock',
          style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: -.5),
        ),
        actions: [
          IconButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AboutPage()),
            ),
            icon: const Icon(Icons.info_outline_rounded),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 8, 20, 4),
            child: Text(
              'Modules',
              style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.w800,
                color: ink,
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'Personalization tools for Xiaomi, Redmi and POCO',
              style: TextStyle(color: muted, fontSize: 13),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 12),
            child: TextField(
              controller: controller,
              onChanged: (v) => setState(() => query = v),
              decoration: InputDecoration(
                hintText: 'Search modules',
                prefixIcon: const Icon(Icons.search_rounded, color: muted),
                filled: true,
                fillColor: Colors.white,
                contentPadding: EdgeInsets.zero,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          SizedBox(
            height: 42,
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              children: [
                _FilterChip(
                  label: 'All',
                  selected: tab == 0,
                  onTap: () => setState(() => tab = 0),
                ),
                _FilterChip(
                  label: 'Appearance',
                  selected: tab == 1,
                  onTap: () => setState(() => tab = 1),
                ),
                _FilterChip(
                  label: 'Sound',
                  selected: tab == 2,
                  onTap: () => setState(() => tab = 2),
                ),
                _FilterChip(
                  label: 'System',
                  selected: tab == 3,
                  onTap: () => setState(() => tab = 3),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: shown.isEmpty
                ? const Center(
                    child: Text(
                      'No modules found',
                      style: TextStyle(color: muted),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 26),
                    itemCount: shown.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 9),
                    itemBuilder: (context, index) {
                      final module = shown[index];
                      return ModuleTile(
                        module: module,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ModulePage(module: module),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(right: 8),
    child: ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
      selectedColor: ink,
      backgroundColor: Colors.white,
      labelStyle: TextStyle(
        color: selected ? Colors.white : ink,
        fontWeight: FontWeight.w600,
        fontSize: 12,
      ),
      side: BorderSide(color: selected ? ink : line),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
  );
}

class ModuleTile extends StatelessWidget {
  final ModuleInfo module;
  final VoidCallback onTap;

  const ModuleTile({
    super.key,
    required this.module,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.white,
    borderRadius: BorderRadius.circular(17),
    child: InkWell(
      borderRadius: BorderRadius.circular(17),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        child: Row(
          children: [
            Container(
              width: 49,
              height: 49,
              decoration: BoxDecoration(
                color: module.tint.withOpacity(.12),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Icon(module.icon, color: module.tint, size: 26),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    module.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                      color: ink,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    module.subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: muted, fontSize: 11.5),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color: Color(0xFF9BA0A8),
              size: 23,
            ),
          ],
        ),
      ),
    ),
  );
}

class ModulePage extends StatefulWidget {
  final ModuleInfo module;

  const ModulePage({super.key, required this.module});

  @override
  State<ModulePage> createState() => _ModulePageState();
}

class _ModulePageState extends State<ModulePage> {
  final Map<String, bool> values = {};

  @override
  Widget build(BuildContext context) {
    final m = widget.module;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          m.name,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 30),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(19),
            ),
            child: Row(
              children: [
                Container(
                  width: 55,
                  height: 55,
                  decoration: BoxDecoration(
                    color: m.tint.withOpacity(.12),
                    borderRadius: BorderRadius.circular(17),
                  ),
                  child: Icon(m.icon, color: m.tint, size: 29),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        m.name,
                        style: const TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w800,
                          color: ink,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        m.subtitle,
                        style: const TextStyle(color: muted, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 15),
          _PreviewPanel(
            module: m,
            enabledCount: values.values.where((v) => v).length,
          ),
          const SizedBox(height: 19),
          for (final group in m.groups) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 9, 4, 8),
              child: Text(
                group.title,
                style: const TextStyle(
                  fontSize: 11,
                  letterSpacing: 1.1,
                  fontWeight: FontWeight.w800,
                  color: muted,
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(17),
              ),
              child: Column(
                children: [
                  for (int i = 0; i < group.items.length; i++) ...[
                    _SettingRow(
                      item: group.items[i],
                      value: values[group.items[i].title] ??
                  
