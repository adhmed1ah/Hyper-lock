
import 'package:flutter/material.dart';

void main() {
  runApp(const HyperLockApp());
}

class HyperLockApp extends StatelessWidget {
  const HyperLockApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hyper Lock',
      theme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7957FF),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF10131B),
      ),
      home: const HomePage(),
    );
  }
}

class AppModule {
  final String name;
  final String description;
  final IconData icon;
  final Color color;
  final List<String> features;

  const AppModule({
    required this.name,
    required this.description,
    required this.icon,
    required this.color,
    required this.features,
  });
}

const List<AppModule> appModules = [
  AppModule(
    name: 'Lock Screen',
    description: 'تخصيص شاشة القفل',
    icon: Icons.lock_outline,
    color: Color(0xFF9575CD),
    features: ['أنماط الساعة', 'ألوان شاشة القفل', 'معاينة الخلفية'],
  ),
  AppModule(
    name: 'Theme Park',
    description: 'إنشاء السمات والألوان',
    icon: Icons.palette_outlined,
    color: Color(0xFFFF8A65),
    features: ['لوحة الألوان', 'ألوان الواجهة', 'معاينة السمة'],
  ),
  AppModule(
    name: 'Keys Cafe',
    description: 'تخصيص لوحة المفاتيح',
    icon: Icons.keyboard,
    color: Color(0xFF26A69A),
    features: ['ألوان المفاتيح', 'أشكال الأزرار', 'معاينة لوحة المفاتيح'],
  ),
  AppModule(
    name: 'Quick Settings',
    description: 'الإعدادات السريعة',
    icon: Icons.tune,
    color: Color(0xFF42A5F5),
    features: ['ترتيب الاختصارات', 'معاينة اللوحة', 'نمط العرض'],
  ),
  AppModule(
    name: 'Home Up',
    description: 'تخصيص الشاشة الرئيسية',
    icon: Icons.home_outlined,
    color: Color(0xFFAB47BC),
    features: ['تخطيط الشاشة', 'تنظيم الأيقونات', 'إعدادات الشبكة'],
  ),
  AppModule(
    name: 'Notifications',
    description: 'تخصيص الإشعارات',
    icon: Icons.notifications_none,
    color: Color(0xFFFFCA28),
    features: ['شكل الإشعار', 'نمط الإشعارات', 'معاينة الإشعار'],
  ),
  AppModule(
    name: 'Edge Lighting',
    description: 'إضاءة حواف الشاشة',
    icon: Icons.border_outer,
    color: Color(0xFFEC407A),
    features: ['اختيار اللون', 'أنماط الحركة', 'معاينة الإضاءة'],
  ),
  AppModule(
    name: 'Navigation Bar',
    description: 'شريط التنقل',
    icon: Icons.smartphone,
    color: Color(0xFF66BB6A),
    features: ['أزرار التنقل', 'نمط العرض'],
  ),
  AppModule(
    name: 'Sound Assistant',
    description: 'مساعد الصوت',
    icon: Icons.volume_up,
    color: Color(0xFF29B6F6),
    features: ['مستويات الصوت', 'معاينة الصوت'],
  ),
  AppModule(
    name: 'One Hand Mode',
    description: 'وضع الاستخدام بيد واحدة',
    icon: Icons.pan_tool,
    color: Color(0xFFFF7043),
    features: ['معاينة حجم الشاشة', 'خيارات الوضع'],
  ),
  AppModule(
    name: 'Battery Tools',
    description: 'أدوات البطارية',
    icon: Icons.battery_charging_full,
    color: Color(0xFF9CCC65),
    features: ['معلومات البطارية', 'نصائح توفير الطاقة'],
  ),
  AppModule(
    name: 'App Manager',
    description: 'إدارة التطبيقات',
    icon: Icons.apps,
    color: Color(0xFF78909C),
    features: ['معلومات التطبيقات', 'قائمة التطبيقات'],
  ),
];

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool arabic = true;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: arabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Hyper Lock',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          actions: [
            TextButton(
              onPressed: () => setState(() => arabic = !arabic),
              child: Text(arabic ? 'EN' : 'عربي'),
            ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF4527A0), Color(0xFF1565C0)],
                ),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Text(
                arabic
                    ? 'خصّص هاتفك بطريقتك\nلأجهزة Xiaomi وRedmi وPOCO'
                    : 'Customize your phone\nFor Xiaomi, Redmi and POCO',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 22),
            Text(
              arabic ? 'الوحدات' : 'Modules',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            for (final module in appModules)
              Card(
                color: const Color(0xFF1A1F2B),
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(12),
                  leading: CircleAvatar(
                    radius: 25,
                    backgroundColor: module.color.withOpacity(0.2),
                    child: Icon(module.icon, color: module.color),
                  ),
                  title: Text(
                    module.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    arabic ? module.description : module.name,
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ModulePage(
                          module: module,
                          arabic: arabic,
                        ),
                      ),
                    );
                  },
                ),
              ),
            const SizedBox(height: 15),
            Text(
              arabic
                  ? 'بعض خصائص النظام تحتاج إلى دعم وصلاحيات خاصة من Android وHyperOS.'
                  : 'Some system features require supported Android and HyperOS APIs.',
              style: const TextStyle(color: Colors.white54, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

class ModulePage extends StatefulWidget {
  final AppModule module;
  final bool arabic;

  const ModulePage({
    super.key,
    required this.module,
    required this.arabic,
  });

  @override
  State<ModulePage> createState() => _ModulePageState();
}

class _ModulePageState extends State<ModulePage> {
  Color selectedColor = const Color(0xFF7957FF);
  double intensity = 0.7;

  @override
  Widget build(BuildContext context) {
    final arabic = widget.arabic;

    return Directionality(
      textDirection: arabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(title: Text(widget.module.name)),
        body: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: selectedColor.withOpacity(intensity),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                children: [
                  Icon(widget.module.icon, size: 55),
                  const SizedBox(height: 12),
                  Text(
                    widget.module.name,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(arabic ? 'معاينة داخل التطبيق' : 'App preview'),
                ],
              ),
            ),
            const SizedBox(height: 25),
            Text(
              arabic ? 'خصائص الوحدة' : 'Module features',
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            for (final feature in widget.module.features)
              Card(
                color: const Color(0xFF1A1F2B),
                child: ListTile(
                  leading: Icon(
                    Icons.tune,
                    color: widget.module.color,
                  ),
                  title: Text(feature),
                ),
              ),
            const SizedBox(height: 22),
            Text(arabic ? 'لون المعاينة' : 'Preview color'),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              children: [
                for (final color in [
                  const Color(0xFF7957FF),
                  const Color(0xFF26A69A),
                  const Color(0xFFFF7043),
                  const Color(0xFF42A5F5),
                  const Color(0xFFEC407A),
                ])
                  GestureDetector(
                    onTap: () => setState(() => selectedColor = color),
                    child: CircleAvatar(
                      backgroundColor: color,
                      child: selectedColor == color
                          ? const Icon(Icons.check)
                          : null,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 20),
            Text(arabic ? 'شدة اللون' : 'Color intensity'),
            Slider(
              value: intensity,
              min: 0.2,
              max: 1,
              onChanged: (value) {
                setState(() => intensity = value);
              },
            ),
            const SizedBox(height: 12),
            Text(
              arabic
                  ? 'هذه معاينة داخل التطبيق. تغيير إعدادات النظام الفعلية سيضاف بعد التأكد من دعم الجهاز.'
                  : 'This is an in-app preview. Actual system customization will be added after device compatibility testing.',
              style: const TextStyle(
                color: Colors.white54,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
