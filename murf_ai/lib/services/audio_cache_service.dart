import 'dart:convert';
import 'package:crypto/crypto.dart'; 
import 'package:shared_preferences/shared_preferences.dart';

class AudioCacheService {
  Future<String?> getCachedAudio(String text, String voiceId) async {
    final prefs = await SharedPreferences.getInstance();
    final key = _generateKey(text, voiceId);
    return prefs.getString(key);
  }
  Future<void> cacheAudio(String text, String voiceId, String url) async {
    final prefs = await SharedPreferences.getInstance();
    final key = _generateKey(text, voiceId);
    await prefs.setString(key, url);
  }
  String _generateKey(String text, String voiceId) {
    final bytes = utf8.encode("$text-$voiceId");
    return sha256.convert(bytes).toString();
  }
}