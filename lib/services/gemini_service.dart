import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:google_generative_ai/google_generative_ai.dart';

class GeminiService {
  final GenerativeModel _model;
  ChatSession? _chatSession;
  final String _apiKey;

  GeminiService(String apiKey, {String model = 'models/gemini-2.5-pro'})
      : _apiKey = apiKey,
        _model = (() {
          final modelId = model.startsWith('models/') ? model.split('/').last : model;
          return GenerativeModel(
            model: modelId,
            apiKey: apiKey,
          );
        })();

  Future<String> sendMessage(String userMessage) async {
    _chatSession ??= _model.startChat();
    try {
      final response = await _chatSession!.sendMessage(
        Content.text(userMessage),
      );

      return response.text ?? 'No response';
    } catch (e) {
      final emsg = e.toString().toLowerCase();
      if (emsg.contains('model') && emsg.contains('not found') || emsg.contains('model not found')) {
        final available = await listModels().catchError((_) => <String>[]);
        if (available.isNotEmpty) {
          throw Exception('Gemini model not found. Available models: ${available.join(', ')}');
        }
      }
      rethrow;
    }
  }

  void resetChat() {
    _chatSession = null;
  }

  /// Fallback method to list available models using the REST endpoint.
  /// Returns a list of model ids (strings). Uses API key auth.
  Future<List<String>> listModels() async {
    final uri = Uri.parse('https://generativelanguage.googleapis.com/v1/models?key=$_apiKey');
    final res = await http.get(uri);
    if (res.statusCode != 200) {
      throw Exception('Failed to list models: ${res.statusCode} ${res.body}');
    }
    final data = json.decode(res.body) as Map<String, dynamic>;
    final models = <String>[];
    if (data['models'] is List) {
      for (final m in data['models']) {
        if (m is Map && m['name'] is String) models.add(m['name'] as String);
      }
    }
    return models;
  }
}
