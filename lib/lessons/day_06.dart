import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(primarySwatch: Colors.brown),
      home: NoteScreen(),
    );
  }
}

class NoteScreen extends StatefulWidget {
  const NoteScreen({super.key});

  @override
  State<NoteScreen> createState() => _NotScreenState();
}

class _NotScreenState extends State<NoteScreen> {
  final TextEditingController controller = TextEditingController();
  final List<String> notes = [];

  void addNote() {
    final note = controller.text.trim();

    if (note.isEmpty) {
      return;
    }

    setState(() {
      notes.add(note);
      controller.clear();
    });
  }

  void removeNote(String note) {
    setState(() {
      notes.remove(note);
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Note Taking App')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: 'Enter your note',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton(onPressed: addNote, child: const Text('Add Note')),

            const Divider(),

            // listview az sayıda ve önceden belli olan elemanlar için uygundur
            /*
              ListView(
                children: const [
                  ListTile(title: Text('Dart')),
                  ListTile(title: Text('Flutter')),
                  ListTile(title: Text('Firebase')),
                ],
              ) 
            */
            // listview.builder ise dinamik verilerden oluşur
            Expanded(
              child: notes.isEmpty
                  ? const Center(
                      child: Text(
                        'Henuz not eklemedin',
                        style: TextStyle(fontSize: 18),
                      ),
                    )
                  : ListView.builder(
                      itemCount: notes.length,
                      itemBuilder: (context, index) {
                        final note = notes[index];

                        return ListTile(
                          title: Text(note),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () => removeNote(note),
                          ),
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
