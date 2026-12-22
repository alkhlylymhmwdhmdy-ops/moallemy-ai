
import 'package:flutter/material.dart';

void main() => runApp(const MoallemyApp());

const navy = Color(0xFF142B52);
const teal = Color(0xFF10B8B2);
const pale = Color(0xFFF3F7FC);

class MoallemyApp extends StatelessWidget {
  const MoallemyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'معلّمي AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: pale,
        colorScheme: ColorScheme.fromSeed(seedColor: teal, primary: navy),
        fontFamily: 'Arial',
      ),
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int tab = 0;
  final pages = const [HomePage(), LessonsPage(), ProgressPage()];
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: SafeArea(child: pages[tab]),
        bottomNavigationBar: NavigationBar(
          selectedIndex: tab,
          onDestinationSelected: (v) => setState(() => tab = v),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_rounded), label: 'الرئيسية'),
            NavigationDestination(icon: Icon(Icons.menu_book_rounded), label: 'حصصي'),
            NavigationDestination(icon: Icon(Icons.insights_rounded), label: 'تقدمي'),
          ],
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Row(children: [
          const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('أهلاً يا بطل 👋', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900, color: navy)),
            SizedBox(height: 5),
            Text('جاهز نتعلم حاجة جديدة النهارده؟', style: TextStyle(color: Colors.black54)),
          ])),
          CircleAvatar(backgroundColor: Colors.white, child: Icon(Icons.person, color: navy)),
        ]),
        const SizedBox(height: 18),
        Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [navy, Color(0xFF246C91)]),
            borderRadius: BorderRadius.circular(26),
          ),
          padding: const EdgeInsets.all(16),
          child: Row(children: [
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('أنا معلّمي!', style: TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.bold)),
              const SizedBox(height: 7),
              const Text('مدرسك الذكي، هنتعلم سوا خطوة بخطوة.', style: TextStyle(color: Colors.white)),
              const SizedBox(height: 14),
              FilledButton(
                style: FilledButton.styleFrom(backgroundColor: teal, foregroundColor: navy),
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TutorPage())),
                child: const Text('ابدأ حصة معايا'),
              ),
            ])),
            Image.asset('assets/images/teacher_robot.png', width: 125, height: 155, fit: BoxFit.contain),
          ]),
        ),
        const SizedBox(height: 22),
        const SectionTitle('موادك الدراسية'),
        const SizedBox(height: 12),
        const Row(children: [
          Expanded(child: SubjectCard(icon: Icons.calculate_rounded, title: 'رياضيات', subtitle: 'درس اليوم: الضرب', color: Color(0xFFE4F5F4))),
          SizedBox(width: 10),
          Expanded(child: SubjectCard(icon: Icons.translate_rounded, title: 'لغة عربية', subtitle: 'قريباً', color: Color(0xFFFFF0D9))),
        ]),
        const SizedBox(height: 10),
        const Row(children: [
          Expanded(child: SubjectCard(icon: Icons.abc_rounded, title: 'English', subtitle: 'قريباً', color: Color(0xFFEAEAFF))),
          SizedBox(width: 10),
          Expanded(child: SubjectCard(icon: Icons.science_rounded, title: 'علوم', subtitle: 'قريباً', color: Color(0xFFFFE8ED))),
        ]),
        const SizedBox(height: 22),
        const SectionTitle('هدفك النهارده'),
        Card(
          elevation: 0,
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text('حصة رياضيات واحدة', style: TextStyle(fontWeight: FontWeight.bold)),
                Text('0 / 1', style: TextStyle(color: teal, fontWeight: FontWeight.bold)),
              ]),
              const SizedBox(height: 12),
              ClipRRect(borderRadius: BorderRadius.circular(20), child: const LinearProgressIndicator(value: 0, minHeight: 9, color: teal, backgroundColor: pale)),
            ]),
          ),
        ),
      ],
    );
  }
}

class SubjectCard extends StatelessWidget {
  final IconData icon;
  final String title, subtitle;
  final Color color;
  const SubjectCard({super.key, required this.icon, required this.title, required this.subtitle, required this.color});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      CircleAvatar(backgroundColor: color, child: Icon(icon, color: navy)),
      const SizedBox(height: 10),
      Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      Text(subtitle, style: const TextStyle(color: Colors.black54, fontSize: 12)),
    ]),
  );
}

class SectionTitle extends StatelessWidget {
  final String text;
  const SectionTitle(this.text, {super.key});
  @override
  Widget build(BuildContext context) => Text(text, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w900, color: navy));
}

class LessonsPage extends StatelessWidget {
  const LessonsPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
    const SectionTitle('حصصي التعليمية'),
    const SizedBox(height: 14),
    Card(child: ListTile(leading: const CircleAvatar(child: Icon(Icons.calculate)), title: const Text('الضرب بطريقة سهلة'), subtitle: const Text('رياضيات • الصف الثالث الابتدائي'), trailing: const Icon(Icons.play_circle_fill, color: teal), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TutorPage())))),
    const Card(child: ListTile(leading: CircleAvatar(child: Icon(Icons.lock_outline)), title: Text('اللغة العربية'), subtitle: Text('هنضيف الدروس قريباً'))),
    const Card(child: ListTile(leading: CircleAvatar(child: Icon(Icons.lock_outline)), title: Text('اللغة الإنجليزية'), subtitle: Text('هنضيف الدروس قريباً'))),
  ]);
}

