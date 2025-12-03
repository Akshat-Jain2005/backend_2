import 'dart:convert';
import 'package:http/http.dart' as http;
import '../logic/tool_engine.dart';

class GroqService {
  final String _baseUrl = 'https://api.groq.com/openai/v1/chat/completions';
  
  Future<String?> getChatCompletion(String prompt, String apiKey) async {
    try {
      final response = await http.post(Uri.parse(_baseUrl),
        headers: {'Authorization': 'Bearer $apiKey', 'Content-Type': 'application/json'},
        body: jsonEncode({
          'model': 'llama3-70b-8192',
          'messages': [
            {'role': 'system', 'content': ToolEngine.systemInstruction},
            {'role': 'user', 'content': prompt}
          ],
          'temperature': 0.7,
        }),
      );
      if (response.statusCode == 200) {
        return jsonDecode(response.body)['choices'][0]['message']['content'];
      }
      return null;
    } catch (e) { return null; }
  }
}