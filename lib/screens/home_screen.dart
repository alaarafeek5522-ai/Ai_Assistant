import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../services/ai_service.dart';
import '../services/command_handler.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final AIService _aiService = AIService();
  static const platform = MethodChannel('com.alaa.appname/jarvis');
  String _status = "اضغط وابدأ الكلام";
  bool _loading = false;

  Future<void> _start() async {
    setState(() => _loading = true);
    try {
      final String voiceText = await platform.invokeMethod('startListening');
      setState(() => _status = "قلت: $voiceText");
      final String aiRes = await _aiService.processCommand(voiceText);
      await CommandHandler.execute(aiRes);
      setState(() => _status = aiRes);
    } catch (e) {
      setState(() => _status = "خطأ: $e");
    }
    setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: Icon(_loading ? Icons.sync : Icons.mic, size: 80, color: Colors.blue),
              onPressed: _start,
            ),
            const SizedBox(height: 20),
            Text(_status, textAlign: TextAlign.center),
            const SizedBox(height: 50),
            ElevatedButton(
              onPressed: () => platform.invokeMethod('openSettings'),
              child: const Text("تفعيل صلاحيات الوصول"),
            )
          ],
        ),
      ),
    );
  }
}
