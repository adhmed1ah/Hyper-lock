
import 'package:flutter/material.dart';

void main() {
  runApp(const HyperLockApp());
}

const Color bg = Color(0xFF101114);
const Color panel = Color(0xFF24262D);
const Color panel2 = Color(0xFF30333B);
const Color accent = Color(0xFFB66CFF);
const Color cyan = Color(0xFF65D9F5);

class HyperLockApp extends StatelessWidget {
  const HyperLockApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hyper Lock',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: const ColorScheme.dark(
          primary: accent,
          secondary: cyan,
          surface: panel,
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class Module {
  final String name;
  final String description;
  final IconData icon;
  final Color color;
  final String id;

  const Module(
    this.id,
    this.name,
    this.description,
    this.icon,
    this.color,
  );
}

const List<Module> modules = [
  Module('keys', 'Keys Cafe', 'Keyboard design and typing tools',
      Icons.keyboard_rounded, Color(0xFFB66CFF)),
  Module('theme', 'Theme Park', 'Create your own themes',
      Icons.palette_rounded, Color(0xFFFF759E)),
  Module('wonderland', 'Wonderland', 'Wallpapers and motion effects',
      Icons.wallpaper_rounded, Color(0xFF55BDEB)),
  Module('sound', 'Sound Assistant', 'Customize sound and volume',
      Icons.volume_up_rounded, Color(0xFFFFA45B)),
  Module('lock', 'Lock Screen', 'Clock, wallpaper and shortcuts',
      Icons.lock_outline_rounded, Color(0xFF70C9A8)),
  Module('quick', 'Quick Settings', 'Customize control center',
      Icons.tune_rounded, Color(0xFF66A7FF)),
  Module('status', 'Status Bar', 'Customize status bar information',
      Icons.signal_cellular_alt_rounded, Color(0xFFE5B85C)),
  Module('home', 'Home Up', 'Home screen and app drawer',
      Icons.home_rounded, Color(0xFFAA94F5)),
  Module('nav', 'Navigation', 'Navigation buttons and gestures',
      Icons.smartphone_rounded, Color(0xFF72C8D0)),
  Module('notify', 'Notifications', 'Notification appearance and controls',
      Icons.notifications_active_outlined, Color(0xFFF18A9A)),
  Module('battery', 'Battery Guardian', 'Battery and power information',
      Icons.battery_charging_full_rounded, Color(0xFF8FCB77)),
  Module('apps', 'App Manager', 'Manage app appearance and shortcuts',
      Icons.apps_rounded, Color(0xFFB4A0F0)),
];

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedTab = 0;
  String search = '';

  @override
  Widget build(BuildContext context) {
    final shown = modules.where((m) {
      final matches = m.name.toLowerCase().contains(search.toLowerCase());
      final performance = m.id == 'battery' || m.id == 'apps';
      return matches && (selectedTab == 0 ? !performance : performance);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: bg,
        titleSpacing: 20,
        title: const Row(
          children: [
            Icon(Icons.blur_on_rounded, color: accent, size: 30),
            SizedBox(width: 10),
            Text('Hyper Lock',
                style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              showAboutDialog(
                context: context,
                applicationName: 'Hyper Lock',
                applicationVersion: '1.0.0',
                applicationLegalese:
                    'Customization tools for Xiaomi, Redmi and POCO.',
              );
            },
            icon: const Icon(Icons.more_vert),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 8, 18, 12),
            child: TextField(
              onChanged: (v) => setState(() => search = v),
              decoration: InputDecoration(
                hintText: 'Search modules',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: panel,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Row(
              children: [
                Expanded(
                  child: tabButton('Modules', 0, Icons.dashboard_rounded),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: tabButton(
                      'Performance', 1, Icons.battery_charging_full),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: shown.isEmpty
                ? const Center(child: Text('No modules found'))
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                    itemCount: shown.length,
                    itemBuilder: (context, index) {
                      final module = shown[index];
                      return ModuleCard(
                        module: module,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  ModulePage(module: module),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: panel,
        indicatorColor: accent.withValues(alpha: 0.25),
        selectedIndex: selectedTab,
        onDestinationSelected: (v) {
          setState(() {
            selectedTab = v;
            search = '';
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Modules',
          ),
          NavigationDestination(
            icon: Icon(Icons.battery_charging_full_outlined),
            selectedIcon: Icon(Icons.battery_charging_full),
            label: 'Performance',
          ),
        ],
      ),
    );
  }

  Widget tabButton(String title, int index, IconData icon) {
    final active = selectedTab == index;
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () => setState(() => selectedTab = index),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: active ? accent.withValues(alpha: 0.2) : panel,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: active ? accent : Colors.transparent,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 19, color: active ? accent : Colors.white70),
            const SizedBox(width: 7),
            Text(title,
                style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: active ? accent : Colors.white70)),
          ],
        ),
      ),
    );
  }
}

class ModuleCard extends StatelessWidget {
  final Module module;
  final VoidCallback onTap;

  const ModuleCard({
    super.key,
    required this.module,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: panel,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Row(
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: module.color.withValues(alpha: 0.17),
                  borderRadius: BorderRadius.circular(17),
                ),
                child: Icon(module.icon, color: module.color, size: 29),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(module.name,
                        style: const TextStyle(
                            fontSize: 17, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 5),
                    Text(module.description,
                        style: const TextStyle(
                            color: Colors.white60, fontSize: 12)),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios_rounded,
                  size: 17, color: Colors.white54),
            ],
          ),
        ),
      ),
    );
  }
}

