
import 'package:flutter/material.dart';

void main() {
  runApp(const HyperLockApp());
}

const Color backgroundColor = Color(0xFF08090D);
const Color panelColor = Color(0xFF191B24);
const Color accentColor = Color(0xFFFF4DAB);
const Color blueColor = Color(0xFF28C8F5);

class HyperLockApp extends StatelessWidget {
  const HyperLockApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hyper Lock',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: backgroundColor,
        colorScheme: const ColorScheme.dark(
          primary: accentColor,
          surface: panelColor,
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final modules = [
      {
        'name': 'Theme Park',
        'description': 'Create your own themes',
        'icon': Icons.palette,
        'color': const Color(0xFFFF4DAB),
        'page': 0,
      },
      {
        'name': 'Sound Assistant',
        'description': 'Customize sound settings',
        'icon': Icons.volume_up,
        'color': const Color(0xFF38BDF8),
        'page': 1,
      },
      {
        'name': 'Wonderland',
        'description': 'Create moving wallpapers',
        'icon': Icons.wallpaper,
        'color': const Color(0xFFAB83FF),
        'page': 2,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Hyper Lock',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: backgroundColor,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Customization Modules',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Customize your Xiaomi, Redmi and POCO device.',
            style: TextStyle(color: Colors.white60),
          ),
          const SizedBox(height: 20),
          for (final module in modules)
            ModuleCard(
              name: module['name'] as String,
              description: module['description'] as String,
              icon: module['icon'] as IconData,
              color: module['color'] as Color,
              onTap: () {
                final page = module['page'] as int;
                Widget destination;

                if (page == 0) {
                  destination = const ThemeParkPage();
                } else if (page == 1) {
                  destination = const SoundAssistantPage();
                } else {
                  destination = const WonderlandPage();
                }

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => destination,
                  ),
                );
              },
            ),
          const SizedBox(height: 20),
          const Center(
            child: Text(
              'Hyper Lock  •  Version 1.0',
              style: TextStyle(color: Colors.white38),
            ),
          ),
        ],
      ),
    );
  }
}

class ModuleCard extends StatelessWidget {
  final String name;
  final String description;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const ModuleCard({
    super.key,
    required this.name,
    required this.description,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: panelColor,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.all(14),
        leading: Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: color.withOpacity(0.18),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(icon, color: color, size: 28),
        ),
        title: Text(
          name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(
            description,
            style: const TextStyle(color: Colors.white60),
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 17,
        ),
        onTap: onTap,
      ),
    );
  }
}

// THEME PARK

class ThemeParkPage extends StatefulWidget {
  const ThemeParkPage({super.key});

  @override
  State<ThemeParkPage> createState() => _ThemeParkPageState();
}

class _ThemeParkPageState extends State<ThemeParkPage> {
  int selectedTab = 0;
  int selectedTheme = 0;

  final List<Color> themeColors = [
    const Color(0xFFE6E9F0),
    const Color(0xFF75566F),
    const Color(0xFFFFB5D0),
    const Color(0xFFFFA48D),
    const Color(0xFF8E315E),
  ];

