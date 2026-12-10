
import 'package:flutter/material.dart';

void main() {
  runApp(const HyperLockApp());
}

const Color bg = Color(0xFF090A10);
const Color panel = Color(0xFF191B27);
const Color panel2 = Color(0xFF242738);
const Color accent = Color(0xFFFF4FA3);

class HyperLockApp extends StatelessWidget {
  const HyperLockApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hyper Lock',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: const ColorScheme.dark(
          primary: accent,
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

  const Module(
    this.name,
    this.description,
    this.icon,
    this.color,
  );
}

const List<Module> modules = [
  Module('Theme Park', 'Create your own themes', Icons.palette, Color(0xFFE85C9C)),
  Module('Sound Assistant', 'Customize sound and volume', Icons.volume_up, Color(0xFF8B7CFF)),
  Module('Wonderland', 'Create moving wallpapers', Icons.wallpaper, Color(0xFF4CA9FF)),
  Module('Lock Screen', 'Customize your lock screen', Icons.lock, Color(0xFFFFA45B)),
  Module('Keys Cafe', 'Customize your keyboard', Icons.keyboard, Color(0xFF55C9B5)),
  Module('Clock Face', 'Clock styles and designs', Icons.access_time, Color(0xFFB58AFF)),
  Module('Home Up', 'Customize your home screen', Icons.home, Color(0xFF69B5F5)),
  Module('Quick Panel', 'Customize quick settings', Icons.tune, Color(0xFFFFBD59)),
  Module('Notifications', 'Manage notification appearance', Icons.notifications, Color(0xFFEA7E86)),
  Module('Navigation', 'Customize navigation controls', Icons.navigation, Color(0xFF6CC7D8)),
  Module('One Hand Operation', 'Gesture shortcuts', Icons.swipe, Color(0xFF9C91E8)),
  Module('Battery Guardian', 'Battery information and tools', Icons.battery_charging_full, Color(0xFF78C98C)),
  Module('Thermal Guardian', 'Device temperature information', Icons.thermostat, Color(0xFFFF946C)),
  Module('App Manager', 'Manage your applications', Icons.apps, Color(0xFF7EACF5)),
];

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final shown = selectedTab == 0
        ? modules
        : modules.where((m) =>
            m.name == 'Battery Guardian' ||
            m.name == 'Thermal Guardian' ||
            m.name == 'App Manager' ||
            m.name == 'Sound Assistant').toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: bg,
        title: const Text(
          'Hyper Lock',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.more_vert),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: Row(
              children: [
                Expanded(
                  child: _tabButton('Modules', 0),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _tabButton('Performance', 1),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
              itemCount: shown.length,
              itemBuilder: (context, index) {
                final module = shown[index];
                return ModuleCard(
                  module: module,
                  onTap: () => openModule(context, module),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _tabButton(String title, int index) {
    final active = selectedTab == index;

    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () => setState(() => selectedTab = index),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: active ? accent : panel,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: active ? Colors.white : Colors.white70,
            fontWeight: FontWeight.bold,
          ),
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
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 9,
        ),
        leading: Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: module.color.withAlpha(35),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Icon(module.icon, color: module.color, size: 27),
        ),
        title: Text(
          module.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(
            module.description,
            style: const TextStyle(color: Colors.white60, fontSize: 12),
          ),
        ),
        trailing: const Icon(Icons.chevron_right, color: Colors.white70),
        onTap: onTap,
      ),
    );
  }
}

void openModule(BuildContext context, Module module) {
  Widget page;

  switch (module.name) {
    case 'Theme Park':
      page = const ThemeParkPage();
      break;
    case 'Sound Assistant':
      page = const SoundAssistantPage();
      break;
    case 'Wonderland':
      page = const WonderlandPage();
      break;
    default:
      page = GenericModulePage(module: module);
  }

  Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => page),
  );
}

class ThemeParkPage extends StatefulWidget {
  const ThemeParkPage({super.key});

  @override
  State<ThemeParkPage> createState() => _ThemeParkPageState();
}

class _ThemeParkPageState extends State<ThemeParkPage> {
  final List<String> tabs = [
    'Theme',
    'Keyboard',
    'Quick Panel',
    'Icon',
    'Volume Panel',
  ];

  final List<Color> colors = [
    const Color(0xFFE5DDEB),
    const Color(0xFF6D536C),
    const Color(0xFFF2A6C5),
    const Color(0xFFFF9C83),
    const Color(0xFF8F3E68),
    const Color(0xFF263A63),
    const Color(0xFF477E75),
    const Color(0xFFDAAD5D),
  ];

