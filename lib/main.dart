
import 'package:flutter/material.dart';

void main() => runApp(const HyperLockApp());

const Color pageBg = Color(0xFFF7F7F9);
const Color ink = Color(0xFF24242A);
const Color grey = Color(0xFF888890);

class HyperLockApp extends StatelessWidget {
  const HyperLockApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hyper Lock',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: pageBg,
        colorScheme: ColorScheme.fromSeed(seedColor: ink),
        appBarTheme: const AppBarTheme(
          backgroundColor: pageBg,
          foregroundColor: ink,
          elevation: 0,
          centerTitle: false,
        ),
      ),
      home: const HomePage(),
    );
  }
}

class SettingItem {
  final String title;
  final String subtitle;
  final List<String> options;
  final bool isToggle;
  final bool initial;

  const SettingItem.choice(
    this.title,
    this.options, {
    this.subtitle = 'Choose an option',
  })  : isToggle = false,
        initial = false;

  const SettingItem.toggle(
    this.title, {
    this.initial = false,
    this.subtitle = '',
  })  : isToggle = true,
        options = const [];
}

class SettingSection {
  final String title;
  final List<SettingItem> items;

  const SettingSection(this.title, this.items);
}

class Module {
  final String name;
  final String category;
  final String description;
  final IconData icon;
  final Color color;
  final List<SettingSection> sections;

  const Module({
    required this.name,
    required this.category,
    required this.description,
    required this.icon,
    required this.color,
    required this.sections,
  });
}

