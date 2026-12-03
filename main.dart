import 'package:flutter/material.dart';

void main() => runApp(const TechoraApp());

const blue = Color(0xFF243CE8);
const lime = Color(0xFFD9FF43);
const orange = Color(0xFFFF6B35);
const cream = Color(0xFFFAF6EF);

class TechoraApp extends StatelessWidget {
  const TechoraApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'TECHORA.PG',
    theme: ThemeData(useMaterial3: true, scaffoldBackgroundColor: cream,
      colorScheme: ColorScheme.fromSeed(seedColor: blue)),
    home: const HomePage(),
  );
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int tab = 0;
  bool uz = true;
  int score = 0;
  final questions = const [
    ['Choose the synonym of “significant”.', 'Important', 'Tiny', '普通', 0],
    ['“Although” expresses…', 'Contrast', 'Result', 'Addition', 0],
    ['Choose the correct phrase.', 'Make a decision', 'Do a decision', 'Take a decisioning', 0],
    ['Past tense of “seek”.', 'Sought', 'Seeked', 'Seeking', 0],
    ['“Reliable” means…', 'Trustworthy', 'Expensive', 'Unusual', 0],
  ];

  String get t => uz ? 'O‘rgan. Rivojlan. Natijaga erish.' : 'Learn. Grow. Achieve.';
  @override
  Widget build(BuildContext context) {
    final pages = [
      _home(), _vocabulary(), _quiz(), _progress()
    ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: cream,
        title: const Text('TECHORA.PG', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.2)),
        actions: [TextButton(onPressed: () => setState(() => uz = !uz), child: Text(uz ? 'UZ' : 'EN'))],
      ),
      body: pages[tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.menu_book_outlined), label: 'Words'),
          NavigationDestination(icon: Icon(Icons.quiz_outlined), label: 'Quiz'),
          NavigationDestination(icon: Icon(Icons.insights_outlined), label: 'Progress'),
        ],
      ),
    );
  }

  Widget _home() => ListView(padding: const EdgeInsets.all(20), children: [
    Container(padding: const EdgeInsets.all(22), decoration: BoxDecoration(color: blue, borderRadius: BorderRadius.circular(24)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('LEARN DIFFERENT.\nTHINK BIGGER.', style: TextStyle(color: lime, fontSize: 27, height: 1.1, fontWeight: FontWeight.w900)),
        const SizedBox(height: 12), Text(t, style: const TextStyle(color: Colors.white, fontSize: 15)),
      ])),
    const SizedBox(height: 22),
    const Text('YOUR LEARNING SPACE', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 13, letterSpacing: 1)),
    const SizedBox(height: 12),
    _tile('IELTS TRAINING', 'Listening • Reading • Writing • Speaking', Icons.school, orange, () => setState(() => tab = 2)),
    _tile('VOCABULARY BOOST', 'Learn useful words and expressions', Icons.bolt, blue, () => setState(() => tab = 1)),
    _tile('DAILY QUIZ', 'Test what you know today', Icons.quiz, lime, () => setState(() => tab = 2)),
    _tile('MY PROGRESS', 'Track your learning journey', Icons.trending_up, orange, () => setState(() => tab = 3)),
  ]);

  Widget _tile(String title, String subtitle, IconData icon, Color color, VoidCallback tap) =>
    Card(color: Colors.white, elevation: 0, margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(onTap: tap, leading: CircleAvatar(backgroundColor: color, child: Icon(icon, color: Colors.black)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w900)), subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16)));

  Widget _vocabulary() {
    const words = [
      ['Significant', 'Muhim, sezilarli', 'The study had a significant impact.'],
      ['Allocate', 'Ajratmoq, taqsimlamoq', 'The government allocated more funds.'],
      ['Inevitable', 'Muqarrar', 'Some changes are inevitable.'],
      ['Sustainable', 'Barqaror', 'We need sustainable solutions.'],
      ['Enhance', 'Yaxshilamoq, oshirmoq', 'Reading can enhance vocabulary.'],
    ];
    return ListView(padding: const EdgeInsets.all(20), children: [
      const Text('VOCABULARY BOOST', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
      const SizedBox(height: 6), const Text('Five useful words for your IELTS journey.'),
      const SizedBox(height: 16),
      ...words.map((w) => Card(color: Colors.white, elevation: 0, child: Padding(padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(w[0], style: const TextStyle(fontSize: 20, color: blue, fontWeight: FontWeight.w900)),
          Text(w[1], style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 6), Text(w[2], style: const TextStyle(fontStyle: FontStyle.italic)),
        ])))),
    ]);
  }

  Widget _quiz() => ListView(padding: const EdgeInsets.all(20), children: [
    const Text('DAILY QUIZ', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
    const SizedBox(height: 8), const Text('A short vocabulary and grammar check.'),
    const SizedBox(height: 14),
    ...List.generate(questions.length, (i) {
      final q = questions[i];
      return Card(color: Colors.white, elevation: 0, child: Padding(padding: const EdgeInsets.all(16), child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('${i + 1}. ${q[0]}', style: const TextStyle(fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          ...[q[1], q[2], q[3]].asMap().entries.map((e) => ListTile(
            dense: true, title: Text(e.value.toString()),
            onTap: () { if (e.key == 0) setState(() => score = (score + 1).clamp(0, 5)); },
            leading: const Icon(Icons.circle_outlined, size: 18),
          )),
        ],
      )));
    }),
    Text('Correct answers selected: $score', style: const TextStyle(fontWeight: FontWeight.w900, color: blue)),
    TextButton(onPressed: () => setState(() => score = 0), child: const Text('Reset score')),
  ]);

  Widget _progress() => Padding(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    const Text('MY PROGRESS', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
    const SizedBox(height: 18),
    _progressCard('Vocabulary', '5 starter words', 0.25),
    _progressCard('Daily quiz', '$score / 5 correct selections', score / 5),
    _progressCard('Listening', 'Coming soon', 0),
    _progressCard('Reading', 'Coming soon', 0),
    _progressCard('Writing', 'Coming soon', 0),
    _progressCard('Speaking', 'Coming soon', 0),
    const Spacer(),
    const Text('MVP demo: progress is stored only while the app is open.', style: TextStyle(color: Colors.black54)),
  ]));

  Widget _progressCard(String name, String detail, double value) => Card(color: Colors.white, elevation: 0,
    margin: const EdgeInsets.only(bottom: 12), child: Padding(padding: const EdgeInsets.all(16), child: Column(
      crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(name, style: const TextStyle(fontWeight: FontWeight.w900)),
        Text(detail), const SizedBox(height: 8), LinearProgressIndicator(value: value.clamp(0, 1), color: blue, backgroundColor: cream),
      ],
    )));
}
