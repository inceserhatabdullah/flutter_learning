import 'package:flutter_learning/main.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MaterialApp(home: Notifications()));
}

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: Scaffold(
        body: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // resim kırpmak için kullanılır
              ClipRRect(
                borderRadius: BorderRadius.circular(20.0),
                child: Image.asset('assets/images/bg.png'),
              ),

              FilledButton(
                onPressed: () {
                  /* replacement mevcut ekranı değiştirir
                    1. Başlangıç: [A]
                    2. push(B) sonrası: [A, B]
                    3. pushReplacement(C) sonrası: [A, C]
                  */
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return HomeScreen();
                      },
                    ),
                  );
                },
                child: const Text('login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Notifications extends StatelessWidget {
  const Notifications({super.key});

  void showDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('delete note'),
          content: const Text('are you sure want to delete this note?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Close'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(dialogContext);

                // snackbar ekranda kısa süreli mesaj göstermek için kullanılır.
                // üst tarafta mesaj göstermek için materialbanner kullanılabilir.
                // Üstte kısa süreli, animasyonlu bildirim: Overlay veya Flushbar paketleri

                /*   ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('note deleted successfully')),
                ); */

                ScaffoldMessenger.of(context).showMaterialBanner(
                  MaterialBanner(
                    content: const Text('note deleted successfully'),
                    leading: const Icon(Icons.check_circle),
                    actions: [
                      TextButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context)
                              .hideCurrentMaterialBanner();
                        },
                        child: const Text('Close'),
                      ),
                    ],
                  ),
                );
              },
              child: const Text('delete'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notes', style: KTextStyle.titleTealText),
      ),
      body: Center(
        child: FilledButton(
          onPressed: () => showDeleteDialog(context),
          child: Text('delete note'),
        ),
      ),
    );
  }
}

class KTextStyle {
  static const TextStyle titleTealText = TextStyle(
    color: Colors.teal,
    fontSize: 19.0,
    fontWeight: FontWeight.bold,
  );
}
