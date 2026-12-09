import 'dart:async';

import 'package:flutter_learning/data/notification_service.dart';
import 'package:material_ui/material_ui.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService.init();
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CountdownTimerPage(),
    ),
  );
}

class CountdownTimerPage extends StatefulWidget {
  const CountdownTimerPage({super.key});

  @override
  State<CountdownTimerPage> createState() => _CountdownTimerPageState();
}

class _CountdownTimerPageState extends State<CountdownTimerPage>
    with WidgetsBindingObserver {
  static const int _totalSeconds = 60; // 1 Dakika
  int _remainingSeconds = _totalSeconds;
  Timer? _uiTimer;
  DateTime? _endTime;
  bool _isRunning = false;

  @override
  void initState() {
    super.initState();
    // Uygulama yaşam döngüsünü (arka plan/ön plan geçişlerini) dinle
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _uiTimer?.cancel();
    super.dispose();
  }

  // Uygulama arka plandan ön plana döndüğünde kalan süreyi anında güncelle
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && _isRunning && _endTime != null) {
      _updateRemainingTime();
    }
  }

  void _startTimer() {
    if (_isRunning) return;

    setState(() {
      _isRunning = true;
      // Kalan süre üzerinden bitiş zamanını belirle
      _endTime = DateTime.now().add(Duration(seconds: _remainingSeconds));
    });

    // Arka plan için OS seviyesinde bildirimi kur
    NotificationService.scheduleTimerNotification(_endTime!);

    // Arayüzü her 200ms'de bir güncelle (daha akıcı ve doğru sayım için)
    _uiTimer = Timer.periodic(const Duration(milliseconds: 200), (timer) {
      _updateRemainingTime();
    });
  }

  void _updateRemainingTime() {
    if (_endTime == null) return;

    final difference = _endTime!.difference(DateTime.now()).inSeconds;

    if (difference <= 0) {
      _uiTimer?.cancel();
      setState(() {
        _remainingSeconds = 0;
        _isRunning = false;
        _endTime = null;
      });
    } else {
      setState(() {
        _remainingSeconds = difference;
      });
    }
  }

  void _resetTimer() {
    _uiTimer?.cancel();
    NotificationService.cancelNotification();
    setState(() {
      _isRunning = false;
      _endTime = null;
      _remainingSeconds = _totalSeconds;
    });
  }

  String _formatTime(int totalSeconds) {
    final minutes = (totalSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (totalSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    double progress = _remainingSeconds / _totalSeconds;

    return Scaffold(
      appBar: AppBar(title: const Text('Arka Plan Sayaç'), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Dairesel Sayaç İkonu Görünümü
            SizedBox(
              width: 180,
              height: 180,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CircularProgressIndicator(
                    value: progress,
                    strokeWidth: 10,
                    backgroundColor: Colors.grey.shade300,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      _remainingSeconds == 0 ? Colors.green : Colors.blue,
                    ),
                  ),
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _remainingSeconds == 0
                              ? Icons.check_circle_outline
                              : Icons.timer_outlined,
                          size: 36,
                          color: _remainingSeconds == 0
                              ? Colors.green
                              : Colors.blue,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _formatTime(_remainingSeconds),
                          style: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: _isRunning || _remainingSeconds == 0
                      ? null
                      : _startTimer,
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('Başlat'),
                ),
                const SizedBox(width: 16),
                OutlinedButton.icon(
                  onPressed: _resetTimer,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Sıfırla'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
