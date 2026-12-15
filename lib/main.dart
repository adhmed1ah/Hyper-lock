
import 'package:flutter/material.dart';

void main() {
  runApp(const HyperLockApp());
}

const Color accent = Color(0xFF9B6DFF);
const Color bg = Color(0xFF101116);
const Color surface = Color(0xFF1C1D25);
const Color muted = Color(0xFF9293A1);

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
  final String ar;
  final String description;
  final IconData icon;
  final Color color;

  const Module(
    this.name,
    this.ar,
    this.description,
    this.icon,
    this.color,
  );
}

const List<Module> modules = [
  Module('Theme Park', 'متجر الثيمات', 'Create your own themes',
      Icons.palette, Color(0xFFEC4899)),
  Module('Lock Screen', 'شاشة القفل', 'Customize lock screen',
      Icons.lock_outline, Color(0xFF8B5CF6)),
  Module('Status Bar', 'شريط الحالة', 'Customize status bar',
      Icons.signal_cellular_alt, Color(0xFF0EA5E9)),
  Module('Quick Panel', 'لوحة التحكم', 'Customize quick settings',
      Icons.dashboard_customize, Color(0xFF14B8A6)),
  Module('Home Up', 'الشاشة الرئيسية', 'Home screen customization',
      Icons.home, Color(0xFFF59E0B)),
  Module('Notifications', 'الإشعارات', 'Notification customization',
      Icons.notifications, Color(0xFFEF4444)),
  Module('Navigation', 'التنقل', 'Navigation settings',
      Icons.navigation, Color(0xFF06B6D4)),
  Module('Sound Assistant', 'مساعد الصوت', 'Sound customization',
      Icons.volume_up, Color(0xFF22C55E)),
  Module('Battery Guardian', 'حماية البطارية', 'Battery settings',
      Icons.battery_charging_full, Color(0xFF84CC16)),
  Module('Thermal Guardian', 'حماية الحرارة', 'Temperature settings',
      Icons.thermostat, Color(0xFFF97316)),
  Module('App Manager', 'إدارة التطبيقات', 'Application settings',
      Icons.apps, Color(0xFFA78BFA)),
  Module('Widgets', 'الأدوات', 'Widget customization',
      Icons.widgets, Color(0xFF38BDF8)),
  Module('Privacy', 'الخصوصية', 'Privacy settings',
      Icons.shield, Color(0xFF10B981)),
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
  int tab = 0;

  String tr(String en, String ar) => arabic ? ar : en;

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: bg,
        title: const Row(
          children: [
            Icon(Icons.lock, color: accent, size: 27),
            SizedBox(width: 10),
            Text('Hyper Lock',
                style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => setState(() => arabic = !arabic),
            icon: const Icon(Icons.language),
          ),
          IconButton(
            onPressed: () => showAboutDialog(
              context: context,
              applicationName: 'Hyper Lock',
              applicationVersion: '1.0.0',
            ),
            icon: const Icon(Icons.more_vert),
          ),
        ],
      ),
      body: tab == 0 ? homeContent() : tab == 1 ? allModules() : settings(),
      bottomNavigationBar: NavigationBar(
        backgroundColor: surface,
        indicatorColor: accent.withOpacity(0.2),
        selectedIndex: tab,
        onDestinationSelected: (i) => setState(() => tab = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home, color: accent),
            label: tr('Home', 'الرئيسية'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.grid_view),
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

  Widget homeContent() {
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
              const Icon(Icons.auto_awesome, size: 35),
              const SizedBox(height: 16),
              Text(
                tr('Welcome to Hyper Lock', 'مرحباً بك في Hyper Lock'),
                style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(tr(
                'Customize your Xiaomi device.',
                'خصص جهاز Xiaomi الخاص بك.',
              )),
              const SizedBox(height: 18),
              FilledButton(
                onPressed: () => openModule(modules[0]),
                child: Text(tr('Explore Theme Park', 'اكتشف متجر الثيمات')),
              ),
            ],
          ),
        ),
        const SizedBox(height: 25),
        Text(
          tr('Customization modules', 'وحدات التخصيص'),
          style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 15),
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
          itemBuilder: (context, i) => moduleCard(modules[i]),
        ),
      ],
    );
  }

  Widget allModules() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          tr('All modules', 'جميع الوحدات'),
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 15),
        ...modules.map((m) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: moduleCard(m, horizontal: true),
            )),
      ],
    );
  }

  Widget moduleCard(Module m, {bool horizontal = false}) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () => openModule(m),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: surface,
          borderRadius: BorderRadius.circular(18),
        ),
        child: horizontal
            ? Row(
                children: [
                  iconBox(m),
                  const SizedBox(width: 13),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          arabic ? m.ar : m.name,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        Text(m.description,
                            style: const TextStyle(
                                color: muted, fontSize: 12)),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  iconBox(m),
                  const Spacer(),
                  Text(
                    arabic ? m.ar : m.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    m.description,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: muted, fontSize: 11),
                  ),
                ],
              ),
      ),
    );
  }

  Widget iconBox(Module m) {
    return Container(
      width: 47,
      height: 47,
      decoration: BoxDecoration(
        color: m.color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(m.icon, color: m.color, size: 26),
    );
  }

  Widget settings() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          tr('Settings', 'الإعدادات'),
          style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 15),
        SwitchListTile(
          value: arabic,
          activeColor: accent,
          title: const Text('Arabic language'),
          subtitle: const Text('اللغة العربية'),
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

// MODULE SETTINGS

class ModuleScreen extends StatefulWidget {
  final Module module;
  final bool arabic;

  const ModuleScreen({
    super.key,
    required this.module,
    required this.arabic,
  });

  @override
  State<ModuleScreen> createState() => _ModuleScreenState();
}

class _ModuleScreenState extends State<ModuleScreen> {
  final Map<String, bool> values = {};

  String get title =>
      widget.arabic ? widget.module.ar : widget.module.name;

  List<String> get options {
    switch (widget.module.name) {
      case 'Lock Screen':
        return [
          'Clock Style',
          'Show Date',
          'Show Notifications',
          'Wallpaper Effect',
          'Unlock Animation',
          'Always On Display',
        ];
      case 'Status Bar':
        return [
          'Battery Percentage',
          'Network Information',
          'Clock Style',
          'Show Battery Icon',
          'Show Network Speed',
          'Status Bar Icons',
        ];
      case 'Quick Panel':
        return [
          'Panel Background',
          'Blur Effect',
          'Button Style',
          'Brightness Slider',
          'Quick Settings Layout',
          'Show Media Player',
        ];
      case 'Home Up':
        return [
          'Home Screen Grid',
          'Icon Size',
          'Icon Labels',
          'App Drawer',
          'Folder Style',
          'Home Screen Animation',
        ];
      case 'Notifications':
        return [
          'Notification Style',
          'Notification Background',
          'Show Notification Icons',
          'Lock Screen Notifications',
          'Notification Animation',
        ];
      case 'Navigation':
        return [
          'Navigation Style',
          'Gesture Navigation',
          'Navigation Bar Color',
          'Button Position',
        ];
      case 'Sound Assistant':
        return [
          'Volume Panel Style',
          'Volume Slider Color',
          'Separate App Volume',
          'Sound Effects',
          'Volume Steps',
        ];
      case 'Battery Guardian':
        return [
          'Battery Protection',
          'Power Saving',
          'Battery Information',
          'Background Restrictions',
        ];
      case 'Thermal Guardian':
        return [
          'Temperature Information',
          'Performance Mode',
          'Thermal Notifications',
          'Temperature Monitor',
        ];
      case 'App Manager':
        return [
          'Application Information',
          'App Notifications',
          'App Permissions',
          'Default Applications',
        ];
      case 'Widgets':
        return [
          'Widget Size',
          'Widget Style',
          'Widget Background',
          'Widget Spacing',
        ];
      case 'Privacy':
        return [
          'Privacy Dashboard',
          'Permission Information',
          'App Privacy',
          'Security Information',
        ];
      default:
        return [];
    }
  }

  String translate(String value) {
    const Map<String, String> ar = {
      'Clock Style': 'نمط الساعة',
      'Show Date': 'إظهار التاريخ',
      'Show Notifications': 'إظهار الإشعارات',
      'Wallpaper Effect': 'تأثير الخلفية',
      'Unlock Animation': 'رسوم فتح القفل',
      'Always On Display': 'الشاشة الدائمة',
      'Battery Percentage': 'نسبة البطارية',
      'Network Information': 'معلومات الشبكة',
      'Show Battery Icon': 'إظهار أيقونة البطارية',
      'Show Network Speed': 'إظهار سرعة الشبكة',
      'Status Bar Icons': 'أيقونات شريط الحالة',
      'Panel Background': 'خلفية اللوحة',
      'Blur Effect': 'تأثير الضبابية',
      'Button Style': 'نمط الأزرار',
      'Brightness Slider': 'شريط السطوع',
      'Quick Settings Layout': 'ترتيب الإعدادات',
      'Show Media Player': 'إظهار مشغل الوسائط',
      'Home Screen Grid': 'شبكة الشاشة الرئيسية',
      'Icon Size': 'حجم الأيقونات',
      'Icon Labels': 'أسماء الأيقونات',
      'App Drawer': 'درج التطبيقات',
      'Folder Style': 'نمط المجلدات',
      'Home Screen Animation': 'حركة الشاشة الرئيسية',
      'Notification Style': 'نمط الإشعارات',
      'Notification Background': 'خلفية الإشعارات',
      'Show Notification Icons': 'إظهار أيقونات الإشعارات',
      'Lock Screen Notifications': 'إشعارات شاشة القفل',
      'Notification Animation': 'حركة الإشعارات',
      'Navigation Style': 'نمط التنقل',
      'Gesture Navigation': 'التنقل بالإيماءات',
      'Navigation Bar Color': 'لون شريط التنقل',
      'Button Position': 'موضع الأزرار',
      'Volume Panel Style': 'نمط لوحة الصوت',
      'Volume Slider Color': 'لون شريط الصوت',
      'Separate App Volume': 'صوت مستقل للتطبيقات',
      'Sound Effects': 'المؤثرات الصوتية',
      'Volume Steps': 'مستويات الصوت',
      'Battery Protection': 'حماية البطارية',
      'Power Saving': 'توفير الطاقة',
      'Battery Information': 'معلومات البطارية',
      'Background Restrictions': 'قيود العمل بالخلفية',
      'Temperature Information': 'معلومات الحرارة',
      'Performance Mode': 'وضع الأداء',
      'Thermal Notifications': 'تنبيهات الحرارة',
      'Temperature Monitor': 'مراقبة الحرارة',
      'Application Information': 'معلومات التطبيقات',
      'App Notifications': 'إشعارات التطبيقات',
      'App Permissions': 'صلاحيات التطبيقات',
      'Default Applications': 'التطبيقات الافتراضية',
      'Widget Size': 'حجم الأدوات',
      'Widget Style': 'نمط الأدوات',
      'Widget Background': 'خلفية الأدوات',
      'Widget Spacing': 'المسافة بين الأدوات',
      'Privacy Dashboard': 'لوحة الخصوصية',
      'Permission Information': 'معلومات الصلاحيات',
      'App Privacy': 'خصوصية التطبيقات',
      'Security Information': 'معلومات الأمان',
    };
    return widget.arabic ? (ar[value] ?? value) : value;
  }

  @override
  Widget build(BuildContext context) {
    if (widget.module.name == 'About Hyper Lock') {
      return Scaffold(
        appBar: AppBar(title: Text(title)),
        body: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.lock, color: accent, size: 70),
              SizedBox(height: 15),
              Text('Hyper Lock',
                  style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold)),
              SizedBox(height: 8),
              Text('Version 1.0.0'),
              SizedBox(height: 8),
              Text('Xiaomi • Redmi • POCO'),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView(
        padding: const EdgeInsets.all(17),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: widget.module.color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Icon(widget.module.icon,
                    color: widget.module.color, size: 38),
                const SizedBox(width: 15),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                        fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Text(
            widget.arabic ? 'الإعدادات والخصائص' : 'Settings and Features',
            style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          ...options.map((option) => Card(
                color: surface,
                child: SwitchListTile(
                  activeColor: accent,
                  value: values[option] ?? false,
                  title: Text(translate(option)),
                  subtitle: Text(
                    widget.arabic ? 'تفعيل أو تعطيل الخيار' : 'Enable or disable this option',
                    style: const TextStyle(color: muted, fontSize: 12),
                  ),
                  onChanged: (v) {
                    setState(() => values[option] = v);
                  },
                ),
              )),
          if (options.isEmpty)
            const Text('Application information'),
          const SizedBox(height: 20),
          Text(
            widget.arabic
                ? 'ملاحظة: هذه إعدادات واجهة تجريبية.'
                : 'Note: These are demonstration interface settings.',
            style: const TextStyle(color: muted, fontSize: 12),
          ),
        ],
      ),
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

  final List<String> arDesigns = [
    'الحلم البنفسجي',
    'النمط الوردي',
 