  final List<String> tabs = [
    'Theme',
    'Keyboard',
    'Quick Panel',
    'Icon',
    'Volume Panel',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Theme Park',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: backgroundColor,
      ),
      body: Column(
        children: [
          SizedBox(
            height: 55,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              itemCount: tabs.length,
              itemBuilder: (context, index) {
                final active = selectedTab == index;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: ChoiceChip(
                    label: Text(tabs[index]),
                    selected: active,
                    selectedColor: accentColor,
                    onSelected: (_) {
                      setState(() {
                        selectedTab = index;
                      });
                    },
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: selectedTab == 0
                ? themeGallery()
                : customizationPage(),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: accentColor,
        foregroundColor: Colors.white,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const ThemeEditorPage(),
            ),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text('Create new'),
      ),
    );
  }

  Widget themeGallery() {
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(16, 15, 16, 100),
      itemCount: themeColors.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        childAspectRatio: 0.78,
      ),
      itemBuilder: (context, index) {
        final color = themeColors[index];
        final selected = selectedTheme == index;

        return GestureDetector(
          onTap: () {
            setState(() {
              selectedTheme = index;
            });
          },
          child: Container(
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(22),
              border: selected
                  ? Border.all(color: Colors.white, width: 3)
                  : null,
            ),
            child: Stack(
              children: [
                Positioned(
                  top: 20,
                  left: 15,
                  right: 15,
                  child: Column(
                    children: [
                      _fakeSwitchRow(color),
                      const SizedBox(height: 12),
                      _fakeDots(color),
                      const SizedBox(height: 12),
                      _fakeSlider(color),
                      const SizedBox(height: 12),
                      _fakeSlider(color),
                    ],
                  ),
                ),
                if (selected)
                  const Center(
                    child: Icon(
                      Icons.check_circle,
                      color: Colors.white,
                      size: 45,
                    ),
                  ),
                Positioned(
                  bottom: 12,
                  left: 0,
                  right: 0,
                  child: Text(
                    'Theme ${index + 1}',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: color.computeLuminance() > 0.4
                          ? Colors.black
                          : Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _fakeSwitchRow(Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(
        3,
        (index) => Container(
          width: 48,
          height: 17,
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.18),
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
    );
  }

  Widget _fakeDots(Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.15),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Wrap(
        alignment: WrapAlignment.spaceAround,
        spacing: 13,
        runSpacing: 12,
        children: List.generate(
          8,
          (index) => Container(
            width: 13,
            height: 13,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }

  Widget _fakeSlider(Color color) {
    return Container(
      height: 15,
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }

  Widget customizationPage() {
    final descriptions = [
      [
        'Choose a keyboard style',
        'Customize keyboard colors',
        'Keyboard background',
        'Keyboard button shape',
        'Keyboard sound preview',
      ],
      [
        'Quick panel layout',
        'Quick panel colors',
        'Brightness slider style',
        'Notification panel design',
        'Quick settings preview',
      ],
      [
        'Change application icons',
        'Icon shape',
        'Icon size preview',
        'Icon background',
        'Icon pack preview',
      ],
      [
        'Volume panel design',
        'Volume panel colors',
        'Slider shape',
        'Floating volume button',
        'Volume panel preview',
      ],
    ];

    final items = descriptions[selectedTab - 1];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Customize your design',
          style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 18),
        for (final item in items)
          SettingTile(
            title: item,
            subtitle: 'Preview and customize this feature',
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              showPreviewDialog(context, item);
            },
          ),
      ],
    );
  }
}

class ThemeEditorPage extends StatefulWidget {
  const ThemeEditorPage({super.key});

  @override
  State<ThemeEditorPage> createState() => _ThemeEditorPageState();
}

class _ThemeEditorPageState extends State<ThemeEditorPage> {
  Color selectedColor = accentColor;

  final List<Color> colors = [
    Colors.pink,
    Colors.blue,
    Colors.purple,
    Colors.green,
    Colors.orange,
    Colors.red,
    Colors.black,
    Colors.cyan,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Theme')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Container(
            height: 260,
            decoration: BoxDecoration(
              color: selectedColor.withOpacity(0.2),
              borderRadius: BorderRadius.circular(25),
              border: Border.all(color: selectedColor, width: 2),
            ),
            child: Center(
              child: Icon(
                Icons.palette,
                color: selectedColor,
                size: 90,
              ),
            ),
          ),
          const SizedBox(height: 25),
          const Text(
            'Choose your theme color',
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 15),
          Wrap(
            spacing: 14,
            runSpacing: 14,
            children: colors.map((color) {
              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedColor = color;
                  });
                },
                child: CircleAvatar(
                  radius: 25,
                  backgroundColor: color,
                  child: selectedColor == color
                      ? const Icon(Icons.check, color: Colors.white)
                      : null,
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 30),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: accentColor,
              minimumSize: const Size(double.infinity, 52),
            ),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Theme preview created successfully'),
                ),
              );
            },
            icon: const Icon(Icons.save),
            label: const Text('Save Theme Preview'),
          ),
        ],
      ),
    );
  }
}

