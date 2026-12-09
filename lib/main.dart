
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
        scaffoldBackgroundColor: const Color(0xFF10131B),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7C83FF),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class Tool {
  final String name;
  final String description;
  final IconData icon;
  final Color color;
  final List<String> features;

  const Tool({
    required this.name,
    required this.description,
    required this.icon,
    required this.color,
    required this.features,
  });
}

const tools = [
  Tool(
    name: 'Lock Screen',
    description: 'تخصيص شاشة القفل',
    icon: Icons.lock_clock_rounded,
    color: Color(0xFF8278FF),
    features: [
      'أنماط الساعة',
      'خلفية شاشة القفل',
      'إظهار التاريخ',
      'تخصيص الإشعارات',
      'اختصارات شاشة القفل',
    ],
  ),
  Tool(
    name: 'Themes',
    description: 'تخصيص مظهر الهاتف',
    icon: Icons.palette_rounded,
    color: Color(0xFFFF9C62),
    features: [
      'اختيار الألوان',
      'تخصيص الأيقونات',
      'الخلفيات',
      'أنماط الخطوط',
      'معاينة المظهر',
    ],
  ),
  Tool(
    name: 'Control Center',
    description: 'تخصيص مركز التحكم',
    icon: Icons.tune_rounded,
    color: Color(0xFF4BC9D9),
    features: [
      'ترتيب الاختصارات',
      'تخصيص لوحة التحكم',
      'اختيار نمط العرض',
      'إعدادات السطوع',
    ],
  ),
  Tool(
    name: 'Notifications',
    description: 'إدارة الإشعارات',
    icon: Icons.notifications_active_rounded,
    color: Color(0xFFFF6688),
    features: [
      'أنماط الإشعارات',
      'إدارة التطبيقات',
      'معاينة الإشعارات',
      'إعدادات التنبيه',
    ],
  ),
  Tool(
    name: 'Navigation',
    description: 'تخصيص التنقل',
    icon: Icons.swipe_rounded,
    color: Color(0xFF56C994),
    features: [
      'إعدادات الإيماءات',
      'شريط التنقل',
      'حساسية اللمس',
      'اختصارات التنقل',
    ],
  ),
  Tool(
    name: 'Always On Display',
    description: 'الشاشة الدائمة',
    icon: Icons.access_time_rounded,
    color: Color(0xFFFFC45C),
    features: [
      'أنماط الساعة',
      'عرض التاريخ',
      'معاينة الشاشة',
      'إعدادات العرض',
    ],
  ),
  Tool(
    name: 'Sound',
    description: 'إعدادات الصوت',
    icon: Icons.volume_up_rounded,
    color: Color(0xFF8EAEFF),
    features: [
      'مستوى الصوت',
      'نغمات الهاتف',
      'أصوات التنبيه',
      'معاينة الأصوات',
    ],
  ),
  Tool(
    name: 'Battery',
    description: 'معلومات البطارية',
    icon: Icons.battery_charging_full_rounded,
    color: Color(0xFF6BD99B),
    features: [
      'حالة البطارية',
      'استهلاك الطاقة',
      'نصائح توفير الطاقة',
      'معلومات الشحن',
    ],
  ),
  Tool(
    name: 'App Manager',
    description: 'إدارة التطبيقات',
    icon: Icons.apps_rounded,
    color: Color(0xFFCF91FF),
    features: [
      'قائمة التطبيقات',
      'معلومات التطبيقات',
      'إدارة الأذونات',
      'فتح إعدادات التطبيق',
    ],
  ),
  Tool(
    name: 'Edge Lighting',
    description: 'إضاءة حواف الشاشة',
    icon: Icons.border_outer_rounded,
    color: Color(0xFFFF7BC5),
    features: [
      'ألوان الإضاءة',
      'أنماط الإضاءة',
      'سرعة الحركة',
      'معاينة التأثير',
    ],
  ),
  Tool(
    name: 'Home Screen',
    description: 'تخصيص الشاشة الرئيسية',
    icon: Icons.home_rounded,
    color: Color(0xFF6BC8FF),
    features: [
      'ترتيب الأيقونات',
      'حجم الأيقونات',
      'الشبكة',
      'معاينة الشاشة',
    ],
  ),
  Tool(
    name: 'Privacy',
    description: 'الخصوصية والأمان',
    icon: Icons.shield_rounded,
    color: Color(0xFFFF9B70),
    features: [
      'أذونات التطبيقات',
      'إعدادات الخصوصية',
      'حماية الشاشة',
      'إعدادات الأمان',
    ],
  ),
];

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Hyper Lock',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const AboutPage(),
                ),
              );
            },
            icon: const Icon(Icons.info_outline_rounded),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF5148A8),
                    Color(0xFF252D55),
                  ],
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Personalize your phone',
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Customize your Xiaomi, Redmi and POCO experience.',
                    style: TextStyle(color: Colors.white70),
                  ),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      Icon(Icons.auto_awesome_rounded),
                      SizedBox(width: 8),
                      Text('Your phone, your style'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              'Customization tools',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 14),
            ...tools.map(
              (tool) => ToolCard(tool: tool),
            ),
            const SizedBox(height: 20),
            const Center(
              child: Text(
                'Hyper Lock',
                style: TextStyle(color: Colors.white38),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ToolCard extends StatelessWidget {
  final Tool tool;

  const ToolCard({super.key, required this.tool});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 11),
      decoration: BoxDecoration(
        color: const Color(0xFF1B202C),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white10),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 7,
        ),
        leading: Container(
          width: 49,
          height: 49,
          decoration: BoxDecoration(
            color: tool.color.withOpacity(0.16),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Icon(tool.icon, color: tool.color, size: 27),
        ),
        title: Text(
          tool.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          tool.description,
          style: const TextStyle(color: Colors.white60),
        ),
        trailing: const Icon(
          Icons.chevron_right_rounded,
          color: Colors.white54,
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ToolPage(tool: tool),
            ),
          );
        },
      ),
    );
  }
}

class ToolPage extends StatelessWidget {
  final Tool tool;

  const ToolPage({super.key, required this.tool});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(tool.name)),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: tool.color.withOpacity(0.13),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              children: [
                Icon(tool.icon, size: 58, color: tool.color),
                const SizedBox(height: 12),
                Text(
                  tool.name,
                  style: const TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  tool.description,
                  style: const TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),
          const Text(
            'Features',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          ...tool.features.map(
            (feature) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(
                color: const Color(0xFF1B202C),
                borderRadius: BorderRadius.circular(15),
              ),
              child: ListTile(
                leading: Icon(
                  Icons.settings_outlined,
                  color: tool.color,
                ),
                title: Text(feature),
                trailing: const Icon(
                  Icons.chevron_right_rounded,
                  color: Colors.white54,
                ),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'هذه الخاصية واجهة أولية وليست مفعّلة بعد.',
                      ),
                    ),
                  );
                },
              ),
            ),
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
      body: const Padding(
        padding: EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hyper Lock',
              style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 12),
            Text(
              'A customization project for Xiaomi, Redmi and POCO devices.',
              style: TextStyle(color: Colors.white70),
            ),
            SizedBox(height: 20),
            Text('Version 1.0.0'),
          ],
        ),
      ),
    );
  }
}
