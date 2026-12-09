
import 'package:flutter/material.dart';

void main() {
  runApp(const HyperLockApp());
}

const Color bg = Color(0xFF10121A);
const Color cardColor = Color(0xFF1D2230);
const Color accent = Color(0xFF9A83FF);

enum ModuleGroup { installed, performance }

class HyperModule {
  final String id;
  final String name;
  final String description;
  final IconData icon;
  final Color color;
  final ModuleGroup group;
  final List<String> features;
  bool isInstalled;

  HyperModule({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.color,
    required this.group,
    required this.features,
    this.isInstalled = true,
  });
}

final List<HyperModule> modules = [
  HyperModule(
    id: 'lock',
    name: 'Lock Screen',
    description: 'تخصيص شاشة القفل',
    icon: Icons.lock_clock_rounded,
    color: Color(0xFF8275E8),
    group: ModuleGroup.installed,
    features: ['أنماط الساعة', 'خلفية القفل', 'التاريخ والوقت', 'اختصارات الشاشة', 'معاينة شاشة القفل'],
  ),
  HyperModule(
    id: 'clock',
    name: 'Clock Styles',
    description: 'أنماط الساعات',
    icon: Icons.access_time_rounded,
    color: Color(0xFF4B9FE8),
    group: ModuleGroup.installed,
    features: ['الساعات الرقمية', 'الساعات التناظرية', 'ألوان الساعة', 'حجم الساعة', 'تصميم خاص'],
  ),
  HyperModule(
    id: 'home',
    name: 'Home Screen',
    description: 'تخصيص الشاشة الرئيسية',
    icon: Icons.home_rounded,
    color: Color(0xFF50B8A0),
    group: ModuleGroup.installed,
    features: ['حجم الأيقونات', 'شبكة التطبيقات', 'ترتيب التطبيقات', 'تأثيرات الانتقال'],
  ),
  HyperModule(
    id: 'theme',
    name: 'Theme Park',
    description: 'إنشاء وتخصيص الثيمات',
    icon: Icons.palette_rounded,
    color: Color(0xFFE58B55),
    group: ModuleGroup.installed,
    features: ['إنشاء ثيم', 'ألوان النظام', 'تخصيص الأيقونات', 'الخلفيات', 'الثيمات المحفوظة'],
  ),
  HyperModule(
    id: 'quick',
    name: 'Quick Settings',
    description: 'تخصيص مركز التحكم',
    icon: Icons.tune_rounded,
    color: Color(0xFF36B9C5),
    group: ModuleGroup.installed,
    features: ['ترتيب الاختصارات', 'شكل الأزرار', 'ألوان اللوحة', 'معاينة مركز التحكم'],
  ),
  HyperModule(
    id: 'nav',
    name: 'Navigation Bar',
    description: 'تخصيص شريط التنقل',
    icon: Icons.smartphone_rounded,
    color: Color(0xFF5C9BEA),
    group: ModuleGroup.installed,
    features: ['شكل شريط التنقل', 'الإيماءات', 'الألوان', 'حساسية السحب'],
  ),
  HyperModule(
    id: 'wonder',
    name: 'Live Wallpapers',
    description: 'الخلفيات الحية',
    icon: Icons.auto_awesome_rounded,
    color: Color(0xFFB17AE5),
    group: ModuleGroup.installed,
    features: ['معرض الخلفيات', 'الخلفيات المتحركة', 'تأثيرات الحركة', 'معاينة الخلفية'],
  ),
  HyperModule(
    id: 'keys',
    name: 'Keys Cafe',
    description: 'تصميم لوحة المفاتيح',
    icon: Icons.keyboard_rounded,
    color: Color(0xFFE878AA),
    group: ModuleGroup.installed,
    features: ['إنشاء لوحة مفاتيح', 'القوالب', 'ألوان المفاتيح', 'حجم الأزرار', 'إحصائيات الكتابة', 'اختبار سرعة الكتابة'],
  ),
  HyperModule(
    id: 'hand',
    name: 'One Hand Mode',
    description: 'التحكم بيد واحدة',
    icon: Icons.back_hand_rounded,
    color: Color(0xFFDB9560),
    group: ModuleGroup.installed,
    features: ['حجم النافذة', 'موضع النافذة', 'طريقة التشغيل', 'معاينة الوضع'],
  ),
  HyperModule(
    id: 'sound',
    name: 'Sound Assistant',
    description: 'إعدادات الصوت',
    icon: Icons.equalizer_rounded,
    color: Color(0xFF63B78B),
    group: ModuleGroup.installed,
    features: ['مستويات الصوت', 'مستوى صوت التطبيقات', 'أصوات التنبيه', 'معاينة لوحة الصوت'],
  ),
  HyperModule(
    id: 'notifications',
    name: 'Notification Manager',
    description: 'إدارة الإشعارات',
    icon: Icons.notifications_active_rounded,
    color: Color(0xFFE7A04F),
    group: ModuleGroup.installed,
    features: ['إعدادات الإشعارات', 'شكل التنبيه', 'إدارة التطبيقات', 'معاينة الإشعارات'],
  ),
  HyperModule(
    id: 'battery',
    name: 'Battery Guardian',
    description: 'مراقبة البطارية',
    icon: Icons.battery_charging_full_rounded,
    color: Color(0xFF63BD86),
    group: ModuleGroup.performance,
    features: ['مستوى البطارية', 'معلومات الشحن', 'استهلاك الطاقة', 'نصائح التوفير'],
  ),
  HyperModule(
    id: 'thermal',
    name: 'Thermal Monitor',
    description: 'مراقبة حرارة الجهاز',
    icon: Icons.thermostat_rounded,
    color: Color(0xFFE37D62),
    group: ModuleGroup.performance,
    features: ['درجة حرارة البطارية', 'معلومات الحرارة', 'مراقبة الجهاز'],
    isInstalled: false,
  ),
  HyperModule(
    id: 'memory',
    name: 'Memory Manager',
    description: 'معلومات الذاكرة RAM',
    icon: Icons.memory_rounded,
    color: Color(0xFF669CE8),
    group: ModuleGroup.performance,
    features: ['معلومات RAM', 'الذاكرة المستخدمة', 'الذاكرة المتاحة'],
  ),
  HyperModule(
    id: 'booster',
    name: 'App Booster',
    description: 'إدارة أداء التطبيقات',
    icon: Icons.rocket_launch_rounded,
    color: Color(0xFFAE82E9),
    group: ModuleGroup.performance,
    features: ['معلومات التطبيقات', 'إدارة التطبيقات', 'إعدادات الأداء'],
    isInstalled: false,
  ),
  HyperModule(
    id: 'storage',
    name: 'Storage Manager',
    description: 'معلومات مساحة التخزين',
    icon: Icons.storage_rounded,
    color: Color(0xFF49B9B4),
    group: ModuleGroup.performance,
    features: ['المساحة المستخدمة', 'المساحة المتاحة', 'معلومات التخزين'],
  ),
];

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
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: MainPage(),
      ),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int selectedTab = 0;

  List<HyperModule> get visibleModules {
    if (selectedTab == 0) {
      return modules.where((m) =>
          m.group == ModuleGroup.installed && m.isInstalled).toList();
    }
    return modules.where((m) =>
        m.group == ModuleGroup.performance).toList();
  }

  void openModule(HyperModule module) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Directionality(
          textDirection: TextDirection.rtl,
          child: ModulePage(module: module),
        ),
      ),
    );
  }

  void installModule(HyperModule module) {
    setState(() => module.isInstalled = true);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('تمت إضافة ${module.name} إلى الوحدات المثبتة')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Hyper Lock',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 23),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(
                builder: (_) => const Directionality(
                  textDirection: TextDirection.rtl,
                  child: AboutPage(),
                ),
              ));
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(17),
            ),
            child: Row(
              children: [
                _tabButton('الوحدات المثبتة', Icons.grid_view_rounded, 0),
                _tabButton('الأداء والبطارية', Icons.battery_charging_full, 1),
              ],
            ),
          ),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: ListView(
                key: ValueKey(selectedTab),
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                children: [
                  Text(
                    selectedTab == 0 ? 'وحدات التخصيص' : 'أدوات النظام والأداء',
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    selectedTab == 0
                        ? 'اختر الأداة التي تريد تخصيصها'
                        : 'معلومات وأدوات مراقبة الجهاز',
                    style: const TextStyle(color: Colors.white54),
                  ),
                  const SizedBox(height: 15),
                  ...visibleModules.map((module) => ModuleCard(
                    module: module,
                    onOpen: () => openModule(module),
                    onInstall: () => installModule(module),
                  )),
                  const SizedBox(height: 15),
                  const Center(
                    child: Text(
                      'Hyper Lock • Xiaomi / Redmi / POCO',
                      style: TextStyle(color: Colors.white38, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tabButton(String title, IconData icon, int index) {
    final active = selectedTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedTab = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 5),
          decoration: BoxDecoration(
            color: active ? const Color(0xFF55488E) : Colors.transparent,
            borderRadius: BorderRadius.circular(13),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 18, color: active ? Colors.white : Colors.white60),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  title,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: active ? FontWeight.bold : FontWeight.normal,
                    color: active ? Colors.white : Colors.white60,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ModuleCard extends StatelessWidget {
  final HyperModule module;
  final VoidCallback onOpen;
  final VoidCallback onInstall;

  const ModuleCard({
    super.key,
    required this.module,
    required this.onOpen,
    required this.onInstall,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: cardColor,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 11),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: Colors.white10),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onOpen,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 13),
          child: Row(
            children: [
              Container(
                width: 53,
                height: 53,
                decoration: BoxDecoration(
                  color: module.color.withOpacity(.17),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(module.icon, color: module.color, size: 29),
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
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      module.description,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.white60,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 5),
              IconButton(
                onPressed: module.isInstalled ? onOpen : onInstall,
                icon: Icon(
                  module.isInstalled
                      ? Icons.chevron_left_rounded
                      : Icons.download_rounded,
                  color: module.isInstalled ? Colors.white60 : module.color,
                ),
                tooltip: module.isInstalled ? 'فتح الأداة' : 'إضافة الأداة',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ModulePage extends StatefulWidget {
  final HyperModule module;
  const ModulePage({super.key, required this.module});

  @override
  State<ModulePage> createState() => _ModulePageState();
}

class _ModulePageState extends State<ModulePage> {
  final Map<String, bool> settings = {};
  double level = 50;
  int selectedColor = 0;

  final List<Color> palette = const [
    Color(0xFF9A83FF),
    Color(0xFF4B9FE8),
    Color(0xFFE878AA),
    Color(0xFF50B8A0),
    Color(0xFFE58B55),
    Color(0xFF55C4D2),
    Color(0xFFFFFFFF),
  ];

  @override
  Widget build(BuildContext context) {
    final module = widget.module;

    return Scaffold(
      appBar: AppBar(
        title: Text(module.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: () => setState(() {
              settings.clear();
              level = 50;
              selectedColor = 0;
            }),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  module.color.withOpacity(.25),
                  cardColor,
                ],
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              children: [
                Container(
                  width: 76,
                  height: 76,
                  decoration: BoxDecoration(
                    color: module.color.withOpacity(.2),
                    borderRadius: BorderRadius.circular(23),
                  ),
                  child: Icon(module.icon, size: 42, color: module.color),
                ),
                const SizedBox(height: 13),
                Text(
                  module.name,
                  style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 5),
                Text(
                  module.description,
                  style: const TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          if (module.id == 'keys') _keyboardPreview(),
          if (module.id == 'theme') _themePreview(),
          if (module.id == 'sound') _soundPreview(),
          if (module.id == 'clock') _clockPreview(),
          const Text(
            'الإعدادات والخصائص',
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          ...module.features.map((feature) => Card(
            color: cardColor,
            elevation: 0,
            margin: const EdgeInsets.only(bottom: 9),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: SwitchListTile(
              secondary: Icon(
                Icons.tune_rounded,
                color: module.color,
              ),
              title: Text(feature, style: const TextStyle(fontSize: 14)),
              value: settings[feature] ?? false,
              activeColor: module.color,
              onChanged: (value) {
                setState(() => settings[feature] = value);
              },
            ),
          )),
          const SizedBox(height: 15),
          Card(
            color: cardColor,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'اختيار اللون',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 15),
                  Wrap(
                    spacing: 13,
                    children: List.generate(palette.length, (i) =>
                      GestureDetector(
                        onTap: () => setState(() => selectedColor = i),
                        child: CircleAvatar(
                          radius: 18,
                          backgroundColor: palette[i],
                          child: selectedColor == i
                              ? const Icon(Icons.check, color: Colors.black)
                              : null,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'مستوى التأثير',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Slider(
                    value: level,
                    min: 0,
                    max: 100,
                    divisions: 20,
                    activeColor: module.color,
                    onChanged: (v) => setState(() => level = v),
                  ),
                  Text('${level.round()}%'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          FilledButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('تم حفظ إعدادات المعاينة لهذه الجلسة.'),
                ),
              );
            },
            icon: const Icon(Icons.save_rounded),
            label: const Text('حفظ إعدادات المعاينة'),
          ),
          const SizedBox(height: 25),
        ],
      ),
    );
  }

  Widget _keyboardPreview() {
    return Card(
      color: const Color(0xFF292D3A),
      margin: const EdgeInsets.only(bottom: 20),
      child: Padding(
        padding: const EdgeInsets.all(13),
        child: Column(
          children: [
            const Text('معاينة لوحة المفاتيح'),
            const SizedBox(height: 12),
            for (final line in ['Q W E R T Y U I O P', 'A S D F G H J K L', 'Z X C V B N M'])
              Row(
                children: line.split(' ').map((letter) => Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(2),
                    padding: const EdgeInsets.symmetric(vertical: 11),
                    decoration: BoxDecoration(
                      color: palette[selectedColor].withOpacity(.3),
                      borderRadius: 