// SOUND ASSISTANT

class SoundAssistantPage extends StatefulWidget {
  const SoundAssistantPage({super.key});

  @override
  State<SoundAssistantPage> createState() => _SoundAssistantPageState();
}

class _SoundAssistantPageState extends State<SoundAssistantPage> {
  bool mediaControl = true;
  bool mediaMute = false;
  bool multiSound = false;
  bool musicKeys = false;
  bool favoriteApp = false;
  bool navigationVolume = false;
  bool concertHall = false;
  bool voiceChanger = false;
  bool headphoneAlerts = false;
  double volumeStep = 7;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sound Assistant'),
        backgroundColor: backgroundColor,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SectionTitle('Volume panel settings'),
          SettingTile(
            title: 'Make your own volume panel',
            subtitle: 'Change the app volume slider and floating button.',
            onTap: () => showPreviewDialog(context, 'Volume Panel'),
          ),
          SettingTile(
            title: 'Make your own volume panel colors',
            subtitle: 'Change the shape and color of the volume panel.',
            onTap: () => showPreviewDialog(context, 'Volume Panel Colors'),
          ),
          const SectionTitle('Sound settings'),
          SettingTile(
            title: 'Individual applications volume',
            subtitle: 'Control the volume of each app.',
            onTap: () => showPreviewDialog(context, 'App Volume'),
          ),
          SwitchTile(
            title: 'Control media volume',
            subtitle: 'Control the media volume separately.',
            value: mediaControl,
            onChanged: (value) {
              setState(() => mediaControl = value);
            },
          ),
          SwitchTile(
            title: 'Media manner mode',
            subtitle: 'Mute media sound in silent or vibrate mode.',
            value: mediaMute,
            onChanged: (value) {
              setState(() => mediaMute = value);
            },
          ),
          Container(
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.only(bottom: 9),
            decoration: BoxDecoration(
              color: panelColor,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Change step volume',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Select a step from 1 to 10.',
                  style: TextStyle(color: Colors.white60),
                ),
                Slider(
                  value: volumeStep,
                  min: 1,
                  max: 10,
                  divisions: 9,
                  activeColor: blueColor,
                  label: volumeStep.round().toString(),
                  onChanged: (value) {
                    setState(() => volumeStep = value);
                  },
                ),
                Text('Volume step: ${volumeStep.round()}'),
              ],
            ),
          ),
          SwitchTile(
            title: 'Multi sound',
            subtitle: 'Allow selected apps to play sound together.',
            value: multiSound,
            onChanged: (value) {
              setState(() => multiSound = value);
            },
          ),
          const SectionTitle('Media key settings'),
          SwitchTile(
            title: 'Control music with Volume keys',
            subtitle: 'Use volume keys to control music tracks.',
            value: musicKeys,
            onChanged: (value) {
              setState(() => musicKeys = value);
            },
          ),
          SwitchTile(
            title: 'Favorite media app',
            subtitle: 'Choose your favorite media application.',
            value: favoriteApp,
            onChanged: (value) {
              setState(() => favoriteApp = value);
            },
          ),
          const SectionTitle('Connected device settings'),
          SettingTile(
            title: 'Bluetooth metronome',
            subtitle: 'Sync Bluetooth sound for videos.',
            onTap: () => showPreviewDialog(context, 'Bluetooth Metronome'),
          ),
          SwitchTile(
            title: 'Alerts through headphones',
            subtitle: 'Play alerts through connected headphones.',
            value: headphoneAlerts,
            onChanged: (value) {
              setState(() => headphoneAlerts = value);
            },
          ),
          SwitchTile(
            title: 'Maintain media volume while using navigation',
            subtitle: 'Keep media volume while navigation is active.',
            value: navigationVolume,
            onChanged: (value) {
              setState(() => navigationVolume = value);
            },
          ),
          const SectionTitle('Effect settings'),
          SettingTile(
            title: 'Vibration pattern',
            subtitle: 'Create a custom vibration pattern preview.',
            onTap: () => sh
