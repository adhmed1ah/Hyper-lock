
import 'package:flutter/material.dart';

void main() => runApp(const HyperLockApp());

const bg = Color(0xFFF5F6F8);
const dark = Color(0xFF202127);
const muted = Color(0xFF858791);

class HyperLockApp extends StatelessWidget {
  const HyperLockApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hyper Lock',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: bg,
        colorScheme: ColorScheme.fromSeed(seedColor: dark),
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

  const Module(this.name, this.description, this.icon, this.color);
}

const modules = [
  Module('Theme Park', 'Themes and colors',
      Icons.palette_outlined, Color(0xFFB66C8D)),
  Module('Lock Screen', 'Clock and lock screen',
      Icons.lock_outline, Color(0xFF7772B8)),
  Module('Quick Panel', 'Control center customization',
      Icons.grid_view_rounded, Color(0xFF528FC2)),
  Module('Icon Studio', 'Application icons',
      Icons.apps_rounded, Color(0xFFB47A54)),
  Module('Volume Panel', 'Volume panel style',
      Icons.volume_up_outlined, Color(0xFF6882C0)),
  Module('Home Up', 'Home screen layout',
      Icons.home_outlined, Color(0xFF5B9676)),
  Module('Notifications', 'Notification appearance',
      Icons.notifications_none, Color(0xFFC18E45)),
  Module('Navigation', 'Navigation settings',
      Icons.smartphone_outlined, Color(0xFF718995)),
  Module('Sound Assistant', 'Audio tools',
      Icons.graphic_eq, Color(0xFF9872B5)),
  Module('Battery Guardian', 'Battery care',
      Icons.battery_charging_full, Color(0xFF4B9C91)),
  Module('App Manager', 'Application management',
      Icons.widgets_outlined, Color(0xFF8C806F)),
  Module('Privacy', 'Privacy controls',
      Icons.shield_outlined, Color(0xFF668B9B)),
  Module('Edge Lighting', 'Lighting effects',
      Icons.wb_twilight_outlined, Color(0xFFB56E9E)),
  Module('Widget Studio', 'Widget customization',
      Icons.dashboard_customize_outlined, Color(0xFF72956E)),
];

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String search = '';

  @override
  Widget build(BuildContext context) {
    final list = modules.where((m) =>
        m.name.toLowerCase().contains(search.toLowerCase())).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Hyper Lock',
            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 23)),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const AboutPage())),
          )
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 8, 20, 4),
            child: Text('Modules',
                style: TextStyle(
                    fontSize: 29,
                    fontWeight: FontWeight.w800,
                    color: dark)),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 0, 20, 16),
            child: Text('Customize your Xiaomi device',
                style: TextStyle(color: muted, fontSize: 13)),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: TextField(
              onChanged: (v) => setState(() => search = v),
              decoration: InputDecoration(
                hintText: 'Search modules',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
              itemCount: list.length,
              separatorBuilder: (_, __) =>
                  const Divider(height: 1, indent: 65),
              itemBuilder: (context, index) {
                final module = list[index];
                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                      horizontal: 5, vertical: 7),
                  leading: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: module.color.withOpacity(.12),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(module.icon,
                        color: module.color, size: 25),
                  ),
                  title: Text(module.name,
                      style: const TextStyle(
                          fontWeight: FontWeight.w700, fontSize: 15)),
                  subtitle: Text(module.description,
                      style: const TextStyle(
                          color: muted, fontSize: 11)),
                  trailing: const Icon(Icons.chevron_right,
                      color: muted),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ModulePage(module: module),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class ModulePage extends StatefulWidget {
  final Module module;

  const ModulePage({super.key, required this.module});

  @override
  State<ModulePage> createState() => _ModulePageState();
}

class _ModulePageState extends State<ModulePage> {
  final Map<String, bool> switches = {};
  final Map<String, String> choices = {};

  Widget section(String title) => Padding(
        padding: const EdgeInsets.only(bottom: 9, top: 8),
        child: Text(title,
            style: const TextStyle(
                color: muted,
                fontWeight: FontWeight.w800,
                fontSize: 11,
                letterSpacing: 1)),
      );

  Widget group(List<Widget> children) => Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16)),
        child: Column(children: children),
      );

  Widget toggle(String title, {bool initial = false}) {
    return group([
      SwitchListTile(
        value: switches[title] ?? initial,
        activeColor: dark,
        title: Text(title,
            style: const TextStyle(
                fontSize: 13, fontWeight: FontWeight.w600)),
        onChanged: (v) => setState(() => switches[title] = v),
      )
    ]);
  }

  Widget option(String title, List<String> values,
      {String initial = ''}) {
    final selected = choices[title] ?? initial;
    return group([
      ListTile(
        title: Text(title,
            style: const TextStyle(
                fontSize: 13, fontWeight: FontWeight.w600)),
        subtitle: Text(selected,
            style: const TextStyle(color: muted, fontSize: 12)),
        trailing: const Icon(Icons.chevron_right, color: muted),
        onTap: () => showModalBottomSheet(
          context: context,
          showDragHandle: true,
          builder: (ctx) => SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.all(15),
                  child: Text(title,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 17)),
                ),
                ...values.map((v) => ListTile(
                      title: Text(v),
                      trailing: selected == v
                          ? const Icon(Icons.check_circle)
                          : null,
                      onTap: () {
                        setState(() => choices[title] = v);
                        Navigator.pop(ctx);
                      },
                    )),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      )
    ]);
  }

  Widget action(String title, IconData icon) => group([
        ListTile(
          leading: Icon(icon, color: widget.module.color),
          title: Text(title,
              style: const TextStyle(
                  fontWeight: FontWeight.w600, fontSize: 13)),
          trailing: const Icon(Icons.chevron_right, color: muted),
          onTap: () => ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
                content: Text(
                    'Open the corresponding Android settings on your device.')),
          ),
        )
      ]);

  List<Widget> content() {
    switch (widget.module.name) {
      case 'Theme Park':
        return [
          section('THEME DESIGN'),
          option('Theme preset',
              ['Minimal', 'Ocean', 'Lavender', 'Sunset'],
              initial: 'Minimal'),
          section('COLORS'),
          option('Accent color',
              ['Blue', 'Purple', 'Green', 'Orange', 'Pink'],
              initial: 'Blue'),
          toggle('Dark appearance preview'),
          toggle('Custom keyboard colors'),
          toggle('Quick panel color preview'),
          action('Preview theme', Icons.visibility_outlined),
        ];

      case 'Lock Screen':
        return [
          section('CLOCK STYLE'),
          option('Clock design',
              ['Digital', 'Analog', 'Minimal', 'Large'],
              initial: 'Digital'),
          toggle('Show date', initial: true),
          toggle('Show weather preview'),
          section('LOCK SCREEN'),
          option('Shortcut layout',
              ['Two shortcuts', 'One shortcut', 'Hidden'],
              initial: 'Two shortcuts'),
          toggle('Show notification preview'),
          action('Lock screen settings', Icons.open_in_new),
        ];

      case 'Quick Panel':
        return [
          section('PANEL LAYOUT'),
          option('Panel style',
              ['Compact', 'Expanded', 'Classic'],
              initial: 'Expanded'),
          toggle('Show tile labels', initial: true),
          toggle('Rounded tile preview', initial: true),
          section('QUICK TILES'),
          group([
            const Padding(
              padding: EdgeInsets.all(15),
              child: Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  Tile(Icons.wifi, 'Wi-Fi'),
                  Tile(Icons.bluetooth, 'Bluetooth'),
                  Tile(Icons.flashlight_on, 'Flashlight'),
                  Tile(Icons.battery_saver, 'Battery'),
                  Tile(Icons.screen_rotation, 'Rotation'),
                  Tile(Icons.do_not_disturb, 'DND'),
                ],
              ),
            )
          ]),
          action('Control center settings', Icons.open_in_new),
        ];

      case 'Icon Studio':
        return [
          section('ICON APPEARANCE'),
          option('Icon shape',
              ['Rounded', 'Circle', 'Squircle', 'Square'],
              initial: 'Squircle'),
          option('Icon size', ['Small', 'Default', 'Large'],
              initial: 'Default'),
          toggle('Show app names', initial: true),
          toggle('Hide icon background'),
          action('Icon preview', Icons.apps),
        ];

      case 'Volume Panel':
        return [
          section('VOLUME PANEL STYLE'),
          option('Panel position', ['Right', 'Left', 'Center'],
              initial: 'Right'),
          option('Slider direction', ['Vertical', 'Horizontal'],
              initial: 'Vertical'),
          toggle('Show media volume', initial: true),
          toggle('Show ringtone volume', initial: true),
          action('Sound settings', Icons.volume_up),
        ];

      case 'Home Up':
        return [
          section('HOME SCREEN'),
          option('Home screen grid',
              ['4 × 5', '4 × 6', '5 × 6', '5 × 7'],
              initial: '4 × 6'),
          option('App drawer',
              ['Vertical', 'Horizontal', 'Disabled'],
              initial: 'Vertical'),
          toggle('Loop home screen pages'),
          toggle('Show app suggestions'),
          section('FOLDERS'),
          option('Folder layout', ['2 × 2', '3 × 3', '4 × 4'],
              initial: '3 × 3'),
          action('Home screen settings', Icons.home),
        ];

      case 'Notifications':
        return [
          section('NOTIFICATION DISPLAY'),
          option('Notification style',
              ['Detailed', 'Compact', 'Minimal'],
              initial: 'Detailed'),
          toggle('Group notifications by app', initial: true),
          toggle('Show app icons', initial: true),
          toggle('Show notification preview'),
          action('App notification settings', Icons.notifications),
        ];

      case 'Navigation':
        return [
          section('NAVIGATION MODE'),
          option('Navigation preference',
              ['Gesture navigation', '3-button navigation'],
              initial: 'Gesture navigation'),
          toggle('Show gesture hint preview', initial: true),
          toggle('Vibration feedback preference'),
          action('System navigation settings', Icons.smartphone),
        ];

      case 'Sound Assistant':
        return [
          section('AUDIO TOOLS'),
          toggle('Separate app sound guide'),
          toggle('Bluetooth audio guide'),
          toggle('Volume key guide'),
          action('Sound settings', Icons.graphic_eq),
        ];

      case 'Battery Guardian':
        return [
          section('BATTERY CARE'),
          group([
            const ListTile(
              leading: Icon(Icons.battery_saver),
              title: Text('Battery optimization'),
              subtitle: Text(
                  'Review background activity and battery usage.'),
            )
          ]),
          group([
            const ListTile(
              leading: Icon(Icons.bolt),
              title: Text('Charging habits'),
              subtitle: Text(
                  'Avoid excessive heat and use a suitable charger.'),
            )
          ]),
          action('Battery settings', Icons.open_in_new),
        ];

      case 'App Manager':
        return [
          section('APPLICATIONS'),
          group([
            const ListTile(
              leading: Icon(Icons.apps),
              title: Text('Default applications'),
              subtitle: Text(
                  'Choose your default browser, phone and messaging apps.'),
            )
          ]),
          group([
            const ListTile(
              leading: Icon(Icons.security),
              title: Text('App permissions'),
              subtitle: Text(
                  'Review camera, microphone and location access.'),
            )
          ]),
          action('Application settings', Icons.open_in_new),
        ];

      case 'Privacy':
        return [
          section('PRIVACY CONTROLS'),
          group([
            const ListTile(
              leading: Icon(Icons.admin_panel_settings),
              title: Text('Permission manager'),
              subtitle: Text(
                  'Review permissions granted to installed apps.'),
            )
          ]),
          group([
            const ListTile(
              leading: Icon(Icons.privacy_tip),
              title: Text('Privacy dashboard'),
              subtitle: Text(
                  'Review recent access to sensitive permissions.'),
            )
          ]),
          action('Privacy settings', Icons.open_in_new),
        ];

      case 'Edge Lighting':
        return [
          section('LIGHTING EFFECT'),
          option('Effect style', ['Glow', 'Pulse', 'Wave'],
              initial: 'Glow'),
          option('Effect color', ['Blue', 'Purple', 'Green', 'Pink'],
              initial: 'Blue'),
          toggle('Lighting preview'),
          action('Preview lighting', Icons.light_mode),
        ];

      case 'Widget Studio':
        return [
          section('WIDGET PRESETS'),
          option('Widget layout', ['Minimal', 'Cards', 'Compact'],
              initial: 'Minimal'),
          toggle('Show date in widget', initial: true),
          toggle('Show weather placeholder'),
          action('Preview widget', Icons.dashboard),
        ];
      default:
        return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    final m = widget.module;
    return Scaffold(
      appBar: AppBar(
        title: Text(m.name,
            style: const TextStyle(fontWeight: FontWeight.w800)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(17),
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18)),
            child: Row(children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                    color: m.color.withOpacity(.12),
                    borderRadius: BorderRadius.circular(16)),
                child: Icon(m.icon, color: m.color, size: 29),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(m.name,
                          style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800)),
                      const SizedBox(height: 4),
                      Text(m.description,
                          style: const TextStyle(
                              fontSize: 12, color: muted)),
                    ]),
              )
            ]),
          ),
          const SizedBox(height: 15),
          ...content(),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(
                color: const Color(0xFFEDEEF1),
                borderRadius: BorderRadius.circular(13)),
            child: const Text(
              'Preview options change the appearance inside Hyper Lock only. Actual Android system customization requires compatible Xiaomi/HyperOS integration and permissions.',
              style: TextStyle(
                  color: muted, fontSize: 11, height: 1.5),
            ),
          )
        ],
      ),
    );
  }
}

class Tile extends StatelessWidget {
  final IconData icon;
  final String label;
  const Tile(this.icon, this.label, {super.key});

  @override
  Widget build(BuildContext context) => Container(
        width: 88,
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
            color: const Color(0xFFF1F2F5),
            borderRadius: BorderRadius.circular(13)),
        child: Column(children: [
          Icon(icon, color: dark),
          const SizedBox(height: 5),
          Text(label,
              style: const TextStyle(fontSize: 10, color: dark))
        ]),
      );
}

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('About Hyper Lock')),
        body: const Center(
          child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
 
