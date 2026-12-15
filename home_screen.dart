import 'package:flutter/material.dart';
import '../data/lesson_data.dart';
import '../services/speech_service.dart';

const blue = Color(0xFF258ED0);
const orange = Color(0xFFFFB547);

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int stars = 0;
  int learned = 0;

  void reward() => setState(() => stars++);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _header()),
            SliverToBoxAdapter(child: _welcome()),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
              sliver: SliverGrid.count(
                crossAxisCount: 2,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: 1.15,
                children: [
                  _menu('الحروف', 'Alphabet', '🔤', const Color(0xFFFFE7B8),
                    () => _open('الحروف الإنجليزية', alphabetItems)),
                  _menu('الحيوانات', 'Animals', '🦁', const Color(0xFFDDF4E5),
                    () => _open('عالم الحيوانات', animalItems)),
                  _menu('المركبات', 'Vehicles', '🚒', const Color(0xFFDDF0FF),
                    () => _open('وسائل النقل', vehicleItems)),
                  _menu('الألعاب', 'Games', '🧩', const Color(0xFFF0E5FF),
                    () => Navigator.push(context, MaterialPageRoute(builder: (_) => GamesScreen(onReward: reward)))),
                  _menu('الاختبارات', 'Quizzes', '⭐', const Color(0xFFFFE1E8),
                    () => Navigator.push(context, MaterialPageRoute(builder: (_) => QuizScreen(onReward: reward)))),
                  _menu('الرسم', 'Drawing', '🎨', const Color(0xFFFFF0C9),
                    () => Navigator.push(context, MaterialPageRoute(builder: (_) => const DrawingScreen()))),
                  _menu('رسائل التشجيع', 'Messages', '💗', const Color(0xFFFFE5F1),
                    () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MessagesScreen()))),
                  _menu('ركن الأسرة', 'Parents', '👨‍👩‍👧', const Color(0xFFE1F3FF),
                    () => Navigator.push(context, MaterialPageRoute(builder: (_) => ProgressScreen(stars: stars, learned: learned)))),
                ],
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 0, 18, 24),
                child: Card(
                  child: ListTile(
                    leading: const Text('🐉', style: TextStyle(fontSize: 38)),
                    title: const Text('مرحباً يا بطل!', style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: const Text('تعلم قليلاً كل يوم، وستصبح نجماً!'),
                    trailing: const Icon(Icons.favorite, color: Colors.pink),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header() => Padding(
    padding: const EdgeInsets.fromLTRB(18, 12, 18, 8),
    child: Row(children: [
      ClipRRect(borderRadius: BorderRadius.circular(16),
        child: Image.asset('assets/images/app_icon.png', width: 54, height: 54, fit: BoxFit.cover)),
      const SizedBox(width: 10),
      const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('My Little English World', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w900, color: blue)),
        Text('عالمي الصغير لتعلم الإنجليزية', style: TextStyle(fontSize: 12, color: Colors.black54)),
      ])),
      Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(color: const Color(0xFFFFF0C9), borderRadius: BorderRadius.circular(18)),
        child: Text('⭐ $stars', style: const TextStyle(fontWeight: FontWeight.bold))),
    ]),
  );

  Widget _welcome() => Container(
    margin: const EdgeInsets.all(16),
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      gradient: const LinearGradient(colors: [Color(0xFF4AB5E9), Color(0xFF286DBB)]),
      borderRadius: BorderRadius.circular(28),
    ),
    child: Row(children: [
      const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Let’s learn and play!', style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.w900)),
        SizedBox(height: 5),
        Text('هيا نتعلم ونلعب معاً', style: TextStyle(color: Colors.white, fontSize: 15)),
        SizedBox(height: 12),
        Text('🎈 كلمات جديدة • ألعاب • نجوم', style: TextStyle(color: Colors.white, fontSize: 12)),
      ])),
      const Text('🐉', style: TextStyle(fontSize: 76)),
    ]),
  );

  Widget _menu(String ar, String en, String emoji, Color color, VoidCallback action) =>
    InkWell(
      borderRadius: BorderRadius.circular(24), onTap: action,
      child: Ink(
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.white, width: 2)),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text(emoji, style: const TextStyle(fontSize: 42)),
          const SizedBox(height: 7),
          Text(ar, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900)),
          Text(en, style: const TextStyle(fontSize: 12, color: Colors.black54)),
        ]),
      ),
    );

  void _open(String title, List<LearningItem> items) => Navigator.push(
    context, MaterialPageRoute(builder: (_) => LessonScreen(title: title, items: items, onLearned: () => setState(() => learned++))));
}

