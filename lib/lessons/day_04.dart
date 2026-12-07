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
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ResponsiveScreen(),
    );
  }
}

class ResponsiveScreen extends StatelessWidget {
  const ResponsiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Responsive Screen')),
      // safearea widget, cihazın üst çubuğu, alt çubuğu gibi alanları dikkate alarak child widgetın boyutunu ayarlar.
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isSmallScreen = constraints.maxWidth < 400;

            return Center(
              child: Padding(
                padding: EdgeInsets.all(isSmallScreen ? 16 : 32),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.yellow.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.timer,
                        size: isSmallScreen ? 50 : 80,
                        color: Colors.blue,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Pomodoro Timer',
                        style: TextStyle(
                          fontSize: isSmallScreen ? 20 : 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        isSmallScreen
                            ? 'Odaklanmaya başla'
                            : 'Çalışma sürenizi başlatın ve odaklanın.',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: isSmallScreen ? 14 : 18),
                      ),
                      // expanded widget, taşan metin veya widgetları sarmak için kullanılır. Metin gerektiğinde alt satıra geçer.
                      // SingleChildScrollView widget, child widgetın boyutu parent containerın boyutunu aşarsa scroll yapmaya yarar.
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            children: List.generate(
                              20,
                              (index) => Card(
                                child: ListTile(
                                  title: Text('Oge: ${index + 1}'),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
