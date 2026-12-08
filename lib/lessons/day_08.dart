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
  State<DurationScreen> createState() => _DurationScreen();
}

class _DurationScreen extends State<DurationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController();

  int? savedMinutes;
  String? durationText;

  void saveDuration() {
    // formdaki alanları doğrula, TextFormField içerisindeki validator çalışır
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      final minutes = int.tryParse(durationText ?? '');

      if (minutes == null) return;

      // doğrulama başarılı ise değer kayıt et
      setState(() {
        savedMinutes = minutes;
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Çalışma süresi')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    onSaved: (value) {
                      durationText = value?.trim();
                    },
                    controller: _controller,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Çalışma süresi dakika',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Bu alan boş bırakılamaz';
                      }

                      final minutes = int.tryParse(value.trim());

                      if (minutes == null || minutes <= 0) {
                        return 'geçerli sayı gir';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 16),

                  ElevatedButton(
                    onPressed: saveDuration,
                    child: const Text('kaydet'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            if (savedMinutes != null)
              Text(
                'kaydedilen süre: $savedMinutes dakika',
                style: const TextStyle(fontSize: 18),
              ),
          ],
        ),
      ),
    );
  }
}
