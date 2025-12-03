import 'dart:convert';
import 'package:http/http.dart' as http;

class MurfService {
  final String _baseUrl = 'https://api.murf.ai/v1';
  Future<String?> generateAudio(String text, String apiKey, String voiceId) async {
    try {
      final response = await http.post(Uri.parse('$_baseUrl/speech/generate'),
        headers: {'Content-Type': 'application/json', 'api-key': apiKey},
        body: jsonEncode({'voiceId': voiceId, 'text': text, 'format': 'MP3'}),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(response.body)['audioUrl'];
      }
      return null;
    } catch (e) { return null; }
  }
}