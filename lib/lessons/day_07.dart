import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? selectedNote;

  Future<void> openNotes() async {
    final result = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (context) => const NoteScreen(duration: 25)),
    );

    // güvenlik önlemi, ekran mevcut durumunu kontrol eder, mevcut değil ise bu ekranda dur
    if (!mounted) return;

    if (result != null) {
      setState(() {
        selectedNote = result;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pomodoro')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Çalışma süresi 25 dakika',
              style: TextStyle(fontSize: 20),
            ),

            const SizedBox(height: 16),

            ElevatedButton(
              onPressed: openNotes,
              child: const Text('Notlarımı aç'),
            ),

            const SizedBox(height: 16),

            if (selectedNote != null) Text('Seçilen not: $selectedNote'),
          ],
        ),
      ),
    );
  }
}

// navigator ekranlar arasında geçiş yapmamızı sağlayan yapı
// navigator.push() yeni ekran açar
// navigator.pop() mevcut ekranı kapatıp önceki ekrana döner

class NoteScreen extends StatelessWidget {
  final int duration;

  const NoteScreen({super.key, required this.duration});

  final List<String> notes = const [
    'Dart ogren',
    'Flutter calis',
    'pomodoro gelistir',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notlarım')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Çalışma süren: $duration dakika',
              style: const TextStyle(fontSize: 18),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(notes[index]),
                  trailing: const Icon(Icons.arrow_forward),
                  onTap: () {
                    Navigator.pop(context, notes[index]);
                  },
                );
              },
              itemCount: notes.length,
            ),
          ),
        ],
      ),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(primarySwatch: Colors.brown),
      home: HomeScreen(),
    );
  }
}
