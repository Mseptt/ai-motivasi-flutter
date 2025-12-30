import 'package:google_generative_ai/google_generative_ai.dart';

class GeminiService {
  late final GenerativeModel _model;

  GeminiService() {
    _model = GenerativeModel(
      model: 'gemini-pro',
      apiKey: 'AIzaSyA3nCjSLQAvrOy0lj8-t0kcBfhMN9qmlGE',
    );
  }

  Future<String> sendMessage(String message) async {
    try {
      final response = await _model.generateContent([
        Content.text(
          "Kamu adalah AI motivator yang positif dan suportif. "
          "Balas pesan berikut dengan singkat dan memberi semangat:\n$message",
        ),
      ]);

      return response.text ?? "AI tidak memberikan jawaban.";
    } catch (e) {
      return "Terjadi kesalahan: $e";
    }
  }
}
