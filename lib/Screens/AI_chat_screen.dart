import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:myqoutes/Services/gemini_chat_service.dart';

class AiChatScreen extends StatefulWidget {
  const AiChatScreen({super.key});

  @override
  State<AiChatScreen> createState() => _AiChatScreenState();
}

class _AiChatScreenState extends State<AiChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final List<Map<String, String>> _messages = [];
  late final GeminiChatService _chatService;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();

    String apiKey = dotenv.env['mk_Gemini_apiKey'] ?? '';
    _chatService = GeminiChatService(apiKey);

    // Initial friendly greeting from the bot
    _messages.add({
      'role': 'bot',
      'text':
          'Hi there. If you are feeling stressed or just need an inspiring word, I am here to listen. How are you holding up today?'
    });
  }

  void _handleSendMessage() async {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    _messageController.clear();
    setState(() {
      _messages.add({'role': 'user', 'text': text});
      _isLoading = true;
    });

    final botResponse = await _chatService.sendMessage(text);

    setState(() {
      _isLoading = false;
      if (botResponse != null) {
        _messages.add({'role': 'bot', 'text': botResponse});
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF4C1D95),
      appBar: AppBar(
        title: const Text('Mr.AI'),
        foregroundColor: Colors.white,
        backgroundColor: Colors.transparent,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                final isUser = message['role'] == 'user';
                return Align(
                  alignment:
                      isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 6.0),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14.0, vertical: 10.0),
                    decoration: BoxDecoration(
                      color: isUser
                          ? const Color(0xFFEC53B0)
                          : const Color(0xFF9D44C0),
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                    child: Text(
                      message['text'] ?? '',
                      style: TextStyle(
                          color: isUser ? Colors.white : Colors.white),
                    ),
                  ),
                );
              },
            ),
          ),
          if (_isLoading)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 8.0),
              child: CircularProgressIndicator(),
            ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              padding: EdgeInsets.all(0),
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(50)),
              child: Row(
                children: [
                  Padding(padding: EdgeInsets.only(left: 6, right: 6)),
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      decoration: const InputDecoration(
                        hintText: 'Talk to me...',
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.arrow_upward, color: Colors.white),
                    style: IconButton.styleFrom(
                        backgroundColor: const Color(0xFF4C1D95)),
                    onPressed: _handleSendMessage,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