class ProgressPage extends StatelessWidget {
  const ProgressPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
    const SectionTitle('تقدّمك'),
    const SizedBox(height: 14),
    Card(color: Colors.white, child: Padding(padding: const EdgeInsets.all(18), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
      Text('ملخص التعلم', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      SizedBox(height: 18),
      ProgressLine(label: 'الرياضيات', value: 0.25, percent: '25%'),
      ProgressLine(label: 'اللغة العربية', value: 0, percent: 'قريباً'),
      ProgressLine(label: 'الإنجليزية', value: 0, percent: 'قريباً'),
      SizedBox(height: 8),
      Text('الأرقام هنا تجريبية، وسيتم ربطها بنتائجك الفعلية في النسخة القادمة.', style: TextStyle(color: Colors.black54, fontSize: 12)),
    ]))),
  ]);
}

class ProgressLine extends StatelessWidget {
  final String label, percent;
  final double value;
  const ProgressLine({super.key, required this.label, required this.value, required this.percent});
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 18), child: Column(children: [
    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(label), Text(percent, style: const TextStyle(color: navy, fontWeight: FontWeight.bold))]),
    const SizedBox(height: 7),
    ClipRRect(borderRadius: BorderRadius.circular(10), child: LinearProgressIndicator(value: value, minHeight: 8, color: teal, backgroundColor: pale)),
  ]));
}

class TutorPage extends StatefulWidget {
  const TutorPage({super.key});
  @override
  State<TutorPage> createState() => _TutorPageState();
}

class _TutorPageState extends State<TutorPage> {
  final controller = TextEditingController();
  final messages = <Map<String, String>>[
    {'from': 'teacher', 'text': 'أهلاً يا بطل! 🌟 أنا معلّمي. النهارده هنتعلم الضرب. لو عندك 3 صناديق، في كل صندوق 4 تفاحات، يبقى عندك كام تفاحة؟'},
  ];
  String? selected;
  bool answered = false;

  void send() {
    final value = controller.text.trim();
    if (value.isEmpty) return;
    setState(() {
      messages.add({'from': 'child', 'text': value});
      messages.add({'from': 'teacher', 'text': 'سؤال جميل! في النسخة التجريبية أنا لسه بتعلم استقبال أسئلتك. خلينا نكمل تدريب الضرب مع بعض 😊'});
      controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('حصة الرياضيات'), backgroundColor: pale),
    body: Column(children: [
      Expanded(child: ListView(padding: const EdgeInsets.all(16), children: [
        Center(child: Image.asset('assets/images/teacher_robot.png', height: 165)),
        ...messages.map((m) => Align(
          alignment: m['from'] == 'teacher' ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            constraints: const BoxConstraints(maxWidth: 310),
            decoration: BoxDecoration(color: m['from'] == 'teacher' ? Colors.white : const Color(0xFFDDF7F4), borderRadius: BorderRadius.circular(18)),
            child: Text(m['text']!, style: const TextStyle(fontSize: 15)),
          ),
        )),
        const SizedBox(height: 8),
        const Text('اختار الإجابة:', style: TextStyle(fontWeight: FontWeight.bold, color: navy)),
        ...['7 تفاحات', '12 تفاحة', '15 تفاحة'].map((v) => Card(
          elevation: 0,
          child: RadioListTile<String>(value: v, groupValue: selected, title: Text(v), onChanged: answered ? null : (x) => setState(() => selected = x)),
        )),
        FilledButton(onPressed: selected == null || answered ? null : () => setState(() => answered = true), child: const Text('تحقق من الإجابة')),
        if (answered) Padding(padding: const EdgeInsets.all(10), child: Text(selected == '12 تفاحة' ? 'ممتاز! 3 × 4 = 12 🎉' : 'قريب جداً! تخيل 3 مجموعات، في كل مجموعة 4 تفاحات. الإجابة 12.', style: TextStyle(color: selected == '12 تفاحة' ? Colors.green : Colors.deepOrange, fontWeight: FontWeight.bold))),
      ])),
      SafeArea(top: false, child: Padding(padding: const EdgeInsets.all(12), child: Row(children: [
        Expanded(child: TextField(controller: controller, decoration: InputDecoration(hintText: 'اكتب سؤالك هنا...', filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: BorderSide.none)))),
        const SizedBox(width: 8),
        IconButton.filled(onPressed: send, icon: const Icon(Icons.send_rounded)),
        IconButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('الصوت سيتم تفعيله عند ربط خدمة المحادثة الصوتية.'))), icon: const Icon(Icons.mic_rounded, color: navy)),
      ]))),
    ]),
  );
}
