import 'dart:convert';
import 'package:web_socket_channel/web_socket_channel.dart';

class DeepgramService {
  WebSocketChannel? _channel;

  Stream<String> startLiveTranscription(String apiKey) {
    final url = Uri.parse('wss://api.deepgram.com/v1/listen?encoding=linear16&sample_rate=16000&model=nova-2&smart_format=true');
    _channel = WebSocketChannel.connect(url, protocols: ['token', apiKey]);
    return _channel!.stream.map((event) {
      final parsed = jsonDecode(event);
      return parsed['channel']?['alternatives']?[0]['transcript'] ?? '';
    });
  }
  void stopLiveTranscription() { _channel?.sink.close(); }
}