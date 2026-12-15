
import 'package:flutter/material.dart';

void main() {
  runApp(const HyperLockApp());
}

const Color accent = Color(0xFF8B5CF6);
const Color background = Color(0xFF101114);
const Color surface = Color(0xFF1C1D22);

class HyperLockApp extends StatelessWidget {
  const HyperLockApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hyper Lock',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: accent,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class Module {
  final String name;
  final String arabic;
  final String description;
  final IconData icon;
  final Color color;

  const Module(
    this.name,
    this.arabic,
    this.description,
    this.icon,
    this.color,
  );
}

const List<Module> modules = [
  Module('Theme Park', 'متجر الثيمات', 'Create your own themes',
      Icons.palette_rounded, Color(0xFFEC4899)),
  Module('Lock Screen', 'شاشة القفل', 'Customize your lock screen',
      Icons.lock_outline, Color(0xFF8B5CF6)),
  Module('Status Bar', 'شريط الحالة', 'Customize status information',
      Icons.signal_cellular_alt, Color(0xFF0EA5E9)),
  Module('Quick Panel', 'لوحة التحكم', 'Customize quick settings',
      Icons.dashboard_customize, Color(0xFF14B8A6)),
  Module('Home Up', 'الشاشة الرئيسية', 'Customize home screen',
      Icons.home_rounded, Color(0xFFF59E0B)),
  Module('Notifications', 'الإشعارات', 'Manage notification appearance',
      Icons.notifications_none, Color(0xFFEF4444)),
  Module('Navigation', 'التنقل', 'Navigation bar settings',
      Icons.navigation_rounded, Color(0xFF06B6D4)),
  Module('Sound Assistant', 'مساعد الصوت', 'Sound customization',
      Icons.volume_up_rounded, Color(0xFF22C55E)),
  Module('Battery Guardian', 'حماية البطارية', 'Battery settings',
      Icons.battery_charging_full, Color(0xFF84CC16)),
  Module('Thermal Guardian', 'حماية الحرارة', 'Device temperature',
      Icons.thermostat, Color(0xFFF97316)),
  Module('App Manager', 'إدارة التطبيقات', 'Manage your applications',
      Icons.apps_rounded, Color(0xFFA78BFA)),
  Module('Widgets', 'الأدوات', 'Customize widgets',
      Icons.widgets_outlined, Color(0xFF38BDF8)),
  Module('Privacy', 'الخصوصية', 'Privacy and security settings',
      Icons.shield_outlined, Color(0xFF10B981)),
  Module('About Hyper Lock', 'حول التطبيق', 'Application information',
      Icons.info_outline, Color(0xFF94A3B8)),
];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool arabic = false;
  int selectedTab = 0;

  String tr(String en, String ar) => arabic ? ar : en;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: background,
        title: const Row(
          children: [
            Icon(Icons.lock_rounded, color: accent, size: 27),
            SizedBox(width: 10),
            Text('Hyper Lock',
                style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => setState(() => arabic = !arabic),
            icon: const Icon(Icons.language),
            tooltip: 'Language',
          ),
          IconButton(
            onPressed: () => showAboutDialog(
              context: context,
              applicationName: 'Hyper Lock',
              applicationVersion: '1.0.0',
              applicationLegalese: 'Xiaomi customization project',
            ),
            icon: const Icon(Icons.more_vert),
          ),
        ],
      ),
      body: selectedTab == 0
          ? _homeContent()
          : selectedTab == 1
              ? _categories()
              : _settings(),
      bottomNavigationBar: NavigationBar(
        backgroundColor: surface,
        indicatorColor: accent.withOpacity(0.22),
        selectedIndex: selectedTab,
        onDestinationSelected: (i) {
          setState(() => selectedTab = i);
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home, color: accent),
            label: tr('Home', 'الرئيسية'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.grid_view_rounded),
            selectedIcon: const Icon(Icons.grid_view, color: accent),
            label: tr('Modules', 'الوحدات'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.settings_outlined),
            selectedIcon: const Icon(Icons.settings, color: accent),
            label: tr('Settings', 'الإعدادات'),
          ),
        ],
      ),
    );
  }

  Widget _homeContent() {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF49317F), Color(0xFF211D36)],
            ),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.auto_awesome, color: Colors.white, size: 32),
              const SizedBox(height: 18),
              Text(
                tr('Welcome to Hyper Lock', 'مرحباً بك في Hyper Lock'),
                style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                tr('Make your Xiaomi device unique.',
                    'اجعل جهاز Xiaomi الخاص بك مميزاً.'),
                style: const TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 20),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF49317F),
                ),
                onPressed: () {
                  openModule(modules[0]);
                },
                child: Text(tr('Explore Theme Park', 'اكتشف Theme Park')),
              ),
            ],
          ),
        ),
        const SizedBox(height: 25),
        _sectionTitle(tr('Customization modules', 'وحدات التخصيص')),
        const SizedBox(height: 14),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: modules.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.15,
          ),
          itemBuilder: (context, index) {
            final module = modules[index];
            return _moduleCard(module);
          },
        ),
      ],
    );
  }

  Widget _categories() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          tr('All modules', 'جميع الوحدات'),
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 15),
        ...modules.map((module) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _moduleCard(module, horizontal: true),
            )),
      ],
    );
  }

  Widget _moduleCard(Module module, {bool horizontal = false}) {
    return InkWell(
      borderRadius: BorderRadius.circular(19),
      onTap: () => openModule(module),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: surface,
          borderRadius: BorderRadius.circular(19),
          border: Border.all(color: Colors.white.withOpacity(0.05)),
        ),
        child: horizontal
            ? Row(
                children: [
                  _iconBox(module),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          arabic ? module.arabic : module.name,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        const SizedBox(height: 4),
                        Text(module.description,
                            style: const TextStyle(
                                color: Colors.white54, fontSize: 12)),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: Colors.white54),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _iconBox(module),
                  const Spacer(),
                  Text(
                    arabic ? module.arabic : module.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    module.description,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        color: Colors.white54, fontSize: 11),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _iconBox(Module module) {
    return Container(
      width: 45,
      height: 45,
      decoration: BoxDecoration(
        color: module.color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(module.icon, color: module.color, size: 25),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
    );
  }

  void openModule(Module module) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => module.name == 'Theme Park'
            ? ThemeParkScreen(arabic: arabic)
            : ModuleScreen(module: module, arabic: arabic),
      ),
    );
  }

  Widget _settings() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('Settings',
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        SwitchListTile(
          value: arabic,
          activeColor: accent,
          title: const Text('Arabic language'),
          subtitle: const Text('العربية'),
          onChanged: (v) => setState(() => arabic = v),
        ),
        const Divider(),
        const ListTile(
          leading: Icon(Icons.info_outline),
          title: Text('Hyper Lock'),
          subtitle: Text('Version 1.0.0'),
        ),
      ],
    );
  }
}

