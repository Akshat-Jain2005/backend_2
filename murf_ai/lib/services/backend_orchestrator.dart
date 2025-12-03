import 'dart:convert';
import 'package:http/http.dart' as http;
import 'audio_cache_service.dart';

class BackendOrchestrator {
  // TODO: Run 'firebase deploy' and paste the URL here
  final String _authEndpoint = "https://us-central1-YOUR-PROJECT.cloudfunctions.net/getEphemeralTokens";
  
  String? _deepgramKey;
  String? _groqKey;
  String? _murfKey;
  
  final AudioCacheService _cache = AudioCacheService();

  Future<bool> initialize() async {
    try {
      final response = await http.get(Uri.parse(_authEndpoint));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        _deepgramKey = data['deepgramKey'];
        _groqKey = data['groqKey'];
        _murfKey = data['murfKey'];
        return true;
      }
      return false;
    } catch (e) { return false; }
  }

  String get deepgramKey => _deepgramKey ?? "";
  String get groqKey => _groqKey ?? "";
  String get murfKey => _murfKey ?? "";
  AudioCacheService get cache => _cache;
}