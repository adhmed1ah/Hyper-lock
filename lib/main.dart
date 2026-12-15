import 'package:flutter/material.dart';

void main() {
  runApp(const HyperLock());
}

const Color background = Color(0xFFF6F6F8);
const Color foreground = Color(0xFF202127);

class HyperLock extends StatelessWidget {
  const HyperLock({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hyper Lock',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: foreground,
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
  final List<String> settings;

  const Module(
    this.name,
    this.description,
    this.icon,
    this.color,
    this.settings,
  );
}

const List<Module> modules = [
  Module('Theme Park', 'Customize themes',
      Icons.palette_outlined, Colors.pink,
      ['Theme style', 'Accent color', 'Keyboard style', 'Quick Panel colors']),
  Module('Lock Screen', 'Lock screen customization',
      Icons.lock_outline, Colors.deepPurple,
      ['Clock style', 'Clock position', 'Show date', 'Show notifications']),
  Module('Quick Panel', 'Customize control center',
      Icons.grid_view_rounded, Colors.blue,
      ['Panel style', 'Tile layout', 'Brightness slider', 'Tile labels']),
  Module('Icon Studio', 'Application icons',
      Icons.apps, Colors.orange,
      ['Icon shape', 'Icon size', 'Icon style', 'App names']),
  Module('Volume Panel', 'Volume customization',
      Icons.volume_up_outlined, Colors.indigo,
      ['Panel position', 'Slider style', 'Media volume', 'Ringtone volume']),
  Module('Home Up', 'Home screen settings',
      Icons.home_outlined, Colors.green,
      ['Home grid', 'App drawer', 'Folder style', 'Page animation']),
  Module('Notifications', 'Notification settings',
      Icons.notifications_outlined, Colors.amber,
      ['Notification style', 'App icons', 'Notification position']),
  Module('Navigation', 'Navigation customization',
      Icons.smartphone, Colors.blueGrey,
      ['Navigation mode', 'Gesture style', 'Gesture hint']),
  Module('Sound Assistant', 'Audio customization',
      Icons.graphic_eq, Colors.purple,
      ['Sound mode', 'Volume control', 'Audio output']),
  Module('Battery Guardian', 'Battery management',
      Icons.battery_charging_full, Colors.teal,
      ['Battery mode', 'Charging protection', 'Battery information']),
  Module('App Manager', 'Manage applications',
      Icons.widgets_outlined, Colors.brown,
      ['Application information', 'Default applications', 'Permissions']),
  Module('Privacy', 'Privacy controls',
      Icons.shield_outlined, Colors.cyan,
      ['Permission manager', 'Privacy dashboard', 'Security settings']),
  Module('Edge Lighting', 'Lighting effects',
      Icons.wb_twilight, Colors.pinkAccent,
      ['Effect style', 'Effect color', 'Animation speed']),
  Module('Widget Studio', 'Customize widgets',
      Icons.dashboard_customize, Colors.lightGreen,
      ['Widget style', 'Widget size', 'Widget layout']),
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
    final filtered = modules.where((m) =>
        m.name.toLowerCase().contains(search.toLowerCase())).toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: background,
        title: const Text(
          'Hyper Lock',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              Navigator.push(context,
                MaterialPageRoute(
                  builder: (_) => const AboutPage(),
                ));
            },
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 15, 20, 5),
            child: Text(
              'Modules',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'Customize your Xiaomi device',
              style: TextStyle(color: Colors.grey),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: (v) => setState(() => search = v),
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
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: filtered.length,
              separatorBuilder: (_, __) =>
                  const Divider(indent: 65, height: 1),
              itemBuilder: (context, index) {
                final m = filtered[index];

                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 6,
                    horizontal: 4,
                  ),
                  leading: Icon(m.icon, size: 32, color: m.color),
                  title: Text(
                    m.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  subtitle: Text(m.description),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Navigator.push(context,
                      MaterialPageRoute(
                        builder: (_) => ModulePage(module: m),
                      ));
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
  final Map<String, bool> enabled = {};
  final Map<String, String> selected = {};

  List<String> choices(String setting) {
    if (setting.toLowerCase().contains('color')) {
      return ['Blue', 'Purple', 'Green', 'Pink', 'Orange', 'Red', 'Black'];
    }
    if (setting.toLowerCase().contains('size')) {
      return ['Small', 'Default', 'Large'];
    }
    if (setting.toLowerCase().contains('clock')) {
      return ['Digital', 'Analog', 'Minimal', 'Modern'];
    }
    if (setting.toLowerCase().contains('position')) {
      return ['Left', 'Center', 'Right'];
    }
    if (setting.toLowerCase().contains('shape')) {
      return ['Circle', 'Rounded', 'Square', 'Squircle'];
    }
    if (setting.toLowerCase().contains('mode')) {
      return ['Default', 'Classic', 'Modern'];
    }
    return ['Default', 'Style 1', 'Style 2', 'Style 3'];
  }

  @override
  Widget build(BuildContext context) {
    final m = widget.module;

    return Scaffold(
      appBar: AppBar(
        title: Text(m.name),
        backgroundColor: background,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                Icon(m.icon, color: m.color, size: 42),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        m.name,
                        style: const TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        m.description,
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(top: 25, bottom: 12),
            child: Text(
              'CUSTOMIZATION',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
                letterSpacing: 1,
              ),
            ),
          ),
          ...m.settings.map((setting) {
            final value = selected[setting] ?? choices(setting).first;

            return Container(
              margin: const EdgeInsets.only(bottom: 9),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: ListTile(
                title: Text(
                  setting,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Text(value),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    showDragHandle: true,
                    builder: (sheetContext) {
                      return SafeArea(
                        child: ListView(
                          shrinkWrap: true,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(18),
                              child: Text(
                                setting,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            ...choices(setting).map((choice) {
                              return ListTile(
                                title: Text(choice),
                                trailing: value == choice
                                    ? const Icon(Icons.check_circle)
                                    : null,
                                onTap: () {
                                  setState(() {
                                    selected[setting] = choice;
                                  });
                                  Navigator.pop(sheetContext);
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
          }),
          const Padding(
            padding: EdgeInsets.only(top: 20, bottom: 10),
            child: Text(
              'FEATURES',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ),
          ...[
            'Enable module preview',
            'Show customization tips',
          ].map((title) {
            return Container(
              margin: const EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: SwitchListTile(
                title: Text(title),
                value: enabled[title] ?? false,
                onChanged: (value) {
                  setState(() => enabled[title] = value);
                },
              ),
            );
          }),
          const SizedBox(height: 20),
          const Text(
            'Note: These options currently control previews inside '
            'Hyper Lock. Actual system customization needs compatible '
            'HyperOS integration and permissions.',
            style: TextStyle(color: Colors.grey, fontSize: 12),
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
      appBar: AppBar(title: const Text('About Hyper Lock')),
      body: const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.tune, size: 75),
            SizedBox(height: 15),
            Text(
              'Hyper Lock',
              style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text('Customize your Xiaomi device'),
            SizedBox(height: 8),
            Text('Version 1.0.0'),
          ],
        ),
      ),
    );
  }
}
