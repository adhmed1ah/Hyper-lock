
import 'package:flutter/material.dart';

void main() => runApp(const HyperLock());

const bg = Color(0xFF10121A);
const panel = Color(0xFF1D202B);
const purple = Color(0xFF9B83FF);

class HyperLock extends StatelessWidget {
  const HyperLock({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hyper Lock',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: purple,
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
  final String subtitle;
  final IconData icon;
  final Color color;
  final List<String> tabs;
  final Map<String, List<String>> sections;

  const Tool(
    this.name,
    this.subtitle,
    this.icon,
    this.color,
    this.tabs,
    this.sections,
  );
}

final tools = <Tool>[
  Tool('Keys Cafe', 'تخصيص لوحة المفاتيح والكتابة',
      Icons.keyboard_alt_outlined, Colors.pink,
      ['التصميم', 'الكتابة', 'الألعاب'], {
    'التصميم': ['إنشاء لوحة مفاتيح', 'قوالب جاهزة', 'ألوان المفاتيح', 'خلفية لوحة المفاتيح', 'حجم المفاتيح', 'شكل الأزرار'],
    'الكتابة': ['إحصائيات الكتابة', 'سرعة الطباعة', 'عدد الكلمات', 'سجل الكتابة'],
    'الألعاب': ['تحدي سرعة الكتابة', 'تمرين الدقة', 'اختبار لوحة المفاتيح'],
  }),
  Tool('Theme Park', 'إنشاء وتخصيص الثيمات',
      Icons.palette_outlined, Colors.deepPurple,
      ['الثيمات', 'الأيقونات', 'الخلفيات'], {
    'الثيمات': ['إنشاء ثيم جديد', 'الثيمات المحفوظة', 'الألوان', 'معاينة الثيم'],
    'الأيقونات': ['تغيير شكل الأيقونات', 'حجم الأيقونات', 'حواف الأيقونات'],
    'الخلفيات': ['خلفية الشاشة الرئيسية', 'خلفية شاشة القفل', 'معرض الخلفيات'],
  }),
  Tool('Lock Screen', 'تخصيص شاشة القفل',
      Icons.lock_outline, Colors.blue,
      ['الساعة', 'الخلفية', 'العناصر'], {
    'الساعة': ['أنماط الساعة', 'حجم الساعة', 'لون الساعة', 'التاريخ'],
    'الخلفية': ['اختيار خلفية', 'معاينة الخلفية', 'تأثيرات الخلفية'],
    'العناصر': ['اختصارات القفل', 'عرض الإشعارات', 'معلومات الشاشة'],
  }),
  Tool('Quick Settings', 'تخصيص مركز التحكم',
      Icons.tune, Colors.cyan,
      ['الأزرار', 'المظهر', 'الترتيب'], {
    'الأزرار': ['Wi-Fi', 'Bluetooth', 'وضع الطيران', 'الموقع', 'توفير الطاقة'],
    'المظهر': ['لون لوحة التحكم', 'شكل الأزرار', 'شفافية الخلفية'],
    'الترتيب': ['ترتيب الاختصارات', 'إضافة اختصار', 'إزالة اختصار'],
  }),
  Tool('Notifications', 'تخصيص الإشعارات',
      Icons.notifications_none, Colors.orange,
      ['المظهر', 'التطبيقات', 'التنبيهات'], {
    'المظهر': ['شكل الإشعارات', 'ألوان الإشعارات', 'معاينة الإشعار'],
    'التطبيقات': ['إعدادات إشعارات التطبيقات', 'إدارة التنبيهات'],
    'التنبيهات': ['صوت التنبيه', 'اهتزاز التنبيه', 'معاينة التنبيه'],
  }),
  Tool('Volume Panel', 'تخصيص لوحة الصوت',
      Icons.volume_up_outlined, Colors.green,
      ['التصميم', 'الألوان', 'الصوت'], {
    'التصميم': ['شكل لوحة الصوت', 'حجم شريط الصوت', 'مكان اللوحة'],
    'الألوان': ['لون شريط الصوت', 'لون الخلفية', 'شفافية اللوحة'],
    'الصوت': ['صوت الوسائط', 'صوت الإشعارات', 'صوت المنبه'],
  }),
  Tool('Edge Lighting', 'تأثيرات إضاءة الحواف',
      Icons.border_outer, Colors.pinkAccent,
      ['التأثيرات', 'الألوان', 'الحركة'], {
    'التأثيرات': ['إضاءة الحواف', 'تأثير النبض', 'تأثير الموجة'],
    'الألوان': ['اختيار اللون', 'تدرج الألوان', 'لون الإشعارات'],
    'الحركة': ['سرعة الإضاءة', 'سماكة الخط', 'مدة التأثير'],
  }),
  Tool('Navigation Bar', 'تخصيص شريط التنقل',
      Icons.smartphone, Colors.teal,
      ['الشكل', 'الإيماءات', 'الألوان'], {
    'الشكل': ['شكل شريط التنقل', 'حجم الشريط', 'معاينة الشريط'],
    'الإيماءات': ['إيماءات التنقل', 'حساسية السحب'],
    'الألوان': ['لون الشريط', 'لون الخلفية'],
  }),
  Tool('Home Screen', 'تخصيص الشاشة الرئيسية',
      Icons.home_outlined, Colors.lightBlue,
      ['الأيقونات', 'الشبكة', 'المظهر'], {
    'الأيقونات': ['حجم الأيقونات', 'شكل الأيقونات', 'تسميات التطبيقات'],
    'الشبكة': ['عدد الأعمدة', 'عدد الصفوف', 'المسافات'],
    'المظهر': ['خلفية الشاشة', 'تأثيرات الانتقال'],
  }),
  Tool('Battery Tools', 'أدوات البطارية',
      Icons.battery_charging_full, Colors.lightGreen,
      ['المعلومات', 'التوفير', 'المظهر'], {
    'المعلومات': ['مستوى البطارية', 'حالة الشحن', 'معلومات البطارية'],
    'التوفير': ['نصائح توفير الطاقة', 'إعدادات التوفير'],
    'المظهر': ['شكل مؤشر البطارية', 'لون المؤشر'],
  }),
  Tool('App Manager', 'إدارة التطبيقات',
      Icons.apps, Colors.amber,
      ['التطبيقات', 'الإدارة', 'الأذونات'], {
    'التطبيقات': ['قائمة التطبيقات', 'معلومات التطبيق'],
    'الإدارة': ['إعدادات التطبيق', 'فتح إعدادات التطبيقات'],
    'الأذونات': ['إدارة الأذونات', 'مراجعة الوصول'],
  }),
  Tool('One Hand Mode', 'استخدام الهاتف بيد واحدة',
      Icons.back_hand_outlined, Colors.deepOrange,
      ['الإعدادات', 'الحجم', 'المعاينة'], {
    'الإعدادات': ['تفعيل وضع اليد الواحدة', 'طريقة التشغيل'],
    'الحجم': ['حجم النافذة', 'موضع النافذة'],
    'المعاينة': ['معاينة وضع اليد الواحدة'],
  }),
  Tool('Always On Display', 'الشاشة الدائمة',
      Icons.access_time, Colors.indigoAccent,
      ['الساعة', 'المظهر', 'العناصر'], {
    'الساعة': ['أنماط الساعة', 'لون الساعة', 'حجم الساعة'],
    'المظهر': ['لون الشاشة', 'الخلفية'],
    'العناصر': ['التاريخ', 'معلومات البطارية'],
  }),
];

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hyper Lock',
            style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            onPressed: () => showAboutDialog(
              context: context,
              applicationName: 'Hyper Lock',
              applicationVersion: '1.0.0',
              children: const [
                Text('تطبيق تخصيص لأجهزة Xiaomi وRedmi وPOCO.')
              ],
            ),
            icon: const Icon(Icons.info_outline),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              gradient: const LinearGradient(
                colors: [Color(0xFF51418D), Color(0xFF252D4C)],
              ),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('اجعل هاتفك بطريقتك',
                    style: TextStyle(fontSize: 23,
                        fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Text('أدوات التخصيص لأجهزة Xiaomi وRedmi وPOCO',
                    style: TextStyle(color: Colors.white70)),
                SizedBox(height: 18),
                Row(children: [
                  Icon(Icons.auto_awesome, color: Colors.white),
                  SizedBox(width: 8),
                  Text('اكتشف أدوات Hyper Lock'),
                ]),
              ],
            ),
          ),
          const SizedBox(height: 25),
          const Text('أدوات التخصيص',
              style: TextStyle(fontSize: 20,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 13),
          ...tools.map((tool) => ToolCard(tool: tool)),
          const SizedBox(height: 20),
          const Center(
            child: Text('Hyper Lock',
                style: TextStyle(color: Colors.white38)),
          ),
        ],
      ),
    );
  }
}

