import 'package:aichatapp/config/app_config.dart';
import 'package:aichatapp/services/gemini_service.dart';

Future<void> main() async {
  final svc = GeminiService(AppConfig.geminiApiKey, model: AppConfig.geminiModel);
  try {
    print('Sending test message to model ${AppConfig.geminiModel}...');
    final resp = await svc.sendMessage('Hello from test script. Say hi and report model.');
    print('Response:');
    print(resp);
  } catch (e, st) {
    print('Test send failed: $e');
    print(st);
  }
}
