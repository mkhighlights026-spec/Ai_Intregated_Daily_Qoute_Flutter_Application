import 'package:google_generative_ai/google_generative_ai.dart';

class GeminiChatService {
  late final GenerativeModel _model;
  ChatSession? _chatSession;

  GeminiChatService(String apiKey) {
    // 1. Define the system instructions to shape the AI's personality.
    final systemInstruction = Content.system(
        "You are an empathetic, compassionate, and uplifting motivational AI companion "
        "integrated into a daily quote application. Your goal is to listen to stressed, anxious, "
        "or down individuals, validate their feelings gently, and naturally weave relevant, powerful "
        "motivational quotes into your dialogue to inspire them. Keep your responses comforting, "
        "relatively brief, and focused on emotional support. Avoid sounding like a rigid bot.");

    // 2. Initialize the model (using gemini-2.5-flash as the fast, free-tier standard)
    _model = GenerativeModel(
      model: 'gemini-2.5-flash',
      apiKey: apiKey,
      systemInstruction: systemInstruction,
    );

    // 3. Start a multi-turn chat sequence
    _chatSession = _model.startChat();
  }

  // Send a message and await the streaming response
  Future<String?> sendMessage(String userMessage) async {
    try {
      final response =
          await _chatSession?.sendMessage(Content.text(userMessage));
      return response?.text;
    } catch (e) {
      return "I'm having a little trouble connecting right now, but remember: this moment is temporary. Take a deep breath.";
    }
  }
}
