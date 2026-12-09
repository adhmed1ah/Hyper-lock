
import 'package:flutter/material.dart';

void main() {
  runApp(const HyperLockApp());
}

class HyperLockApp extends StatelessWidget {
  const HyperLockApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hyper Lock',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepPurple,
        scaffoldBackgroundColor: const Color(0xFFF6F4FA),
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: HomePage(),
      ),
    );
  }
}

class AppModule {
  final String name;
  final String description;
  final IconData icon;
  final Color color;
  final List<String> options;

  const AppModule({
    required this.name,
    required this.description,
    required this.icon,
    required this.color,
    required this.options,
  });
}

const List<AppModule> customizationModules = [
  AppModule(
    name: 'شاشة القفل',
    description: 'تخصيص الساعة والخلفية',
    icon: Icons.lock_outline,
    color: Colors.deepPurple,
    options: [
      'تغيير شكل الساعة',
      'تغيير لون الساعة',
      'اختيار الخط',
      'خلفية شاشة القفل',
      'معاينة الإشعارات',
      'اختصارات الشاشة',
    ],
  ),
  AppModule(
    name: 'استوديو الثيمات',
    description: 'أنشئ مظهرك الخاص',
    icon: Icons.palette_outlined,
    color: Colors.pink,
    options: [
      'اختيار الألوان',
      'تغيير الخلفية',
      'تخصيص الأيقونات',
      'معاينة الثيم',
      'حفظ التصميم',
    ],
  ),
  AppModule(
    name: 'لوحة المفاتيح',
    description: 'تغيير شكل لوحة الكتابة',
    icon: Icons.keyboard_outlined,
    color: Colors.blue,
    options: [
      'اختيار التصميم',
      'تغيير ألوان الأزرار',
      'تغيير الخلفية',
      'حجم الأزرار',
      'معاينة لوحة المفاتيح',
      'إحصائيات الكتابة',
    ],
  ),
  AppModule(
    name: 'لوحة الصوت',
    description: 'تخصيص مظهر لوحة الصوت',
    icon: Icons.volume_up_outlined,
    color: Colors.orange,
    options: [
      'شكل لوحة الصوت',
      'لون اللوحة',
      'معاينة مستوى الصوت',
      'مظهر شريط الصوت',
    ],
  ),
  AppModule(
    name: 'مركز الإشعارات',
    description: 'تخصيص مظهر الإشعارات',
    icon: Icons.notifications_outlined,
    color: Colors.teal,
    options: [
      'تصميم الإشعارات',
      'ترتيب البطاقات',
      'معاينة الإشعارات',
      'إعدادات العرض',
    ],
  ),
  AppModule(
    name: 'الساعة',
    description: 'اختيار تصميم الساعة',
    icon: Icons.access_time,
    color: Colors.indigo,
    options: [
      'أنماط الساعة',
      'لون الساعة',
      'حجم الساعة',
      'عرض التاريخ',
    ],
  ),
  AppModule(
    name: 'الشاشة الرئيسية',
    description: 'تنظيم الشاشة الرئيسية',
    icon: Icons.home_outlined,
    color: Colors.green,
    options: [
      'حجم الأيقونات',
      'شبكة التطبيقات',
      'تنظيم الصفحات',
      'معاينة الشاشة',
    ],
  ),
  AppModule(
    name: 'الإيماءات',
    description: 'اختصارات وحركات الاستخدام',
    icon: Icons.gesture,
    color: Colors.cyan,
    options: [
      'إعدادات اللمس',
      'اختصارات الحركة',
      'شرح الإيماءات',
    ],
  ),
];