const modules = <Module>[
  Module(
    name: 'Theme Park',
    category: 'Personalization',
    description: 'Create and customize themes',
    icon: Icons.palette_outlined,
    color: Color(0xFFE33B80),
    sections: [
      SettingSection('THEME', [
        SettingItem.choice('Theme style',
            ['Default', 'Minimal', 'Modern', 'Classic']),
        SettingItem.choice('Accent color',
            ['Blue', 'Purple', 'Green', 'Pink', 'Orange', 'Red']),
        SettingItem.toggle('Dark appearance'),
      ]),
      SettingSection('CUSTOMIZATION', [
        SettingItem.choice('Keyboard style',
            ['Default', 'Rounded', 'Minimal']),
        SettingItem.choice('Quick Panel colors',
            ['Blue', 'Purple', 'Green', 'Black']),
        SettingItem.toggle('Custom keyboard colors'),
      ]),
    ],
  ),
  Module(
    name: 'Lock Screen',
    category: 'Personalization',
    description: 'Customize your lock screen',
    icon: Icons.lock_outline,
    color: Color(0xFF7663C5),
    sections: [
      SettingSection('CLOCK', [
        SettingItem.choice('Clock style',
            ['Digital', 'Analog', 'Minimal', 'Modern']),
        SettingItem.choice('Clock position',
            ['Top', 'Center', 'Bottom']),
        SettingItem.toggle('Show date', initial: true),
      ]),
      SettingSection('DISPLAY', [
        SettingItem.toggle('Show notifications', initial: true),
        SettingItem.toggle('Show weather'),
        SettingItem.choice('Shortcut layout',
            ['Two shortcuts', 'One shortcut', 'Hidden']),
      ]),
    ],
  ),
  Module(
    name: 'Quick Panel',
    category: 'Personalization',
    description: 'Customize your control center',
    icon: Icons.grid_view_rounded,
    color: Color(0xFF438ACB),
    sections: [
      SettingSection('PANEL STYLE', [
        SettingItem.choice('Panel layout',
            ['Classic', 'Compact', 'Expanded']),
        SettingItem.choice('Tile shape',
            ['Rounded', 'Square', 'Circle']),
        SettingItem.toggle('Show tile labels', initial: true),
      ]),
      SettingSection('APPEARANCE', [
        SettingItem.choice('Panel color',
            ['Blue', 'Black', 'Purple', 'Green']),
        SettingItem.toggle('Show brightness slider', initial: true),
      ]),
    ],
  ),
  Module(
    name: 'Icon Studio',
    category: 'Personalization',
    description: 'Customize application icons',
    icon: Icons.apps_rounded,
    color: Color(0xFFD18A4C),
    sections: [
      SettingSection('ICON STYLE', [
        SettingItem.choice('Icon shape',
            ['Rounded', 'Circle', 'Square', 'Squircle']),
        SettingItem.choice('Icon size', ['Small', 'Default', 'Large']),
        SettingItem.toggle('Show application names', initial: true),
      ]),
    ],
  ),
  Module(
    name: 'Volume Panel',
    category: 'Personalization',
    description: 'Customize volume controls',
    icon: Icons.volume_up_outlined,
    color: Color(0xFF6682C2),
    sections: [
      SettingSection('VOLUME PANEL', [
        SettingItem.choice('Panel position', ['Left', 'Right']),
        SettingItem.choice('Slider direction',
            ['Vertical', 'Horizontal']),
        SettingItem.toggle('Show media volume', initial: true),
        SettingItem.toggle('Show ringtone volume', initial: true),
      ]),
    ],
  ),
  Module(
    name: 'Home Up',
    category: 'Personalization',
    description: 'Customize the home screen',
    icon: Icons.home_outlined,
    color: Color(0xFF559675),
    sections: [
      SettingSection('HOME SCREEN', [
        SettingItem.choice('Grid size',
            ['4 × 5', '4 × 6', '5 × 6', '5 × 7']),
        SettingItem.choice('App drawer',
            ['Vertical', 'Horizontal', 'Disabled']),
        SettingItem.toggle('Loop home screen pages'),
      ]),
      SettingSection('FOLDERS', [
        SettingItem.choice('Folder layout',
            ['2 × 2', '3 × 3', '4 × 4']),
      ]),
    ],
  ),
  Module(
    name: 'Notifications',
    category: 'Personalization',
    description: 'Manage notification appearance',
    icon: Icons.notifications_none,
    color: Color(0xFFC18E45),
    sections: [
      SettingSection('NOTIFICATIONS', [
        SettingItem.choice('Notification style',
            ['Detailed', 'Compact', 'Minimal']),
        SettingItem.toggle('Group notifications', initial: true),
        SettingItem.toggle('Show application icons', initial: true),
      ]),
    ],
  ),
  Module(
    name: 'Navigation',
    category: 'System',
    description: 'Navigation customization',
    icon: Icons.smartphone_outlined,
    color: Color(0xFF718995),
    sections: [
      SettingSection('NAVIGATION', [
        SettingItem.choice('Navigation mode',
            ['Gestures', 'Three buttons']),
        SettingItem.toggle('Show gesture hint', initial: true),
        SettingItem.toggle('Vibration feedback'),
      ]),
    ],
  ),
  Module(
    name: 'Sound Assistant',
    category: 'System',
    description: 'Audio control tools',
    icon: Icons.graphic_eq,
    color: Color(0xFF9872B5),
    sections: [
      SettingSection('SOUND', [
        SettingItem.toggle('Separate app sound'),
        SettingItem.toggle('Volume key control', initial: true),
        SettingItem.choice('Audio quality',
            ['Standard', 'High', 'Automatic']),
      ]),
    ],
  ),
  Module(
    name: 'Battery Guardian',
    category: 'System',
    description: 'Battery care and information',
    icon: Icons.battery_charging_full,
    color: Color(0xFF4B9C91),
    sections: [
      SettingSection('BATTERY', [
        SettingItem.choice('Battery mode',
            ['Balanced', 'Performance', 'Saver']),
        SettingItem.toggle('Charging reminders'),
        SettingItem.toggle('Battery care guide', initial: true),
      ]),
    ],
  ),
  Module(
    name: 'App Manager',
    category: 'Tools',
    description: 'Application management',
    icon: Icons.widgets_outlined,
    color: Color(0xFF8C806F),
    sections: [
      SettingSection('APPLICATIONS', [
        SettingItem.choice('Default applications',
            ['System default', 'Choose manually']),
        SettingItem.toggle('Application information'),
      ]),
    ],
  ),
  Module(
    name: 'Privacy',
    category: 'System',
    description: 'Privacy and permissions',
    icon: Icons.shield_outlined,
    color: Color(0xFF668B9B),
    sections: [
      SettingSection('PRIVACY', [
        SettingItem.toggle('Privacy reminders', initial: true),
        SettingItem.toggle('Permission alerts', initial: true),
        SettingItem.choice('Privacy display',
            ['Standard', 'Enhanced']),
      ]),
    ],
  ),
  Module(
    name: 'Edge Lighting',
    category: 'Personalization',
    description: 'Notification lighting effects',
    icon: Icons.wb_twilight_outlined,
    color: Color(0xFFB56E9E),
    sections: [
      SettingSection('LIGHTING', [
        SettingItem.choice('Effect style',
            ['Glow', 'Pulse', 'Wave']),
        SettingItem.choice('Effect color',
            ['Blue', 'Purple', 'Green', 'Pink']),
        SettingItem.toggle('Enable lighting preview'),
      ]),
    ],
  ),
  Module(
    name: 'Widget Studio',
    category: 'Personalization',
    description: 'Customize widgets',
    icon: Icons.dashboard_customize_outlined,
    color: Color(0xFF72956E),
    sections: [
      SettingSection('WIDGETS', [
        SettingItem.choice('Widget style',
            ['Minimal', 'Cards', 'Classic']),
        SettingItem.choice('Widget size',
            ['Small', 'Medium', 'Large']),
        SettingItem.toggle('Show date', initial: true),
      ]),
    ],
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
    final filtered = modules.where((m) {
      return m.name.toLowerCase().contains(search.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Hyper Lock',
          style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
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
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 8, 18, 15),
            child: TextField(
              onChanged: (value) => setState(() => search = value),
              decoration: InputDecoration(
                hintText: 'Search modules',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 0, 18, 25),
              children: [
                if (search.isEmpty)
                  const Text(
                    'Modules',
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                const SizedBox(height: 12),
                for (final category in [
                  'Personalization',
                  'System',
                  'Tools',
                ])
                  if (filtered.any((m) => m.category == category)) ...[
                    Padding(
                      padding: const EdgeInsets.only(top: 13, bottom: 7),
                      child: Text(
                        category.toUpperCase(),
                        style: const TextStyle(
                          color: grey,
                          fontWeight: FontWeight.bold,
                          fontSize: 11,
                          letterSpacing: 1.1,
                        ),
                      ),
                    ),
                    ...filtered
                        .where((m) => m.category == category)
                        .map((m) => ModuleRow(module: m)),
                  ],
                if (filtered.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(30),
                    child: Center(child: Text('No modules found')),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ModuleRow extends StatelessWidget {
  final Module module;

  const ModuleRow({super.key, required this.module});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ModulePage(module: module),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Container(
              width: 43,
              height: 43,
              decoration: BoxDecoration(
                color: module.color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(13),
              ),
              child: Icon(
                module.icon,
                color: module.color,
                size: 25,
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
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    module.description,
                    style: const TextStyle(
                      fontSize: 11,
                      color: grey,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right,
              color: grey,
              size: 22,
            ),
          ],
        ),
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
  final Map<String, bool> toggles = {};
  final Map<String, String> selections = {};

  void showChoices(SettingItem item) {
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
                  item.title,
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              ...item.options.map((option) {
                return ListTile(
                  title: Text(option),
                  trailing: selections[item.title] == option
                      ? const Icon(Icons.check_circle, color: ink)
                      : null,
                  onTap: () {
                    setState(() {
                      selections[item.title] = option;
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
  }

  Widget buildSetting(SettingItem item) {
    if (item.isToggle) {
      return SwitchListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 2),
        title: Text(
          item.title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: item.subtitle.isEmpty
            ? null
            : Text(item.subtitle),
        value: toggles[item.title] ?? item.initial,
        activeColor: ink,
        onChanged: (value) {
          setState(() => toggles[item.title] = value);
        },
      );
    }

    final selected = selections[item.title] ??
        (item.options.isNotEmpty ? item.options.first : '');

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 2),
      title: Text(
        item.title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        selected,
        style: const TextStyle(color: grey, fontSize: 12),
      ),
      trailing: const Icon(Icons.chevron_right, color: grey),
      onTap: () => showChoices(item),
    );
  }

  @override
  Widget build(BuildContext context) {
    final module = widget.module;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          module.name,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 18, 18, 30),
        children: [
          for (final section in module.sections) ...[
            Padding(
              padding: const EdgeInsets.only(top: 17, bottom: 8),
              child: Text(
                section.title,
                style: const TextStyle(
                  color: grey,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.1,
                ),
              ),
            ),
            ...section.items.map((item) => buildSetting(item)),
            const Divider(height: 15, color: Color(0xFFE6E6E9)),
          ],
          const SizedBox(height: 15),
          const Text(
            'Hyper Lock preview settings. Applying changes to Android '
            'system features requires compatible HyperOS integration '
            'and device permissions.',
            style: TextStyle(
              color: grey,
              fontSize: 11,
              height: 1.5,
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
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.tune, size: 70),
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

