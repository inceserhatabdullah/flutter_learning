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
      home: DurationScreen(),
    );
  }
}

class DurationScreen extends StatefulWidget {
  const DurationScreen({super.key});

  @override
  State<DurationScreen> createState() => _DurationScreenState();
}

class _DurationScreenState extends State<DurationScreen> {
  final TextEditingController _controller = TextEditingController();

  int? savedMinutes;
  String? errorMessage;

  void saveDuration() {
    final minutes = int.tryParse(_controller.text.trim());

    if (minutes == null || minutes <= 0) {
      setState(() {
        errorMessage = 'Please enter a valid positive number.';
        savedMinutes = null;
      });
      return;
    }

    setState(() {
      savedMinutes = minutes;
      errorMessage = null;
    });
  }

  void resetDuration() {
    _controller.clear();

    setState(() {
      savedMinutes = null;
      errorMessage = null;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pomodoro Timer Duration')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Enter duration in minutes',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: saveDuration,
                    child: const Text('Save Duration'),
                  ),
                ),
                const SizedBox(width: 10),
                OutlinedButton(
                  onPressed: resetDuration,
                  child: const Text('Reset'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            if (errorMessage != null)
              Text(errorMessage!, style: const TextStyle(color: Colors.red)),

            if (savedMinutes != null)
              Text(
                'Saved Duration: $savedMinutes minutes',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