  int selectedTab = 0;
  int selectedColor = 0;
  final List<String> savedThemes = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Theme Park'),
        backgroundColor: bg,
      ),
      body: Column(
        children: [
          SizedBox(
            height: 54,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: tabs.length,
              itemBuilder: (context, index) {
                final active = selectedTab == index;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(tabs[index]),
                    selected: active,
                    selectedColor: accent,
                    backgroundColor: panel,
                    onSelected: (_) {
                      setState(() => selectedTab = index);
                    },
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(
                  '${tabs[selectedTab]} designs',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 14),
                if (selectedTab == 0) _themeGallery(),
                if (selectedTab == 1) _keyboardGallery(),
                if (selectedTab == 2) _quickPanelGallery(),
                if (selectedTab == 3) _iconGallery(),
                if (selectedTab == 4) _volumeGallery(),
                const SizedBox(height: 24),
                const Text(
                  'Choose your colors',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: List.generate(colors.length, (index) {
                    return GestureDetector(
                      onTap: () => setState(() => selectedColor = index),
                      child: Container(
                        width: 43,
                        height: 43,
                        decoration: BoxDecoration(
                          color: colors[index],
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: selectedColor == index
                                ? Colors.white
                                : Colors.transparent,
                            width: 3,
                          ),
                        ),
                        child: selectedColor == index
                            ? const Icon(Icons.check, color: Colors.black)
                            : null,
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 22),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: accent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  onPressed: _createTheme,
                  icon: const Icon(Icons.add),
                  label: const Text('Create new design'),
                ),
                const SizedBox(height: 20),
                if (savedThemes.isNotEmpty) ...[
                  const Text(
                    'My designs',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  ...savedThemes.map(
                    (name) => ListTile(
                      leading: const Icon(Icons.palette, color: accent),
                      title: Text(name),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () {
                          setState(() => savedThemes.remove(name));
                        },
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _themeGallery() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 0.78,
      children: List.generate(6, (index) {
        return _designCard(
          'Theme ${index + 1}',
          colors[index % colors.length],
          Icons.phone_android,
        );
      }),
    );
  }

  Widget _keyboardGallery() {
    return Column(
      children: [
        _keyboardPreview(),
        const SizedBox(height: 14),
        _optionTile('Keyboard background', 'Choose a keyboard background'),
        _optionTile('Key shape', 'Rounded, square and custom keys'),
        _optionTile('Key color', 'Change the color of each key'),
        _optionTile('Key sound', 'Preview keyboard sound settings'),
        _optionTile('Stickers', 'Customize keyboard stickers'),
      ],
    );
  }

  Widget _keyboardPreview() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colors[selectedColor],
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          const Text(
            'Keyboard Preview',
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          for (final row in ['QWERTYUIOP', 'ASDFGHJKL', 'ZXCVBNM'])
            Padding(
              padding: const EdgeInsets.only(bottom: 7),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: row.split('').map((letter) {
                  return Expanded(
                    child: Container(
                      margin: const EdgeInsets.all(2),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        letter,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
        ],
      ),
    );
  }

  Widget _quickPanelGallery() {
    return Column(
      children: [
        _quickPanelPreview(),
        _optionTile('Brightness style', 'Customize brightness slider'),
        _optionTile('Quick settings buttons', 'Change button appearance'),
        _optionTile('Panel background', 'Select panel background color'),
      ],
    );
  }

  Widget _quickPanelPreview() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: colors[selectedColor],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Row(
            children: List.generate(
              4,
              (index) => Expanded(
                child: Container(
                  margin: const EdgeInsets.all(4),
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.black.withAlpha(45),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(Icons.wifi, color: Colors.white),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          for (int i = 0; i < 2; i++)
            Container(
              height: 15,
              margin: const EdgeInsets.only(bottom: 9),
              decoration: BoxDecoration(
                color: Colors.white.withAlpha(170),
                borderRadius: BorderRadius.circular(20),
              ),
            ),
        ],
      ),
    );
  }

  Widget _iconGallery() {
    final icons = [
      Icons.phone,
      Icons.camera_alt,
      Icons.message,
      Icons.settings,
      Icons.music_note,
      Icons.photo,
      Icons.language,
      Icons.favorite,
    ];

    return GridView.count(
      crossAxisCount: 4,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: icons.map((icon) {
        return Container(
          margin: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            color: colors[selectedColor],
            borderRadius: BorderRadius.circular(15),
          ),
          child: Icon(icon, color: Colors.white, size: 27),
        );
      }).toList(),
    );
  }

  Widget _volumeGallery() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colors[selectedColor],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          const Text(
            'Volume Panel Preview',
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 18),
          for (int i = 0; i < 3; i++)
            const Padding(
              padding: EdgeInsets.only(bottom: 12),
              child: LinearProgressIndicator(
                value: 0.65,
                minHeight: 12,
                backgroundColor: Colors.black26,
                color: Colors.white,
              ),
            ),
        ],
      ),
    );
  }

  Widget _designCard(String title, Color color, IconData icon) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 55, color: Colors.white),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Icon(Icons.check_circle_outline, color: Colors.white),
        ],
      ),
    );
  }

  Widget _optionTile(String title, String subtitle) {
    return Card(
      color: panel,
      margin: const EdgeInsets.only(top: 10),
      child: ListTile(
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('$title preview')),
          );
        },
      ),
    );
  }

  void _createTheme() {
    setState(() {
      savedThemes.add('My Design ${savedThemes.length + 1}');
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Design created successfully')),
    );
  }
}

class SoundAssistantPage extends StatefulWidget {
  const SoundAssistantPage({super.key});

  @override
  State<SoundAssistantPage> createState() => _SoundAssistantPageState();
}

class _SoundAssistantPageState extends State<SoundAssistantPage> {
  bool mediaVolume = true;
  bool mediaMute = false;
  bool multiSound = false;
  bool musicKeys = false;
  bool favoriteApp = false;
  bool maintainVolume = false;
  bool concertHall = false;
  bool voiceChanger = false;
  double volumeStep = 7;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sound Assistant'),
        backgroundColor: bg,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _sectionTitle('Volume panel settings'),
          _group([
            _navigationTile(
              'Make your own volume panel',
              'Change app volume slider and floating button.',
            ),
            _navigationTile(
              'Make your own volume panel colors',
              'Change lighting effect, shape and color.',
            ),
          ]),
          _sectionTitle('Sound settings'),
          _group([
            _navigationTile(
              'Individual applications volume',
              'Control the volume of each app.',
            ),
            