class LessonScreen extends StatelessWidget {
  final String title;
  final List<LearningItem> items;
  final VoidCallback onLearned;
  const LessonScreen({super.key, required this.title, required this.items, required this.onLearned});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(title)),
    body: GridView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: .88),
      itemBuilder: (_, i) {
        final item = items[i];
        return Card(child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text(item.emoji, style: const TextStyle(fontSize: 58)),
            const SizedBox(height: 8),
            Text(item.english, textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w900, color: blue)),
            Text(item.arabic, style: const TextStyle(fontSize: 17)),
            const SizedBox(height: 8),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              IconButton.filled(onPressed: () { SpeechService.speakEnglish(item.english); onLearned(); },
                icon: const Icon(Icons.volume_up)),
              const SizedBox(width: 8),
              IconButton.filledTonal(onPressed: () => SpeechService.speakArabic(item.arabic),
                icon: const Icon(Icons.record_voice_over)),
            ]),
          ]),
        ));
      },
    ),
  );
}

class QuizScreen extends StatefulWidget {
  final VoidCallback onReward;
  const QuizScreen({super.key, required this.onReward});
  @override
  State<QuizScreen> createState() => _QuizScreenState();
}
class _QuizScreenState extends State<QuizScreen> {
  int index = 0, score = 0;
  final questions = const [
    ('Which one is a cat? 🐱', ['Cat','Bus','Apple'], 0),
    ('What is “أسد” in English?', ['Fish','Lion','Dog'], 1),
    ('Which one can fly? ✈️', ['Train','Airplane','Car'], 1),
    ('What is “تفاحة” in English?', ['Apple','Moon','Book'], 0),
  ];
  @override
  Widget build(BuildContext context) {
    final done = index >= questions.length;
    return Scaffold(appBar: AppBar(title: const Text('اختبار الأبطال')),
      body: Center(child: Padding(padding: const EdgeInsets.all(22), child: done
        ? Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            const Text('🏆', style: TextStyle(fontSize: 80)),
            const Text('أحسنت يا بطل!', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            Text('نتيجتك: $score من ${questions.length}'),
            FilledButton(onPressed: () => setState(() { index = 0; score = 0; }), child: const Text('إعادة الاختبار')),
          ])
        : Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text('السؤال ${index+1} من ${questions.length}'),
            const SizedBox(height: 22),
            Text(questions[index].$1, textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 22),
            ...List.generate(3, (i) => Padding(padding: const EdgeInsets.only(bottom: 12),
              child: SizedBox(width: double.infinity, child: FilledButton.tonal(
                onPressed: () {
                  if (i == questions[index].$3) { score++; widget.onReward(); }
                  setState(() => index++);
                }, child: Padding(padding: const EdgeInsets.all(10), child: Text(questions[index].$2[i], style: const TextStyle(fontSize: 19))))))),
          ]))),
    );
  }
}

class GamesScreen extends StatelessWidget {
  final VoidCallback onReward;
  const GamesScreen({super.key, required this.onReward});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('الألعاب والألغاز')),
    body: ListView(padding: const EdgeInsets.all(16), children: [
      _gameCard(context, '🧩', 'اختيار الصورة الصحيحة', 'تعرف على الكلمات من خلال الصور.'),
      _gameCard(context, '🔤', 'أكمل الحروف', 'تدرب على ترتيب الحروف والكلمات.'),
      _gameCard(context, '🧠', 'لغز اليوم', 'ما الحيوان الذي يقول مووو؟ البقرة!'),
      _gameCard(context, '📝', 'الكلمات المتقاطعة', 'نسخة تدريبية مصورة قيد التوسعة.'),
    ]),
  );
  Widget _gameCard(BuildContext context, String icon, String title, String desc) =>
    Card(child: ListTile(leading: Text(icon, style: const TextStyle(fontSize: 34)),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(desc), trailing: const Icon(Icons.arrow_forward_ios, size: 16)));
}