// THEME PARK

class ThemeParkScreen extends StatefulWidget {
  final bool arabic;

  const ThemeParkScreen({super.key, required this.arabic});

  @override
  State<ThemeParkScreen> createState() => _ThemeParkScreenState();
}

class _ThemeParkScreenState extends State<ThemeParkScreen> {
  final List<String> tabs = [
    'Theme',
    'Keyboard',
    'Quick Panel',
    'Icons',
    'Volume Panel',
  ];

  int selectedTab = 0;
  int selectedColor = 0;

  final List<Color> colors = [
    Color(0xFF8B5CF6),
    Color(0xFFEC4899),
    Color(0xFF0EA5E9),
    Color(0xFF10B981),
    Color(0xFFF97316),
    Color(0xFFEF4444),
    Color(0xFFE5E7EB),
    Color(0xFF111827),
  ];

  final List<String> designs = [
    'Purple Dream',
    'Pink Style',
    'Ocean Blue',
  ];

  bool get ar => widget.arabic;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Theme Park',
            style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: background,
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: List.generate(tabs.length, (i) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ChoiceChip(
                    label: Text(tabs[i]),
                    selected: selectedTab == i,
                    selectedColor: accent,
                    onSelected: (_) {
                      setState(() => selectedTab = i);
                    },
                  ),
                );
              }),
            ),
          ),
          Expanded(child: _tabContent()),
        ],
      ),
    );
  }

  Widget _tabContent() {
    if (selectedTab == 0) return _themes();
    if (selectedTab == 1) return _keyboard();
    if (selectedTab == 2) return _quickPanel();
    if (selectedTab == 3) return _icons();
    return _volumePanel();
  }

  Widget _themes() {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        Text(ar ? 'تصميم الثيمات' : 'My Themes',
            style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
        const SizedBox(height: 15),
        ...designs.map((name) => Card(
              color: surface,
              child: ListTile(
                leading: const Icon(Icons.palette, color: accent),
                title: Text(name),
                subtitle: const Text('Custom design'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                  onPressed: () {
                    setState(() => designs.remove(name));
                  },
                ),
              ),
            )),
        const SizedBox(height: 15),
        _createButton(),
        const SizedBox(height: 20),
        const Text('Choose accent color',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
        const SizedBox(height: 15),
        Wrap(
          spacing: 14,
          runSpacing: 14,
          children: List.generate(colors.length, (i) {
            return GestureDetector(
              onTap: () => setState(() => selectedColor = i),
              child: CircleAvatar(
                radius: 26,
                backgroundColor: colors[i],
                child: selectedColor == i
                    ? const Icon(Icons.check, color: Colors.white)
                    : null,
              ),
            );
          }),
        ),
        const SizedBox(height: 20),
        _previewBox('Theme Preview', colors[selectedColor]),
      ],
    );
  }

  Widget _keyboard() {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Text('Keyboard',
            style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('Customize your keyboard appearance.',
            style: TextStyle(color: Colors.white60)),
        const SizedBox(height: 20),
        _previewBox('Keyboard Preview', colors[selectedColor]),
        const SizedBox(height: 20),
        _option('Keyboard background', 'Change keyboard colors'),
        _option('Key style', 'Rounded / Square'),
        _option('Key borders', 'Customize key borders'),
        _option('Key text color', 'Change text appearance'),
        _option('Keyboard effects', 'Customize visual effects'),
        _createButton(),
      ],
    );
  }

  Widget _quickPanel() {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Text('Quick Panel',
            style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
        const SizedBox(height: 18),
        _previewBox('Quick Settings Preview', colors[selectedColor]),
        _option('Panel background', 'Customize background'),
        _option('Button shapes', 'Rounded / Square'),
        _option('Button colors', 'Customize active buttons'),
        _option('Brightness bar', 'Customize brightness slider'),
        _option('Blur effect', 'Panel blur appearance'),
        _createButton(),
      ],
    );
  }

  Widget _icons() {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Text('Icon Customization',
            style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
        const SizedBox(height: 18),
        _previewBox('Icon Preview', colors[selectedColor]),
        _option('Icon shape', 'Circle / Square / Rounded'),
        _option('Icon background', 'Change icon background'),
        _option('Icon size', 'Adjust icon size'),
        _option('Icon spacing', 'Adjust spacing'),
        _createButton(),
      ],
    );
  }

  Widget _volumePanel() {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Text('Volume Panel',
            style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
        const SizedBox(height: 18),
        _previewBox('Volume Preview', colors[selectedColor]),
        _option('Panel style', 'Choose volume panel design'),
        _option('Slider color', 'Change slider color'),
        _option('Slider shape', 'Rounded / Square'),
        _option('Panel position', 'Customize position'),
        _createButton(),
      ],
    );
  }

  Widget _previewBox(String title, Color color) {
    return Container(
      height: 150,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: color.withOpacity(0.18),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: color.withOpacity(0.6)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const Spacer(),
          Row(
            children: List.generate(
              4,
              (i) => Expanded(
                child: Container(
                  height: 38,
                  margin: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    [Icons.wifi, Icons.bluetooth, Icons.dark_mode, Icons.flash_on][i],
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _option(String title, String subtitle) {
    return Card(
      color: surface,
      margin: const EdgeInsets.only(bottom: 9),
      child: ListTile(
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('$title: Preview option')),
          );
        },
      ),
    );
  }

  Widget _createButton() {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: FilledButton.icon(
        style: FilledButton.styleFrom(
          backgroundColor: accent,
          foregroundColor: Colors.white,
        ),
        onPressed: _createDesign,
        icon: const Icon(Icons.add),
        label: const Text('Create new'),
      ),
    );
  }

  v
