
import 'package:flutter/material.dart';

void main() {
  runApp(const HyperLockApp());
}

const Color backgroundColor = Color(0xFFF5F6F8);
const Color primaryColor = Color(0xFF536DFE);

class HyperLockApp extends StatelessWidget {
  const HyperLockApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hyper Lock',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryColor,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: backgroundColor,
        appBarTheme: const AppBarTheme(
          backgroundColor: backgroundColor,
          elevation: 0,
          centerTitle: false,
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HyperModule {
  final String name;
  final String description;
  final IconData icon;
  final Color color;
  final List<String> features;

  const HyperModule({
    required this.name,
    required this.description,
    required this.icon,
    required this.color,
    required this.features,
  });
}

const List<HyperModule> modules = [
  HyperModule(
    name: 'Theme Park',
    description: 'أنشئ مظهرك وألوانك الخاصة',
    icon: Icons.palette_rounded,
    color: Color(0xFFFF7043),
    features: [
      'اختيار ألوان المظهر',
      'تخصيص خلفية الهاتف',
      'معاينة الأيقونات',
      'تصميم لوحة الإعدادات',
      'حفظ تصميمك',
    ],
  ),
  HyperModule(
    name: 'Keys Cafe',
    description: 'تخصيص لوحة المفاتيح',
    icon: Icons.keyboard_rounded,
    color: Color(0xFF26A69A),
    features: [
      'اختيار شكل لوحة المفاتيح',
      'تغيير ألوان الأزرار',
      'تخصيص شكل المفاتيح',
      'معاينة لوحة المفاتيح',
      'إعدادات الاهتزاز والصوت',
    ],
  ),
  HyperModule(
    name: 'Lock Screen',
    description: 'تخصيص شاشة القفل',
    icon: Icons.lock_clock_rounded,
    color: Color(0xFF7E57C2),
    features: [
      'اختيار تصميم الساعة',
      'تغيير خط الساعة',
      'إظهار التاريخ',
      'تخصيص الإشعارات',
      'اختصارات شاشة القفل',
    ],
  ),
  HyperModule(
    name: 'Quick Panel',
    description: 'تخصيص مركز التحكم',
    icon: Icons.dashboard_customize_rounded,
    color: Color(0xFF42A5F5),
    features: [
      'تغيير ألوان مركز التحكم',
      'ترتيب أزرار الاختصارات',
      'تخصيص شريط السطوع',
      'معاينة مركز التحكم',
      'تغيير شكل الأزرار',
    ],
  ),
  HyperModule(
    name: 'Icon Studio',
    description: 'تخصيص أيقونات التطبيقات',
    icon: Icons.apps_rounded,
    color: Color(0xFFEC407A),
    features: [
      'اختيار شكل الأيقونات',
      'تغيير حجم الأيقونات',
      'تغيير خلفية الأيقونات',
      'معاينة مجموعة الأيقونات',
    ],
  ),
  HyperModule(
    name: 'Volume Panel',
    description: 'تخصيص لوحة الصوت',
    icon: Icons.volume_up_rounded,
    color: Color(0xFF5C6BC0),
    features: [
      'اختيار شكل شريط الصوت',
      'تغيير ألوان لوحة الصوت',
      'تخصيص أزرار الصوت',
      'معاينة لوحة الصوت',
    ],
  ),
  HyperModule(
    name: 'Home Up',
    description: 'تخصيص الشاشة الرئيسية',
    icon: Icons.home_rounded,
    color: Color(0xFF66BB6A),
    features: [
      'تغيير حجم شبكة التطبيقات',
      'تخصيص المجلدات',
      'تغيير شكل قائمة التطبيقات',
      'معاينة الشاشة الرئيسية',
    ],
  ),
  HyperModule(
    name: 'Notification Studio',
    description: 'تخصيص الإشعارات',
    icon: Icons.notifications_active_rounded,
    color: Color(0xFFFFA726),
    features: [
      'تخصيص شكل الإشعارات',
      'اختيار ألوان الإشعارات',
      'معاينة الإشعارات',
      'إعدادات التنبيهات',
    ],
  ),
  HyperModule(
    name: 'Navigation',
    description: 'تخصيص أزرار التنقل',
    icon: Icons.smartphone_rounded,
    color: Color(0xFF78909C),
    features: [
      'اختيار نمط التنقل',
      'تخصيص شريط الإيماءات',
      'معاينة أزرار التنقل',
    ],
  ),
  HyperModule(
    name: 'Sound Assistant',
    description: 'إعدادات الصوت المتقدمة',
    icon: Icons.graphic_eq_rounded,
    color: Color(0xFFAB47BC),
    features: [
      'التحكم في صوت التطبيقات',
      'تخصيص مستوى الصوت',
      'إعدادات الوسائط',
      'إعدادات سماعات Bluetooth',
      'معاينة لوحة الصوت',
    ],
  ),
  HyperModule(
    name: 'Battery Guardian',
    description: 'مراقبة البطارية',
    icon: Icons.battery_charging_full_rounded,
    color: Color(0xFF26A69A),
    features: [
      'عرض معلومات البطارية',
      'متابعة استهلاك الطاقة',
      'إعدادات توفير الطاقة',
      'تنبيهات البطارية',
    ],
  ),
  HyperModule(
    name: 'App Manager',
    description: 'إدارة التطبيقات',
    icon: Icons.apps,
    color: Color(0xFF8D6E63),
    features: [
      'عرض التطبيقات',
      'معلومات التطبيقات',
      'إدارة الإشعارات',
      'إعدادات التطبيقات',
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
    final visibleModules = selectedTab == 0
        ? modules
            .where((m) => ![
                  'Battery Guardian',
                  'App Manager',
                ].contains(m.name))
            .toList()
        : modules
            .where((m) => [
                  'Battery Guardian',
                  'App Manager',
                ].contains(m.name))
            .toList();

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(18, 12, 18, 5),
              child: Text(
                'Customize your device',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 18),
              child: Text(
                'Personalization tools for Xiaomi, Redmi and POCO',
                style: TextStyle(color: Colors.black54),
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  _TabButton(
                    title: 'Customization',
                    selected: selectedTab == 0,
                    onTap: () => setState(() => selectedTab = 0),
                  ),
                  const SizedBox(width: 10),
                  _TabButton(
                    title: 'Performance',
                    selected: selectedTab == 1,
                    onTap: () => setState(() => selectedTab = 1),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                itemCount: visibleModules.length,
                itemBuilder: (context, index) {
                  final module = visibleModules[index];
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
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  final String title;
  final bool selected;
  final VoidCallback onTap;

  const _TabButton({
    required this.title,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: FilledButton(
        onPressed: onTap,
        style: FilledButton.styleFrom(
          backgroundColor: selected ? Colors.black : Colors.white,
          foregroundColor: selected ? Colors.white : Colors.black87,
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Text(title),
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
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 10),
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
            color: module.color.withOpacity(0.13),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(
            module.icon,
            color: module.color,
            size: 28,
          ),
        ),
        title: Text(
          module.name,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: Text(
          module.description,
          style: const TextStyle(fontSize: 12),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 17),
        onTap: onTap,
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
  final Map<String, bool> switches = {};
  double intensity = 0.6;
  Color selectedColor = primaryColor;

  @override
  Widget build(BuildContext context) {
    final module = widget.module;

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: Text(module.name),
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 34,
                    backgroundColor: module.color.withOpacity(0.13),
                    child: Icon(
                      module.icon,
                      color: module.color,
                      size: 35,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    module.name,
                    style: const TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    module.description,
                    style: const TextStyle(color: Colors.black54),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'Preview',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            _PreviewCard(
              module: module,
              color: selectedColor,
            ),
            const SizedBox(height: 20),
            const Text(
              'Customization options',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            ...module.features.map(
              (feature) => Card(
                color: Colors.white,
                elevation: 0,
                margin: const EdgeInsets.only(bottom: 7),
                child: SwitchListTile(
                  value: switches[feature] ?? false,
                  onChanged: (value) {
                    setState(() => switches[feature] = value);
                  },
                  title: Text(
                    feature,
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                  secondary: Icon(
                    Icons.tune_rounded,
                    color: module.color,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'Choose a color',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 13,
              children: [
                Colors.deepPurple,
                Colors.blue,
                Colors.teal,
                Colors.green,
                Colors.orange,
                Colors.pink,
                Colors.red,
                Colors.black,
              ].map((color) {
                return GestureDetector(
                  onTap: () => setState(() => selectedColor = color),
                  child: CircleAvatar(
                    radius: 19,
                    backgroundColor: color,
                    child: selectedColor == color
                        ? const Icon(Icons.check, color: Colors.white)
                        : null,
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 22),
            const Text(
              'Effect intensity',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            Slider(
              value: intensity,
              onChanged: (value) => setState(() => intensity = value),
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Preview settings saved in this session'),
                  ),
                );
              },
              icon: const Icon(Icons.save_rounded),
              label: const Text('Save preview'),
            ),
          ],
        ),
      ),
    );
  }
}

class _PreviewCard extends StatelessWidget {
  final HyperModule module;
  final Color color;

  const _PreviewCard({
    required this.module,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 155,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(module.icon, size: 38, color: color),
          const SizedBox(height: 12),
          Text(
            module.name,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'Customization preview',
            style: TextStyle(color: Colors.black54),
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
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.lock_rounded, size: 65, color: primaryColor),
              SizedBox(height: 18),
              Text(
                'Hyper Lock',
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                'Customization tools for Xiaomi, Redmi and POCO devices.',
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 15),
              Text('Version 1.0.0'),
            ],
          ),
        ),
      ),
    );
  }
}

