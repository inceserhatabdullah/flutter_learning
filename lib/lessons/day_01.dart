import 'package:material_ui/material_ui.dart';

void main() {
  //runApp(const MyApp());
  runApp(const MyApp2());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const CounterScreen(),
    );
  }
}

// state bir widgetin zaman içerisinde değişen verilerini tutmak için kullanılır.
// stateful widgetler kendi içerisinde değişen state tutabilirler.
/*
  Example: 
    Future<void> loadData() async {
    final data = await fetchData();

    setState(() {
      result = data;
    });
  }
*/
class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int counter = 0;

  void incrementCounter() {
    // set state callbak olarak senkron fonksiyon bekler, api çağrısı gibi asenkron fonksiyonlar beklemez.
    //setState çağrısı yapıldığında build metodu tekrar çalışır ve widget yeniden çizilir.
    setState(() {
      counter++;
    });
  }

  void decrementCounter() {
    setState(() {
      counter--;
    });
  }

  void resetCounter() {
    setState(() {
      counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('statefullwidget example')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('sayac degeri:', style: TextStyle(fontSize: 30)),
            Text(
              '$counter',
              style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: decrementCounter,
                  child: const Text('sayaci azalt'),
                ),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: incrementCounter,
                  child: const Text('sayaci arttir'),
                ),
                const SizedBox(width: 20),

                ElevatedButton(
                  onPressed: resetCounter,
                  child: const Text('reset'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class MyApp2 extends StatelessWidget {
  const MyApp2({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: LoadingSecreen(),
    );
  }
}

class LoadingSecreen extends StatefulWidget {
  const LoadingSecreen({super.key});

  @override
  State<LoadingSecreen> createState() => _LoadingSecreenState();
}

class _LoadingSecreenState extends State<LoadingSecreen> {
  bool isLoading = false;
  String message = 'henuz veri yüklenmedi';

  Future<void> loadData() async {
    setState(() {
      isLoading = true;
    });

    await Future.delayed(const Duration(seconds: 3));

    /* 
API isteği devam ederken kullanıcı başka sayfaya geçebilir. Widget kaldırıldıktan sonra setState() çağırmak hataya neden olabilir.
Bu nedenle bazı durumlarda: mounted kontrolü yapılır. Eğer widget kaldırılmışsa setState() çağrılmaz.
*/
    if (!mounted) return;

    setState(() {
      isLoading = false;
      message = 'veri yuklendi';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Loading örneği')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isLoading)
              const CircularProgressIndicator()
            else
              Text(message, style: const TextStyle(fontSize: 24)),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: isLoading ? null : loadData,
              child: const Text('veri yükle'),
            ),
          ],
        ),
      ),
    );
  }
}