const List<AppModule> performanceModules = [
  AppModule(
    name: 'حارس البطارية',
    description: 'معلومات البطارية وتوفير الطاقة',
    icon: Icons.battery_charging_full,
    color: Colors.lightGreen,
    options: [
      'معلومات البطارية',
      'حالة الشحن',
      'نصائح توفير الطاقة',
      'استهلاك البطارية',
    ],
  ),
  AppModule(
    name: 'مدير الذاكرة',
    description: 'معلومات الذاكرة والتخزين',
    icon: Icons.memory,
    color: Colors.blueGrey,
    options: [
      'معلومات الذاكرة',
      'التطبيقات المستخدمة',
      'مساحة التخزين',
      'نصائح الأداء',
    ],
  ),
  AppModule(
    name: 'مراقبة الحرارة',
    description: 'متابعة حرارة الجهاز',
    icon: Icons.thermostat,
    color: Colors.red,
    options: [
      'معلومات الحرارة',
      'حالة الجهاز',
      'نصائح تقليل الحرارة',
    ],
  ),
  AppModule(
    name: 'مساعد التطبيقات',
    description: 'معلومات وإدارة التطبيقات',
    icon: Icons.apps,
    color: Colors.deepOrange,
    options: [
      'قائمة التطبيقات',
      'معلومات التطبيقات',
      'متابعة الاستخدام',
    ],
  ),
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
    final items = selectedTab == 0
        ? customizationModules
        : performanceModules;

    return Scaffold(
      appBar: AppBar(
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
                  builder: (_) => const AboutPage(),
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
              color: Colors.black.withOpacity(0.05),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                _tab('التخصيص', 0),
                _tab('الأداء والبطارية', 1),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                Text(
                  selectedTab == 0
                      ? 'أدوات التخصيص'
                      : 'أدوات الأداء',
                  style: const TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                ...items.map(
                  (module) => ModuleCard(
                    module: module,
                  ),
                ),
                const SizedBox(height: 20),
                const Center(
                  child: Text(
                    'Hyper Lock',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _tab(String title, int index) {
    final active = selectedTab == index;

    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          setState(() {
            selectedTab = index;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 13),
          decoration: BoxDecoration(
            color: active ? Colors.deepPurple : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              title,
              style: TextStyle(
                color: active ? Colors.white : Colors.black87,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ModuleCard extends StatelessWidget {
  final AppModule module;

  const ModuleCard({
    super.key,
    required this.module,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 11),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: module.color.withOpacity(0.13),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Icon(
            module.icon,
            color: module.color,
            size: 28,
          ),
        ),
        title: Text(
          module.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(module.description),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 17),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ModulePage(module: module),
            ),
          );
        },
      ),
    );
  }
}

class ModulePage extends StatefulWidget {
  final AppModule module;

  const ModulePage({
    super.key,
    required this.module,
  });

  @override
  State<ModulePage> createState() => _ModulePageState();
}

class _ModulePageState extends State<ModulePage> {
  final Map<String, bool> switches = {};
  Color chosenColor = Colors.deepPurple;
  double level = 0.5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.module.name),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: widget.module.color,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Row(
              children: [
                Icon(
                  widget.module.icon,
                  size: 42,
                  color: Colors.white,
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Text(
                    widget.module.name,
                    style: const TextStyle(
                      fontSize: 22,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          const Text(
            'الخصائص',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          ...widget.module.options.map((option) {
            return Card(
              color: Colors.white,
              child: SwitchListTile(
                title: Text(option),
                secondary: Icon(
                  Icons.tune,
                  color: chosenColor,
                ),
                value: switches[option] ?? false,
                onChanged: (value) {
                  setState(() {
                    switches[option] = value;
                  });
                },
              ),
            );
          }),
          const SizedBox(height: 20),
          const Text(
            'اختيار اللون',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            children: [
              Colors.deepPurple,
              Colors.blue,
              Colors.pink,
              Colors.green,
              Colors.orange,
              Colors.teal,
              Colors.red,
              Colors.black,
            ].map((color) {
              return GestureDetector(
                onTap: () {
                  setState(() {
                    chosenColor = color;
                  });
                },
                child: Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: chosenColor == color
                          ? Colors.black
                          : Colors.transparent,
                      width: 3,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 22),
          const Text(
            'مستوى التأثير',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          Slider(
            value: level,
            onChanged: (value) {
              setState(() {
                level = value;
              });
            },
          ),
          Text('${(level * 100).round()}%'),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('تم حفظ اختيارات المعاينة مؤقتاً'),
                ),
              );
            },
            icon: const Icon(Icons.save),
            label: const Text('حفظ الاختيارات'),
          ),
          const SizedBox(height: 15),
          const Text(
            'هذه نسخة تجريبية. الإعدادات لا تغيّر نظام HyperOS الفعلي بعد.',
            textAlign: TextAlign.center,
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
      appBar: AppBar(title: const Text('حول التطبيق')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.lock,
                size: 75,
                color: Colors.deepPurple,
              ),
              SizedBox(height: 15),
              Text(
                'Hyper Lock',
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              Text(
                'تطبيق تخصيص لأجهزة Xiaomi وRedmi وPOCO',
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 10),
              Text('الإصدار 1.0.0'),
            ],
          ),
        ),
      ),
    );
  }
}