class DrawingScreen extends StatefulWidget {
  const DrawingScreen({super.key});
  @override
  State<DrawingScreen> createState() => _DrawingScreenState();
}
class _DrawingScreenState extends State<DrawingScreen> {
  final List<Offset?> points = [];
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('ارسم وتعلم')),
    body: Column(children: [
      const Padding(padding: EdgeInsets.all(16), child: Text('ارسم شكلاً جميلاً! Draw a shape!',
        style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold))),
      Expanded(child: GestureDetector(
        onPanUpdate: (d) { final box = context.findRenderObject() as RenderBox; setState(() => points.add(box.globalToLocal(d.globalPosition))); },
        onPanEnd: (_) => points.add(null),
        child: CustomPaint(painter: DrawingPainter(points), child: Container(color: Colors.white, width: double.infinity)),
      )),
      Padding(padding: const EdgeInsets.all(12), child: FilledButton.tonalIcon(
        onPressed: () => setState(points.clear), icon: const Icon(Icons.delete), label: const Text('مسح الرسم'))),
    ]),
  );
}
class DrawingPainter extends CustomPainter {
  final List<Offset?> points;
  DrawingPainter(this.points);
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = const Color(0xFF258ED0)..strokeWidth = 5..strokeCap = StrokeCap.round;
    for (int i=0; i<points.length-1; i++) {
      if (points[i] != null && points[i+1] != null) canvas.drawLine(points[i]!, points[i+1]!, p);
    }
  }
  @override
  bool shouldRepaint(covariant DrawingPainter oldDelegate) => true;
}

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('رسائل المحبة والتشجيع')),
    body: ListView(padding: const EdgeInsets.all(16), children: const [
      _MessageCard('🐉', 'أنت بطل رائع! كل كلمة جديدة تتعلمها تجعلك أقوى.'),
      _MessageCard('💗', 'ما الشيء الذي كلما أعطيته للآخرين زاد في قلبك؟ الحب!'),
      _MessageCard('👨‍👩‍👧', 'إلى الوالدين: عشر دقائق من التعلم واللعب مع طفلك تصنع فرقاً جميلاً.'),
      _MessageCard('🌟', 'لا بأس إن أخطأت، فكل محاولة تقربك من النجاح.'),
      _MessageCard('❤️', 'من يفرح بنجاحك دائماً؟ الأشخاص الذين يحبونك ويهتمون بك.'),
    ]));
}
class _MessageCard extends StatelessWidget {
  final String emoji, message;
  const _MessageCard(this.emoji, this.message);
  @override
  Widget build(BuildContext context) => Card(child: Padding(padding: const EdgeInsets.all(18),
    child: Row(children: [Text(emoji, style: const TextStyle(fontSize: 34)), const SizedBox(width: 14),
      Expanded(child: Text(message, style: const TextStyle(fontSize: 17, height: 1.4)))])));
}

class ProgressScreen extends StatelessWidget {
  final int stars, learned;
  const ProgressScreen({super.key, required this.stars, required this.learned});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('ركن الأسرة')),
    body: ListView(padding: const EdgeInsets.all(18), children: [
      const Text('متابعة تعلم الطفل', style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
      const SizedBox(height: 16),
      Card(child: ListTile(leading: const Text('⭐', style: TextStyle(fontSize: 32)),
        title: const Text('النجوم المكتسبة'), trailing: Text('$stars'))),
      Card(child: ListTile(leading: const Text('📚', style: TextStyle(fontSize: 32)),
        title: const Text('مرات الاستماع والتعلم'), trailing: Text('$learned'))),
      const Card(child: Padding(padding: EdgeInsets.all(18), child: Text(
        'نصيحة للأسرة: شجعوا الطفل دون ضغط، واحتفلوا بالمحاولات والإنجازات الصغيرة. اجعلوا التعلم وقتاً ممتعاً مشتركاً.'))),
      const Card(child: Padding(padding: EdgeInsets.all(18), child: Text(
        'ملاحظة: هذه نسخة أولية؛ يمكن إضافة حسابات متعددة وتقارير أسبوعية وحفظ دائم للتقدم في المرحلة التالية.'))),
    ]));
}
