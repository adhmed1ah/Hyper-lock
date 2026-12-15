
import 'package:flutter/material.dart';

void main() {
  runApp(const HyperLockApp());
}

const Color bg = Color(0xFFF5F6F8);
const Color dark = Color(0xFF202127);
const Color muted = Color(0xFF858791);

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
        appBarTheme: const AppBarTheme(
          backgroundColor: bg,
          foregroundColor: dark,
          elevation: 0,
        ),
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
  final List<String> options;
  final List<String> switches;

  const Module({
    required this.name,
    required this.description,
    required this.icon,
    required this.color,
    this.options = const [],
    this.switches = const [],
  });
}

final List<Module> modules = [
  Module(
    name: 'Theme Park',
    description: 'Themes and colors',
    icon: Icons.palette_outlined,
    color: const Color(0xFFB66C8D),
    options: ['Theme preset', 'Accent color', 'Keyboard style'],
    switches: ['Dark appearance preview', 'Custom keyboard colors'],
  ),
  Module(
    name: 'Lock Screen',
    description: 'Clock and lock screen',
    icon: Icons.lock_outline,
    color: const Color(0xFF7772B8),
    options: ['Clock design', 'Clock position', 'Shortcut layout'],
    switches: ['Show date', 'Show weather', 'Show notifications'],
  ),
  Module(
    name: 'Quick Panel',
    description: 'Control center customization',
    icon: Icons.grid_view_rounded,
    color: const Color(0xFF528FC2),
    options: ['Panel style', 'Tile layout', 'Tile shape'],
    switches: ['Show tile labels', 'Rounded tiles', 'Show brightness slider'],
  ),
  Module(
    name: 'Icon Studio',
    description: 'Application icons',
    icon: Icons.apps_rounded,
    color: const Color(0xFFB47A54),
    options: ['Icon shape', 'Icon size', 'Icon style'],
    switches: ['Show app names', 'Hide icon background'],
  ),
  Module(
    name: 'Volume Panel',
    description: 'Volume panel style',
    icon: Icons.volume_up_outlined,
    color: const Color(0xFF6882C0),
    options: ['Panel position', 'Slider direction', 'Panel style'],
    switches: ['Show media volume', 'Show ringtone volume'],
  ),
  Module(
    name: 'Home Up',
    description: 'Home screen layout',
    icon: Icons.home_outlined,
    color: const Color(0xFF5B9676),
    options: ['Home screen grid', 'App drawer', 'Folder layout'],
    switches: ['Loop home pages', 'Show app suggestions'],
  ),
  Module(
    name: 'Notifications',
    description: 'Notification appearance',
    icon: Icons.notifications_none,
    color: const Color(0xFFC18E45),
    options: ['Notification style', 'Notification position'],
    switches: ['Group notifications', 'Show app icons', 'Show previews'],
  ),
  Module(
    name: 'Navigation',
    description: 'Navigation settings',
    icon: Icons.smartphone_outlined,
    color: const Color(0xFF718995),
    options: ['Navigation mode', 'Gesture sensitivity'],
    switches: ['Show gesture hint', 'Vibration feedback'],
  ),
  Module(
    name: 'Sound Assistant',
    description: 'Audio tools',
    icon: Icons.graphic_eq,
    color: const Color(0xFF9872B5),
    options: ['Audio output', 'Sound quality'],
    switches: ['Separate app sound', 'Volume key control'],
  ),
  Module(
    name: 'Battery Guardian',
    description: 'Battery care',
    icon: Icons.battery_charging_full,
    color: const Color(0xFF4B9C91),
    options: ['Battery mode', 'Charging protection'],
    switches: ['Battery saver guide', 'Battery notifications'],
  ),
  Module(
    name: 'App Manager',
    description: 'Application management',
    icon: Icons.widgets_outlined,
    color: const Color(0xFF8C806F),
    options: ['Default applications', 'App permissions'],
    switches: ['Show installed apps', 'Show app information'],
  ),
  Module(
    name: 'Privacy',
    description: 'Privacy controls',
    icon: Icons.shield_outlined,
    color: const Color(0xFF668B9B),
    options: ['Permission manager', 'Privacy dashboard'],
    switches: ['Privacy reminders', 'Permission alerts'],
  ),
  Module(
    name: 'Edge Lighting',
    description: 'Lighting effects',
    icon: Icons.wb_twilight_outlined,
    color: const Color(0xFFB56E9E),
    options: ['Effect style', 'Effect color', 'Animation speed'],
    switches: ['Lighting preview', 'Show notification lighting'],
  ),
  Module(
    name: 'Widget Studio',
    description: 'Widget customization',
    icon: Icons.dashboard_customize_outlined,
    color: const Color(0xFF72956E),
    options: ['Widget layout', 'Widget size', 'Widget style'],
    switches: ['Show date', 'Show weather preview'],
  ),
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
    final filtered = modules.where((module) {
      return module.name.toLowerCase().contains(search.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Hyper Lock',
          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 23),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const AboutPage(),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 12, 20, 4),
            child: Text(
              'Modules',
              style: TextStyle(
                fontSize: 29,
                fontWeight: FontWeight.w800,
                color: dark,
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 0, 20, 16),
            child: Text(
              'Customize your Xiaomi device',
              style: TextStyle(color: muted, fontSize: 13),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              onChanged: (value) {
                setState(() => search = value);
              },
              decoration: InputDecoration(
                hintText: 'Search modules',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: filtered.isEmpty
                ? const Center(child: Text('No modules found'))
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) =>
                        const Divider(height: 1, indent: 65),
                    itemBuilder: (context, index) {
                      final module = filtered[index];

                      return ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 7,
                        ),
                        leading: Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: module.color.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(
                            module.icon,
                            color: module.color,
                            size: 25,
                          ),
                        ),
                        title: Text(
                          module.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                          ),
                        ),
                        subtitle: Text(
                          module.description,
                          style: const TextStyle(
                            color: muted,
                            fontSize: 11,
                          ),
                        ),
                        trailing: const Icon(
                          Icons.chevron_right,
                          color: muted,
                        ),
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

class ModulePage extends StatefulWidget {
  final Module module;

  const ModulePage({super.key, required this.module});

  @override
  State<ModulePage> createState() => _ModulePageState();
}

class _ModulePageState extends State<ModulePage> {
  final Map<String, bool> switches = {};
  final Map<String, String> selections = {};

  List<String> getValues(String title) {
    if (title.toLowerCase().contains('color')) {
      return ['Blue', 'Purple', 'Green', 'Orange', 'Pink', 'Red', 'Black'];
    }
    if (title.toLowerCase().contains('size')) {
      return ['Small', 'Default', 'Large'];
    }
    if (title.toLowerCase().contains('clock')) {
      return ['Digital', 'Analog', 'Minimal', 'Large'];
    }
    if (title.toLowerCase().contains('grid')) {
      return ['4 × 5', '4 × 6', '5 × 6', '5 × 7'];
    }
    if (title.toLowerCase().contains('position')) {
      return ['Left', 'Center', 'Right'];
    }
    if (title.toLowerCase().contains('shape')) {
      return ['Rounded', 'Circle', 'Squircle', 'Square'];
    }
    if (title.toLowerCase().contains('style')) {
      return ['Minimal', 'Classic', 'Modern', 'Compact'];
    }
    if (title.toLowerCase().contains('mode')) {
      return ['Default', 'Performance', 'Battery Saver'];
    }
    return ['Default', 'Option 1', 'Option 2', 'Option 3'];
  }

  Widget section(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 18, bottom: 9),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          color: muted,
          fontWeight: FontWeight.w800,
          fontSize: 11,
          letterSpacing: 1,
        ),
      ),
    );
  }

  Widget optionTile(String title) {
    final values = getValues(title);
    final selected = selections[title] ?? values.first;

    return Container(
      margin: const EdgeInsets.only(bottom: 9),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          selected,
          style: const TextStyle(color: muted, fontSize: 12),
        ),
        trailing: const Icon(Icons.chevron_right, color: muted),
        onTap: () {
          showModalBottomSheet(
            context: context,
            showDragHandle: true,
            builder: (ctx) {
              return SafeArea(
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    ...values.map((value) {
                      return ListTile(
                        title: Text(value),
                        trailing: selected == value
                            ? const Icon(Icons.check_circle, color: dark)
                            : null,
                        onTap: () {
                          setState(() {
                            selections[title] = value;
                          });
                          Navigator.pop(ctx);
                        },
                      );
                    }),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget switchTile(String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 9),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: SwitchListTile(
        value: switches[title] ?? false,
        activeColor: dark,
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        onChanged: (value) {
          setState(() {
            switches[title] = value;
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final module = widget.module;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          module.name,
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(17),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                Container(
                  width: 54,
                  height: 54,
                  decoration: BoxDecoration(
                    color: module.color.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    module.icon,
                    color: module.color,
                    size: 29,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        module.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        module.description,
                        style: const TextStyle(
                          fontSize: 12,
                          color: muted,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (module.options.isNotEmpty) ...[
            section('Customization'),
            ...module.options.map(optionTile),
          ],
          if (module.switches.isNotEmpty) ...[
            section('Settings'),
            ...module.switches.map(switchTile),
          ],
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFEDEEF1),
              borderRadius: BorderRadius.circular(13),
            ),
            child: const Text(
              'These settings currently change previews inside Hyper Lock. '
              'Applying changes to the actual Android system requires '
              'compatible Xiaomi or HyperOS APIs and permissions.',
              style: TextStyle(
                color: muted,
                fontSize: 11,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Hyper Lock'),
      ),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.tune,
                size: 75,
                color: dark,
              ),
              SizedBox(height: 18),
              Text(
                'Hyper Lock',
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.w800,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Customize your Xiaomi device',
                style: TextStyle(color: muted),
              ),
              SizedBox(height: 12),
              Text(
                'Version 1.0.0',
                style: TextStyle(color: muted),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
