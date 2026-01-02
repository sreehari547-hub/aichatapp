import 'package:aichatapp/config/app_config.dart';
import 'package:aichatapp/services/gemini_service.dart';

Future<void> main() async {
  final svc = GeminiService(AppConfig.geminiApiKey, model: AppConfig.geminiModel);
  try {
    final models = await svc.listModels();
    if (models.isEmpty) {
      print('No models returned.');
      return;
    }
    print('Available models:');
    for (final m in models) print(' - $m');
  } catch (e, st) {
    print('Error listing models: $e');
    print(st);
  }
}
