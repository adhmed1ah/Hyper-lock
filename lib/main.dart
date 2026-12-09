
import 'package:flutter/material.dart';

void main() {
  runApp(const HyperLockApp());
}

const Color purple = Color(0xFF6750A4);
const Color background = Color(0xFFF5F5F9);

class HyperLockApp extends StatelessWidget {
  const HyperLockApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hyper Lock',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: background,
        colorSchemeSeed: purple,
        appBarTheme: const AppBarTheme(
          backgroundColor: background,
          elevation: 0,
        ),
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: HomePage(),
      ),
    );
  }
}

class Module {
  final String id;
  final String name;
  final String description;
  final IconData icon;
  final Color color;
  final bool guardian;
  final String version;

  const Module({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.color,
    this.guardian = false,
    this.version = '1.0',
  });
}

const List<Module> allModules = [
  Module(
    id: 'lock',
    name: 'Lock Screen',
    description: 'تخصيص شاشة القفل والساعة',
    icon: Icons.lock_outline,
    color: Color(0xFF7C4DFF),
    version: '1.0.1',
  ),
  Module(
    id: 'theme',
    name: 'Theme Park',
    description: 'إنشاء وتخصيص الثيمات',
    icon: Icons.palette_outlined,
    color: Color(0xFFE45D91),
  ),
  Module(
    id: 'keys',
    name: 'Keys Cafe',
    description: 'تصميم لوحة المفاتيح',
    icon: Icons.keyboard_alt_outlined,
    color: Color(0xFF3985D6),
  ),
  Module(
    id: 'volume',
    name: 'Volume Panel',
    description: 'تخصيص لوحة التحكم بالصوت',
    icon: Icons.volume_up_outlined,
    color: Color(0xFFFF9C43),
  ),
  Module(
    id: 'clock',
    name: 'ClockFace',
    description: 'تصميم الساعة الرقمية',
    icon: Icons.access_time,
    color: Color(0xFF27A69A),
  ),
  Module(
    id: 'home',
    name: 'Home Up',
    description: 'تخصيص الشاشة الرئيسية',
    icon: Icons.home_outlined,
    color: Color(0xFF8B75C9),
  ),
  Module(
    id: 'quick',
    name: 'Quick Panel',
    description: 'تخصيص لوحة الاختصارات',
    icon: Icons.dashboard_customize_outlined,
    color: Color(0xFF3F9CBB),
  ),
  Module(
    id: 'notification',
    name: 'NotiStar',
    description: 'تنظيم الإشعارات',
    icon: Icons.notifications_active_outlined,
    color: Color(0xFFDB8B45),
  ),
  Module(
    id: 'sound',
    name: 'Sound Assistant',
    description: 'إعدادات وتجربة الصوت',
    icon: Icons.graphic_eq,
    color: Color(0xFF6B9C61),
  ),
  Module(
    id: 'gesture',
    name: 'One Hand Operation',
    description: 'اختصارات وحركات التحكم',
    icon: Icons.gesture,
    color: Color(0xFF5A8BC5),
  ),
  Module(
    id: 'battery',
    name: 'Battery Guardian',
    description: 'مراقبة البطارية',
    icon: Icons.battery_charging_full,
    color: Color(0xFF56A66C),
    guardian: true,
  ),
  Module(
    id: 'memory',
    name: 'Memory Guardian',
    description: 'مراقبة الذاكرة والتطبيقات',
    icon: Icons.memory,
    color: Color(0xFF6489B5),
    guardian: true,
  ),
  Module(
    id: 'thermal',
    name: 'Thermal Guardian',
    description: 'متابعة حرارة الجهاز',
    icon: Icons.thermostat,
    color: Color(0xFFE16C59),
    guardian: true,
  ),
  Module(
    id: 'appbooster',
    name: 'App Booster',
    description: 'معلومات أداء التطبيقات',
    icon: Icons.speed,
    color: Color(0xFF9A78BC),
    guardian: true,
  ),
];

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int tab = 0;
  String search = '';

  @override
  Widget build(BuildContext context) {
    final items = allModules.where((module) {
      final correctTab = module.guardian == (tab == 1);
      final correctSearch =
          module.name.toLowerCase().contains(search.toLowerCase()) ||
          module.description.contains(search);
      return correctTab && correctSearch;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 18,
        title: const Row(
          children: [
            Icon(Icons.grid_view_rounded, color: purple, size: 27),
            SizedBox(width: 10),
            Text(
              'Hyper Lock',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 22,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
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
            icon: const Icon(Icons.info_outline),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 14),
            child: Container(
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  _tabButton('Hyper Lock', 0),
                  _tabButton('Hyper Guardians', 1),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              onChanged: (value) => setState(() => search = value),
              decoration: InputDecoration(
                hintText: 'ابحث عن أداة...',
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
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 20, 18, 12),
            child: Row(
              children: [
                Text(
                  tab == 0 ? 'وحدات التخصيص' : 'وحدات الأداء',
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                Text(
                  '${items.length} أدوات',
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
          Expanded(
            child: items.isEmpty
                ? const Center(child: Text('لا توجد أدوات'))
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      return ModuleCard(module: items[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _tabButton(String title, int index) {
    final active = tab == index;

    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => tab = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 13),
          decoration: BoxDecoration(
            color: active ? purple : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              title,
              style: TextStyle(
                color: active ? Colors.white : Colors.black87,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ModuleCard extends StatelessWidget {
  final Module module;

  const ModuleCard({super.key, required this.module});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => Directionality(
                textDirection: TextDirection.rtl,
                child: ModulePage(module: module),
              ),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(13),
          child: Row(
            children: [
              Container(
                width: 57,
                height: 57,
                decoration: BoxDecoration(
                  color: module.color.withOpacity(0.13),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  module.icon,
                  color: module.color,
                  size: 30,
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
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      module.description,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black54,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Text(
                      'الإصدار ${module.version}',
                      style: const TextStyle(
                        fontSize: 10,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 5),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: module.color.withOpacity(0.10),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'فتح',
                  style: TextStyle(
                    color: module.color,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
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

class ModulePage extends StatefulWidget {
  final Module module;

  const ModulePage({super.key, required this.module});

  @override
  State<ModulePage> createState() => _ModulePageState();
}

class _ModulePageState extends State<ModulePage> {
  Color chosenColor = purple;
  double sizeValue = 0.5;
  int design = 0;
  final Map<String, bool> enabled = {};

  List<String> get features {
    switch (widget.module.id) {
      case 'keys':
        return [
          'تفعيل التصميم المخصص',
          'تأثير ضغط الأزرار',
          'إظهار الملصقات',
          'تفعيل الحركات',
          'تأثير الاهتزاز',
          'إظهار اقتراحات الكلمات',
        ];
      case 'theme':
        return [
          'تغيير أيقونات التطبيقات',
          'تغيير ألوان النظام',
          'تغيير خلفية الثيم',
          'تخصيص لوحة الإعدادات',
          'حفظ الثيم',
        ];
      case 'lock':
        return [
          'تفعيل تصميم الساعة',
          'إظهار التاريخ',
          'إظهار الإشعارات',
          'تفعيل الاختصارات',
          'تغيير الخط',
        ];
      case 'volume':
      case 'sound':
        return [
          'تفعيل مظهر لوحة الصوت',
          'إظهار مستوى الصوت',
          'تأثير تغيير الصوت',
          'معاينة الصوت',
        ];
      case 'clock':
        return [
          'إظهار الساعة',
          'إظهار التاريخ',
          'إظهار الثواني',
          'تغيير الخط',
        ];
      case 'home':
        return [
          'تغيير حجم الأيقونات',
          'تغيير شبكة التطبيقات',
          'تنظيم الشاشة الرئيسية',
          'تأثيرات الانتقال',
        ];
      case 'quick':
        return [
          'تخصيص الاختصارات',
          'تغيير شكل البطاقات',
          'تغيير الألوان',
          'معاينة لوحة الاختصارات',
        ];
      case 'notification':
        return [
          'تنظيم الإشعارات',
          'معاينة الإشعارات',
          'ترتيب البطاقات',
          'تغيير شكل العرض',
        ];
      case 'gesture':
        return [
          'إيماءة الرجوع',
          'اختصار الشاشة الرئيسية',
          'حركات التحكم',
          'معاينة الإيماءات',
        ];
      default:
        return [
          'عرض معلومات الجهاز',
          'متابعة حالة الجهاز',
          'إظهار الإحصائيات',
          'نصائح الاستخدام',
        ];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.module.name),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                chosenColor = purple;
                sizeValue = 0.5;
                design = 0;
                enabled.clear();
              });
            },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _header(),
          const SizedBox(height: 20),
          _sectionTitle('معاينة'),
          const SizedBox(height: 10),
          _preview(),
          const SizedBox(height: 23),
          _sectionTitle('التصاميم'),
          const SizedBox(height: 10),
          _designSelector(),
          const SizedBox(height: 23),
          _sectionTitle('الخصائص'),
          const SizedBox(height: 10),
          ...features.map(_switchTile),
          const SizedBox(height: 23),
          _sectionTitle('الألوان'),
          const SizedBox(height: 12),
          _colors(),
          const SizedBox(height: 23),
          _sectionTitle('الحجم والتأثير'),
          Slider(
            value: sizeValue,
            activeColor: chosenColor,
            onChanged: (value) {
              setState(() => sizeValue = value);
            },
          ),
          const SizedBox(height: 18),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: chosenColor,
              minimumSize: const Size(double.infinity, 52),
            ),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('تم حفظ إعدادات المعاينة مؤقتاً'),
                ),
              );
            },
            icon: const Icon(Icons.save_outlined),
            label: const Text('حفظ التصميم'),
          ),
          const SizedBox(height: 15),
          const Text(
            'هذه معاينة داخل التطبيق. تطبيق التغييرات على HyperOS يحتاج إلى ربط وصلاحيات مدعومة.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey, fontSize: 11),
          ),
        ],
      ),
    );
  }

  Widget _header() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: widget.module.color,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          Icon(widget.module.icon, color: Colors.white, size: 42),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.module.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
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

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 19,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _preview() {
    if (widget.module.id == 'keys') {
      return _keyboardPreview();
    }
    if (widget.module.id == 'theme') {
      return _themePreview();
    }
    if (widget.module.id == 'lock' ||
        widget.module.id == 'clock') {
      return _lockPreview();
    }
    if (widget.module.id == 'volume' ||
        widget.module.id == 'sound') {
      return _volumePreview();
    }
    return _generalPreview();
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
        color: chosenColor.withOpacity(0.10),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          const Text('معاينة لوحة المفاتيح'),
          const SizedBox(height: 10),
          ...rows.map(
            (row) => Row(
              children: row.map(
                (letter) => Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(3),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: chosenColor,
                      borderRadius: BorderRadius.circular(7),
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
            height: 35,
            decoration: BoxDecoration(
              color: chosenColor.withOpacity(0.25),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Center(child: Text('مسافة')),
          ),
        ],
      ),
    );
  }

  Widget _themePreview() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: chosenColor.withOpacity(0.12),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          const Text('معاينة الثيم'),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _appIcon(Icons.phone_android),
              _appIcon(Icons.camera_alt),
              _appIcon(Icons.music_note),
              _appIcon(Icons.settings),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            'تصميم Hyper Lock',
            style: TextStyle(
              color: chosenColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _appIcon(IconData icon) {
    return Container(
      w
