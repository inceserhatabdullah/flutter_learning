import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      home: LayoutBuilderExample(),
      //ConstraintsExampleScreen(),
    ),
  );
}

class ConstraintsExampleScreen extends StatelessWidget {
  const ConstraintsExampleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Constraints Example')),
      body: Center(
        child: Row(
          children: [
            Container(
              width: 200,
              height: 200,
              color: Colors.orange.shade300,
              child: Center(
                child: Container(
                  width: 150,
                  height: 100,
                  color: Colors.blue.shade300,
                  child: const Center(child: Text('Child Widget')),
                ),
              ),
            ),

            // Expanded widget, parent containerın kalan alanını kaplar.
            // Flexible widget, parent containerın kalan alanını kaplar. Ancak child widgetın boyutunu küçültmesine izin verir.
            Expanded(child: Container(color: Colors.purple.shade300)),
            Container(width: 50, color: Colors.green.shade300),
          ],
        ),
      ),
    );
  }
}

class LayoutBuilderExample extends StatelessWidget {
  const LayoutBuilderExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('layoutbuilder')),
      //layoutbuilder, parent widgetın boyutuna göre child widgetın boyutunu değiştirmeye yarar.
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth < 400) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(width: 100, height: 100, color: Colors.blue.shade300),
                const SizedBox(height: 20),
                const Text(
                  'Ekran genişliği 400den küçük',
                  style: TextStyle(fontSize: 18),
                ),
              ],
            );
          }

          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(width: 100, height: 100, color: Colors.red.shade300),
              const SizedBox(width: 20),
              const Text(
                'Ekran genişliği 400den büyük',
                style: TextStyle(fontSize: 18),
              ),
            ],
          );
        },
      ),
    );
  }
}
