
import 'package:flutter/material.dart';

void main() {
  runApp(const HyperLockApp());
}

const Color primaryColor = Color(0xFF6750A4);
const Color pageColor = Color(0xFFF6F4FA);

class HyperLockApp extends StatelessWidget {
  const HyperLockApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hyper Lock',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: primaryColor),
        scaffoldBackgroundColor: pageColor,
        fontFamily: 'Roboto',
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: MainPage(),
      ),
    );
  }
}

class HyperModule {
  final String name;
  final String description;
  final IconData icon;
  final Color color;
  final String category;
  final List<String> features;

  const HyperModule({
    required this.name,
    required this.description,
    required this.icon,
    required this.color,
    required this.category,
    required this.features,
  });
}

final List<HyperModule> modules = [
  HyperModule(
    name: 'شاشة القفل',
    description: 'تخصيص شكل شاشة القفل',
    icon: Icons.lock_outline,
    color: Colors.deepPurple,
    category: 'custom',
    features: [
      'تصميم الساعة',
      'تغيير الخط',
      'خلفية شاشة القفل',
      'إظهار الإشعارات في المعاينة',
      'اختصارات شاشة القفل',
      'تأثيرات الخلفية',
    ],
  ),
  HyperModule(
    name: 'استوديو الثيمات',
    description: 'أنشئ مظهرك الخاص',
    icon: Icons.palette_outlined,
    color: Colors.pink,
    category: 'custom',
    features: [
      'اختيار الألوان',
      'تغيير الخلفية',
      'تخصيص الأيقونات',
      'ألوان لوحة النظام',
      'حفظ تصميمك',
      'معاينة الثيم',
    ],
  ),
  HyperModule(
    name: 'لوحة المفاتيح',
    description: 'تصميم وتجربة كتابة مميزة',
    icon: Icons.keyboard_alt_outlined,
    color: Colors.blue,
    category: 'custom',
    features: [
      'اختيار شكل لوحة المفاتيح',
      'تغيير ألوان الأزرار',
      'تغيير خلفية لوحة المفاتيح',
      'حجم الأزرار',
      'معاينة لوحة المفاتيح',
      'إحصائيات الكتابة التجريبية',
    ],
  ),
  HyperModule(
    name: 'لوحة الصوت',
    description: 'معاينة وتخصيص مظهر الصوت',
    icon: Icons.volume_up_outlined,
    color: Colors.orange,
    category: 'custom',
    features: [
      'شكل لوحة الصوت',
      'لون لوحة الصوت',
      'معاينة مستوى الصوت',
      'مظهر شريط الصوت',
      'إعدادات الصوت التجريبية',
    ],
  ),
  HyperModule(
    name: 'مركز الإشعارات',
    description: 'تنظيم مظهر الإشعارات',
    icon: Icons.notifications_active_outlined,
    color: Colors.teal,
    category: 'custom',
    features: [
      'تصميم الإشعارات',
      'معاينة الإشعارات',
      'ترتيب البطاقات',
      'مظهر لوحة الإشعارات',
      'إعدادات العرض',
    ],
  ),
  HyperModule(
    name: 'الساعة',
    description: 'أنماط مختلفة للساعة',
    icon: Icons.access_time,
    color: Colors.indigo,
    category: 'custom',
    features: [
      'أنماط الساعة',
      'تغيير لون الساعة',
      'تغيير حجم الساعة',
      'عرض التاريخ',
      'معاينة الساعة',
    ],
  ),
  HyperModule(
    name: 'الشاشة الرئيسية',
    description: 'تنظيم شكل الشاشة الرئيسية',
    icon: Icons.home_outlined,
    color: Colors.green,
    category: 'custom',
    features: [
      'تخصيص شبكة التطبيقات',
      'حجم الأيقونات',
      'تنظيم الصفحات',
      'معاينة الشاشة الرئيسية',
      'إعدادات المظهر',
    ],
  ),
  HyperModule(
    name: 'الإيماءات',
    description: 'اختصارات وحركات الاستخدام',
    icon: Icons.gesture,
    color: Colors.cyan,
    category: 'custom',
    features: [
      'معاينة الإيماءات',
      'اختصارات الحركة',
      'إعدادات اللمس',
      'شرح طرق الاستخدام',
    ],
  ),
  HyperModule(
    name: 'حارس البطارية',
    description: 'معلومات ومراقبة البطارية',
    icon: Icons.battery_charging_full,
    color: Colors.lightGreen,
    category: 'performance',
    features: [
      'معلومات البطارية',
      'حالة الشحن',
      'نصائح توفير الطاقة',
      'متابعة استهلاك البطارية',
    ],
  ),
  HyperModule(
    name: 'مدير الذاكرة',
    description: 'معلومات الذاكرة والتطبيقات',
    icon: Icons.memory,
    color: Colors.blueGrey,
    category: 'performance',
    features: [
      'معلومات الذاكرة',
      'التطبيقات المستخدمة',
      'نصائح لتحسين الأداء',
      'متابعة مساحة التخزين',
    ],
  ),
  HyperModule(
    name: 'مراقبة الحرارة',
    description: 'متابعة حرارة الجهاز',
    icon: Icons.thermostat,
    color: Colors.redAccent,
    category: 'performance',
    features: [
      'معلومات الحرارة',
      'نصائح الاستخدام',
      'متابعة حالة الجهاز',
      'إرشادات تقليل الحرارة',
    ],
  ),
  HyperModule(
    name: 'مساعد التطبيقات',
    description: 'إدارة التطبيقات ومعلوماتها',
    icon: Icons.apps_outlined,
    color: Colors.deepOrange,
    category: 'performance',
    features: [
      'قائمة التطبيقات',
      'معلومات التطبيقات',
      'إدارة الاستخدام',
      'نصائح الأداء',
    ],
  ),
];

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int selectedTab = 0;

  List<HyperModule> get visibleModules {
    if (selectedTab == 0) {
      return modules.where((m) => m.category == 'custom').toList();
    }
    return modules.where((m) => m.category == 'performance').toList();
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: pageColor,
        title: const Text(
          'Hyper Lock',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const Directionality(
                    textDirection: TextDirection.rtl,
                    child: AboutPage(),
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                _tabButton('التخصيص', 0, Icons.dashboard_customize),
                _tabButton('الأداء والبطارية', 1, Icons.battery_full),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: Text(
                    selectedTab == 0
                        ? 'أدوات التخصيص'
                        : 'أدوات الأداء',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                ...visibleModules.map(
                  (module) => ModuleCard(
                    module: module,
                    onTap: () => openModule(module),
                  ),
                ),
                const SizedBox(height: 12),
                const Center(
                  child: Text(
                    'Hyper Lock • Xiaomi / Redmi / POCO',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _tabButton(String title, int index, IconData icon) {
    final selected = selectedTab == index;
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => setState(() => selectedTab = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 13),
          decoration: BoxDecoration(
            color: selected ? primaryColor : Colors.transparent,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 18,
                color: selected ? Colors.white : Colors.black54,
              ),
              const SizedBox(width: 7),
              Flexible(
                child: Text(
                  title,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: selected ? Colors.white : Colors.black87,
                    fontWeight: FontWeight.w600,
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
  final VoidCallback onTap;

  const ModuleCard({
    super.key,
    required this.module,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: module.color.withValues(alpha: 0.13),
                  borderRadius: BorderRadius.circular(17),
                ),
                child: Icon(
                  module.icon,
                  color: module.color,
                  size: 29,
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
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      module.description,
                      style: const TextStyle(
                        color: Colors.black54,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.arrow_forward_ios, size: 17, color: module.color),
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
  Color selectedColor = primaryColor;
  double intensity = 0.5;
  int selectedStyle = 0;

  @override
  void initState() {
    super.initState();
    for (final feature in widget.module.features) {
      settings[feature] = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.module.name),
        backgroundColor: pageColor,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _moduleHeader(),
          const SizedBox(height: 18),
          _previewSection(),
          const SizedBox(height: 22),
          const Text(
            'الإعدادات والخصائص',
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          ...widget.module.features.map(_featureTile),
          const SizedBox(height: 20),
          _colorSection(),
          const SizedBox(height: 20),
          _intensitySection(),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('تم حفظ اختيارات المعاينة داخل هذه الجلسة'),
                ),
              );
            },
            icon: const Icon(Icons.save_outlined),
            label: const Text('حفظ الاختيارات'),
            style: FilledButton.styleFrom(
              minimumSize: const Size(double.infinity, 52),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'بعض الخصائص هنا تجريبية ولا تغيّر إعدادات النظام الفعلية.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _moduleHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            widget.module.color,
            widget.module.color.withValues(alpha: 0.65),
          ],
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Icon(widget.module.icon, color: Colors.white, size: 42),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.module.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  widget.module.description,
                  style: const TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _previewSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'معاينة التصميم',
          style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        if (widget.module.name == 'لوحة المفاتيح')
          _keyboardPreview()
        else if (widget.module.name == 'استوديو الثيمات')
          _themePreview()
        else if (widget.module.name == 'لوحة الصوت')
          _soundPreview()
        else if (widget.module.name == 'الساعة')
          _clockPreview()
        else if (widget.module.name == 'شاشة القفل')
          _lockPreview()
        else
          _genericPreview(),
      ],
    );
  }

  Widget _keyboardPreview() {
    const rows = [
      ['ض', 'ص', 'ث', 'ق', 'ف', 'غ', 'ع'],
      ['ه', 'خ', 'ح', 'ج', 'د', 'ش', 'س'],
      ['ي', 'ب', 'ل', 'ا', 'ت', 'ن', 'م'],
    ];

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: selectedColor.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          const Text('معاينة لوحة المفاتيح'),
          const SizedBox(height: 12),
          ...rows.map(
            (letters) => Row(
              children: letters.map(
                (letter) => Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(3),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: selectedColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      letter,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ).toList(),
            ),
          ),
          const SizedBox(height: 5),
          Container(
            height: 38,
            decoration: BoxDecoration(
              color: selectedColor.withValues(alpha: 0.25),
              borderRadius: BorderRadius.circular(9),
            ),
            child: const Center(child: Text('مسافة')),
          ),
        ],
      ),
    );
  }

  Widget _themePreview() {
    return Container(
      height: 170,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: selectedColor.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          const Text('معاينة الثيم'),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _previewIcon(Icons.phone_android),
              _previewIcon(Icons.camera_alt),
              _previewIcon(Icons.music_note),
              _previewIcon(Icons.settings),
            ],
          ),
          const Spacer(),
          const Text('تصميمك الخاص'),
        ],
      ),
    );
  }

  Widget _previewIcon(IconData icon) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: selectedColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Icon(icon, color: Colors.white),
    );
  }

  Widget _soundPreview() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: selectedColor.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          const Text('مستوى الصوت'),
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.volume_down, color: selectedColor),
              Expanded(
                child: Slider(
                  value: intensity,
                  activeColor: selectedColor,
                  onChanged: (value) {
                    setState(() => intensity = value);
                  },
                ),
              ),
              Icon(Icons.volume_up, color: selectedColor),
            ],
          ),
        ],
      ),
    );
  }

  Widget _clockPreview() {
    return Container(
      height: 170,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: selectedColor.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '10:25',
            style: TextStyle(
              color: selectedColor,
              fontSize: 48,
              fontWeight: FontWeight.w300,
            ),
          ),
          const Text('الثلاثاء • 9 ديسمبر'),
        ],
      ),
    );
  }

  Widget _lockPreview() {
    return Container(
      height: 210,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: selectedColor.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.cloud, size: 35),
          const SizedBox(height: 10),
          