class ToolCard extends StatelessWidget {
  final Tool tool;
  const ToolCard({super.key, required this.tool});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: panel,
      margin: const EdgeInsets.only(bottom: 11),
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(19)),
      child: ListTile(
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        leading: Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: tool.color.withOpacity(.15),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(tool.icon, color: tool.color, size: 28),
        ),
        title: Text(tool.name,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(tool.subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () => Navigator.push(context,
            MaterialPageRoute(builder: (_) => ToolPage(tool: tool))),
      ),
    );
  }
}

class ToolPage extends StatefulWidget {
  final Tool tool;
  const ToolPage({super.key, required this.tool});

  @override
  State<ToolPage> createState() => _ToolPageState();
}

class _ToolPageState extends State<ToolPage> {
  late String selectedTab;
  final Map<String, bool> switches = {};
  double intensity = 50;
  Color chosenColor = purple;

  @override
  void initState() {
    super.initState();
    selectedTab = widget.tool.tabs.first;
  }

  @override
  Widget build(BuildContext context) {
    final items = widget.tool.sections[selectedTab] ?? [];

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.tool.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => setState(() {
              switches.clear();
              intensity = 50;
              chosenColor = purple;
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
              color: widget.tool.color.withOpacity(.13),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              children: [
                Icon(widget.tool.icon,
                    color: widget.tool.color, size: 55),
                const SizedBox(height: 10),
                Text(widget.tool.name,
                    style: const TextStyle(
                        fontSize: 23, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text(widget.tool.subtitle,
                    style: const TextStyle(color: Colors.white70)),
              ],
            ),
          ),
          const SizedBox(height: 20),
          if (widget.tool.name == 'Keys Cafe') _keyboardPreview(),
          if (widget.tool.name == 'Volume Panel') _volumePreview(),
          if (widget.tool.name == 'Theme Park') _themePreview(),
          const SizedBox(height: 18),
          SizedBox(
            height: 46,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: widget.tool.tabs.map((tab) {
                final active = selectedTab == tab;
                return Padding(
                  padding: const EdgeInsets.only(left: 7),
                  child: ChoiceChip(
                    label: Text(tab),
                    selected: active,
                    onSelected: (_) =>
                        setState(() => selectedTab = tab),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 15),
          Text(selectedTab,
              style: const TextStyle(
                  fontSize: 19, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ...items.map((item) => _settingTile(item)),
          const SizedBox(height: 18),
          _colorPicker(),
          const SizedBox(height: 18),
          _intensityControl(),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('تم حفظ إعدادات المعاينة داخل هذه الصفحة.'),
              ),
            ),
            icon: const Icon(Icons.save_outlined),
            label: const Text('حفظ إعدادات المعاينة'),
          ),
        ],
      ),
    );
  }

  Widget _settingTile(String title) {
    final value = switches[title] ?? false;
    return Card(
      color: panel,
      margin: const EdgeInsets.only(bottom: 9),
      child: SwitchListTile(
        secondary: Icon(Icons.tune, color: widget.tool.color),
        title: Text(title),
        value: value,
        activeColor: widget.tool.color,
        onChanged: (v) => setState(() => switches[title] = v),
      ),
    );
  }

  Widget _colorPicker() {
    final colors = [
      purple,
      Colors.blue,
      Colors.pink,
      Colors.green,
      Colors.orange,
      Colors.cyan,
      Colors.white,
    ];
    return Card(
      color: panel,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('اختيار اللون',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 14),
            Wrap(
              spacing: 13,
              children: colors.map((c) => GestureDetector(
                onTap: () => setState(() => chosenColor = c),
                child: CircleAvatar(
                  radius: 18,
                  backgroundColor: c,
                  child: chosenColor == c
                      ? const Icon(Icons.check, color: Colors.black)
                      : null,
                ),
              )).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _intensityControl() {
    return Card(
      color: panel,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('مستوى التأثير',
                style: TextStyle(fontWeight: FontWeight.bold)),
            Slider(
              value: intensity,
              min: 0,
              max: 100,
              divisions: 20,
              activeColor: widget.tool.color,
              label: intensity.round().toString(),
              onChanged: (v) => setState(() => intensity = v),
            ),
            Text('${intensity.round()}%',
                style: const TextStyle(color: Colors.white60)),
          ],
        ),
      ),
    );
  }

  Widget _keyboardPreview() {
    return Card(
      color: const Color(0xFF292D3A),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            const Text('معاينة لوحة المفاتيح',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 14),
            for (final line in ['Q W E R T Y U I O P',
              'A S D F G H J K L',
              'Z X C V B N M'])
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: line.split(' ').map((letter) =>
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.all(2),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: chosenColor.withOpacity(.28),
                        borderRadius: BorderRadius.circular(7),
                      ),
                      child: Center(child: Text(letter)),
                    ),
                  )).toList(),
              ),
            const SizedBox(height: 5),
            Container(
              height: 37,
              width: double.infinity,
              decoration: BoxDecoration(
                color: chosenColor.withOpacity(.3),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Center(child: Text('SPACE')),
            ),
          ],
        ),
      ),
    );
  }

  Widget _volumePreview() {
    return Card(
      color: panel,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            const Text('معاينة لوحة الصوت'),
            const SizedBox(height: 16),
            Icon(Icons.volume_up, color: chosenColor, size: 40),
            Slider(
              value: intensity,
              min: 0,
              max: 100,
              activeColor: chosenColor,
              onChanged: (v) => setState(() => intensity = v),
            ),
            Text('${intensity.round()}%'),
          ],
        ),
      ),
    );
  }

  Widget _themePreview() {
    return Card(
      color: panel,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            const Text('معاينة ألوان الثيم'),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _sampleIcon(Icons.home, chosenColor),
                _sampleIcon(Icons.settings, Colors.blue),
                _sampleIcon(Icons.camera_alt, Colors.pink),
                _sampleIcon(Icons.music_note, Colors.orange),
              ],
            ),
            const SizedBox(height: 14),
            Container(
              height: 12,
              decoration: BoxDecoration(
                color: chosenColor,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sampleIcon(IconData icon, Color color) {
    return CircleAvatar(
      backgroundColor: color.withOpacity(.2),
      child: Icon(icon, color: color),
    );
  }
}
