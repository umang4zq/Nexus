import 'dart:convert';
import 'package:http/http.dart' as http;

class ClaudeService {
  static const _apiUrl = 'https://api.anthropic.com/v1/messages';
  // Store your key in a .env or use --dart-define, never hardcode in prod
  static const _apiKey = String.fromEnvironment('CLAUDE_API_KEY');

  static const _systemPrompt = '''
You are the Nexus AI assistant — a smart, helpful assistant built into the Nexus app.
Nexus is a shared knowledge + personal productivity app where users share links, PDFs, 
AI prompts, and resources with each other, and maintain personal vaults.

You help users:
- Summarize content they've saved
- Generate or improve AI prompts
- Answer questions
- Give finance insights
- Suggest resources to share

Keep responses concise and friendly. Use simple formatting.
''';

  final List<Map<String, String>> _history = [];

  Future<String> chat(String userMessage) async {
    _history.add({'role': 'user', 'content': userMessage});

    final response = await http.post(
      Uri.parse(_apiUrl),
      headers: {
        'Content-Type': 'application/json',
        'x-api-key': _apiKey,
        'anthropic-version': '2023-06-01',
      },
      body: jsonEncode({
        'model': 'claude-sonnet-4-6',
        'max_tokens': 1024,
        'system': _systemPrompt,
        'messages': _history,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final reply = data['content'][0]['text'] as String;
      _history.add({'role': 'assistant', 'content': reply});
      return reply;
    } else {
      throw Exception('Claude API error: ${response.statusCode}');
    }
  }

  void clearHistory() => _history.clear();
}