class ModulePage extends StatelessWidget {
  final Module module;

  const ModulePage({super.key, required this.module});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(module.name,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: bg,
      ),
      body: switch (module.id) {
        'keys' => const KeysCafePage(),
        'theme' => const ThemeParkPage(),
        'wonderland' => const WonderlandPage(),
        'sound' => const SoundAssistantPage(),
        'lock' => const GeneralModulePage(
            title: 'Lock Screen',
            items: [
              'Clock style',
              'Clock font',
              'Clock color',
              'Show date',
              'Wallpaper settings',
              'Notification appearance',
              'Lock screen shortcuts',
              'Fingerprint animation preview',
            ],
          ),
        'quick' => const GeneralModulePage(
            title: 'Quick Settings',
            items: [
              'Control center style',
              'Quick setting tiles',
              'Tile colors',
              'Tile shape',
              'Brightness slider style',
              'Media player appearance',
              'Panel background',
            ],
          ),
        'status' => const GeneralModulePage(
            title: 'Status Bar',
            items: [
              'Show battery percentage',
              'Network speed',
              'Show clock',
              'Clock position',
              'Battery icon style',
              'Signal icon preview',
            ],
          ),
        'home' => const GeneralModulePage(
            title: 'Home Up',
            items: [
              'Home screen grid',
              'App drawer layout',
              'Icon size',
              'Folder style',
              'Home screen transition',
              'App name visibility',
              'Desktop layout preview',
            ],
          ),
        'nav' => const GeneralModulePage(
            title: 'Navigation',
            items: [
              'Gesture navigation',
              'Navigation bar style',
              'Back gesture sensitivity',
              'Gesture hint visibility',
              'Button layout preview',
            ],
          ),
        'notify' => const GeneralModulePage(
            title: 'Notifications',
            items: [
              'Notification style',
              'Notification background',
              'App notification list',
              'Popup appearance',
              'Notification history shortcut',
              'Lock screen notifications',
            ],
          ),
        'battery' => const GeneralModulePage(
            title: 'Battery Guardian',
            items: [
              'Battery information',
              'Power saving tips',
              'App battery usage',
              'Background app list',
              'Battery health information',
            ],
          ),
        _ => const GeneralModulePage(
            title: 'App Manager',
            items: [
              'App list',
              'App shortcuts',
              'App icon preview',
              'App information',
              'Default app settings',
            ],
          ),
      },
    );
  }
}

class SectionCard extends StatelessWidget {
  final String title;
  final Widget child;

  const SectionCard({
    super.key,
    required this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: panel,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 17, fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          child,
        ],
      ),
    );
  }
}

class SettingRow extends StatefulWidget {
  final String title;
  final String? subtitle;
  final bool initialValue;
  final bool showSwitch;

  const SettingRow({
    super.key,
    required this.title,
    this.subtitle,
    this.initialValue = false,
    this.showSwitch = true,
  });

