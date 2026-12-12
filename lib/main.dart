
import 'package:flutter/material.dart';

void main() {
  runApp(const HyperLockApp());
}

const Color bg = Color(0xFFF5F6F8);
const Color dark = Color(0xFF191B20);
const Color gray = Color(0xFF858A94);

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
  Module('Theme Park', 'Customize themes and colors',
      Icons.palette_outlined, Color(0xFFD47C63), [
    'Theme preview',
    'Color palette',
    'Dark mode',
    'Keyboard colors',
    'Quick panel colors',
    'Icon style',
  ]),
  Module('Lock Screen', 'Customize your lock screen',
      Icons.lock_outline, Color(0xFF8177C8), [
    'Clock style',
    'Show date',
    'Weather preview',
    'Notification preview',
    'Lock screen shortcuts',
  ]),
  Module('Quick Panel', 'Control center customization',
      Icons.grid_view_rounded, Color(0xFF5294C8), [
    'Wi-Fi tile',
    'Bluetooth tile',
    'Brightness slider',
    'Media player',
    'Rounded tiles',
    'Tile labels',
  ]),
  Module('Icon Studio', 'Customize app icon appearance',
      Icons.apps_rounded, Color(0xFFB66E9D), [
    'Rounded icons',
    'Icon labels',
    'Large icons',
    'Icon preview',
  ]),
  Module('Volume Panel', 'Customize volume panel',
      Icons.volume_up_outlined, Color(0xFF6685C5), [
    'Volume panel preview',
    'Media volume',
    'Ringtone volume',
    'Vertical slider',
    'Sound mode',
  ]),
  Module('Home Up', 'Home screen customization',
      Icons.home_outlined, Color(0xFF5C9C75), [
    'Home screen grid',
    'App drawer',
    'Folder preview',
    'Swipe gestures',
    'Page navigation',
  ]),
  Module('Notifications', 'Notification appearance',
      Icons.notifications_none, Color(0xFFD39A4C), [
    'Notification cards',
    'Grouped notifications',
    'App icons',
    'Compact layout',
  ]),
  Module('Navigation', 'Navigation and gesture options',
      Icons.smartphone_outlined, Color(0xFF718995), [
    'Gesture bar',
    'Three-button navigation',
    'Gesture guide',
  ]),
  Module('Sound Assistant', 'Audio tools and settings',
      Icons.graphic_eq, Color(0xFF9872B5), [
    'Audio panel preview',
    'Per-app volume guide',
    'Bluetooth audio guide',
    'Volume key guide',
  ]),
  Module('Battery Guardian', 'Battery information',
      Icons.battery_charging_full, Color(0xFF4B9C91), [
    'Battery tips',
    'Charging information',
    'Power saving guide',
  ]),
  Module('App Manager', 'Application management',
      Icons.widgets_outlined, Color(0xFF9B806D), [
    'App settings guide',
    'Default applications',
    'Storage information',
  ]),
];

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String search = '';
  String category = 'All';

  @override
  Widget build(BuildContext context) {
    final filtered = modules.where((module) {
      final matchesSearch =
          module.name.toLowerCase().contains(search.toLowerCase());

      final matchesCategory = category == 'All' ||
          (category == 'Appearance' &&
              ['Theme Park', 'Lock Screen', 'Quick Panel',
                      'Icon Studio', 'Volume Panel', 'Home Up']
                  .contains(module.name)) ||
          (category == 'System' &&
              ['Notifications', 'Navigation', 'App Manager']
                  .contains(module.name)) ||
          (category == 'Sound' &&
              ['Sound Assistant', 'Volume Panel'].contains(module.name));

      return matchesSearch && matchesCategory;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Hyper Lock',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 23),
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
            padding: EdgeInsets.fromLTRB(20, 5, 20, 2),
            child: Text(
              'Modules',
              style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.bold,
                color: dark,
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'Personalize your Xiaomi device',
              style: TextStyle(color: gray, fontSize: 13),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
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
          SizedBox(
            height: 43,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                for (final item in [
                  'All',
                  'Appearance',
                  'Sound',
                  'System'
                ])
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(item),
                      selected: category == item,
                      onSelected: (_) {
                        setState(() => category = item);
                      },
                      selectedColor: dark,
                      labelStyle: TextStyle(
                        color: category == item ? Colors.white : dark,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 5, 16, 25),
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final module = filtered[index];

                return ModuleCard(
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
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        child: InkWell(
          borderRadius: BorderRadius.circular(17),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Container(
                  width: 49,
                  height: 49,
                  decoration: BoxDecoration(
                    color: module.color.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Icon(
                    module.icon,
                    color: module.color,
                    size: 26,
                  ),
                ),
                const SizedBox(width: 13),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        module.name,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: dark,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        module.description,
                        style: const TextStyle(
                          fontSize: 11,
                          color: gray,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.chevron_right,
                  color: gray,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ModulePage extends StatefulWidget {
  final Module module;

  const ModulePage({
    super.key,
    required this.module,
  });

  @override
  State<ModulePage> createState() => _ModulePageState();
}

class _ModulePageState extends State<ModulePage> {
  final Map<String, bool> switches = {};

  @override
  Widget build(BuildContext context) {
    final module = widget.module;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          module.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                Container(
                  width: 55,
                  height: 55,
                  decoration: BoxDecoration(
                    color: module.color.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    module.icon,
                    color: module.color,
                    size: 30,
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
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        module.description,
                        style: const TextStyle(
                          color: gray,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'SETTINGS',
            style: TextStyle(
              color: gray,
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 9),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(17),
            ),
            child: Column(
              children: [
                for (int i = 0; i < module.settings.length; i++) ...[
                  SwitchListTile(
                    value: switches[module.settings[i]] ?? false,
                    onChanged: (value) {
                      setState(() {
                        switches[module.settings[i]] = value;
                      });
                    },
                    title: Text(
                      module.settings[i],
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    activeColor: dark,
                    secondary: Icon(
                      Icons.tune,
                      color: module.color,
                    ),
                  ),
                  if (i != module.settings.length - 1)
                    const Divider(height: 1, indent: 55),
                ],
              ],
            ),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFE9EBEF),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Text(
              'Note: These switches currently control the preview inside Hyper Lock. Actual Android system customization requires device-specific permissions and integration.',
              style: TextStyle(
                color: gray,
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
      appBar: AppBar(title: const Text('About Hyper Lock')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(25),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.tune, size: 60, color: dark),
              SizedBox(height: 15),
              Text(
                'Hyper Lock',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Customization hub for Xiaomi, Redmi and POCO devices.',
                textAlign: TextAlign.center,
                style: TextStyle(color: gray),
              ),
              SizedBox(height: 12),
              Text(
                'Version 1.0.2',
                style: TextStyle(color: gray, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