  @override
  State<SettingRow> createState() => _SettingRowState();
}

class _SettingRowState extends State<SettingRow> {
  late bool value;

  @override
  void initState() {
    super.initState();
    value = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          value: value,
          onChanged: widget.showSwitch
              ? (v) => setState(() => value = v)
              : null,
          title: Text(widget.title,
              style: const TextStyle(fontWeight: FontWeight.w600)),
          subtitle: widget.subtitle == null
              ? null
              : Text(widget.subtitle!,
                  style: const TextStyle(
                      color: Colors.white60, fontSize: 12)),
        ),
        const Divider(color: Colors.white12, height: 12),
      ],
    );
  }
}

class KeysCafePage extends StatefulWidget {
  const KeysCafePage({super.key});

  @override
  State<KeysCafePage> createState() => _KeysCafePageState();
}

class _KeysCafePageState extends State<KeysCafePage> {
  int tab = 0;
  int selected = 0;

  final List<Color> colors = [
    const Color(0xFFFFE6E9),
    const Color(0xFF388CEB),
    const Color(0xFFFFE6B8),
    const Color(0xFF171717),
    const Color(0xFFD8F2F0),
    const Color(0xFFE8D9FF),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Customize your keyboard and gestures.',
            style: TextStyle(color: Colors.white60)),
        const SizedBox(height: 18),
        SectionCard(
          title: "Today's Input",
          child: const Row(
            children: [
              Expanded(child: Metric(value: '18 w/m', label: 'Typing Speed')),
              Expanded(child: Metric(value: '34 words', label: 'Input Word')),
            ],
          ),
        ),
        SectionCard(
          title: 'Typo Analyze',
          child: Row(
            children: [
              Expanded(child: keyboardPreview(colors[selected])),
              const SizedBox(width: 15),
              const Column(
                children: [
                  Icon(Icons.keyboard_alt_rounded,
                      color: Colors.redAccent, size: 35),
                  Text('Type', style: TextStyle(color: Colors.redAccent)),
                  SizedBox(height: 16),
                  Icon(Icons.looks_3_rounded,
                      color: accent, size: 35),
                  Text('Expected', style: TextStyle(color: accent)),
                ],
              ),
            ],
          ),
        ),
        SectionCard(
          title: 'Keyboard',
          child: Column(
            children: [
              Row(
                children: [
                  tabButton('Design', 0),
                  tabButton('Make', 1),
                  tabButton('Gesture', 2),
                ],
              ),
              const SizedBox(height: 15),
              if (tab == 0) ...[
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Recommend',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 12),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: colors.length,
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 14,
                    childAspectRatio: 1.25,
                  ),
                  itemBuilder: (context, i) {
                    return InkWell(
                      onTap: () => setState(() => selected = i),
                      child: Column(
                        children: [
                          Expanded(child: keyboardPreview(colors[i])),
                          const SizedBox(height: 5),
                          Text([
                            'Strawberry Milk',
                            'Super Coin',
                            'Luxury Cream',
                            'Black and White',
                            'White Puppy',
                            'Simple Purple'
                          ][i]),
                          if (selected == i)
                            const Icon(Icons.check_circle,
                                color: accent, size: 18),
                        ],
                      ),
                    );
                  },
                ),
              ] else if (tab == 1) ...[
                const Text('Make your own keyboard',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                keyboardPreview(colors[selected]),
                const SizedBox(height: 12),
                const SettingRow(
                    title: 'Customize key colors', initialValue: true),
                const SettingRow(title: 'Customize key shapes'),
                const SettingRow(title: 'Add key effects'),
                const SettingRow(title: 'Save keyboard design'),
              ] else ...[
                const SettingRow(title: 'Swipe typing', initialValue: true),
                const SettingRow(title: 'Long press gestures'),
                const SettingRow(title: 'Keyboard vibration'),
                const SettingRow(title: 'Sound on key press'),
              ],
            ],
          ),
        ),
        SectionCard(
          title: 'Fun',
          child: Column(
            children: [
              featureTile(
                  Icons.sticky_note_2_rounded,
                  'Make my own sticker',
                  'Create and edit your own stickers.'),
              const SizedBox(height: 15),
              featureTile(
                  Icons.emoji_events_rounded,
