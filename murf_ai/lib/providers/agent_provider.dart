import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import '../services/backend_orchestrator.dart';
import '../services/deepgram_service.dart';
import '../services/groq_service.dart';
import '../services/murf_service.dart';
import '../logic/tool_engine.dart';

enum AgentState { idle, listening, processing, speaking }

class AgentProvider extends ChangeNotifier {
  final BackendOrchestrator _backend = BackendOrchestrator();
  final DeepgramService _deepgram = DeepgramService();
  final GroqService _groq = GroqService();
  final MurfService _murf = MurfService();
  final AudioPlayer _audioPlayer = AudioPlayer();
  final ToolEngine _toolEngine = ToolEngine();

  AgentState _state = AgentState.idle;
  String _transcript = "";
  String _aiResponse = "";
  int _latencyMs = 0;
  Stopwatch _stopwatch = Stopwatch();
  Color _themeColor = Colors.cyanAccent;

  AgentState get state => _state;
  String get transcript => _transcript;
  String get aiResponse => _aiResponse;
  int get latencyMs => _latencyMs;
  Color get themeColor => _themeColor;

  Future<void> init() async { await _backend.initialize(); }

  void toggleListening() {
    if (_state == AgentState.listening) stopListening();
    else startListening();
  }

  void startListening() {
    _audioPlayer.stop(); // Barge-in
    _state = AgentState.listening;
    _transcript = "";
    _latencyMs = 0;
    notifyListeners();

    String key = _backend.deepgramKey;
    if (key.isEmpty) return; 

    _deepgram.startLiveTranscription(key).listen((text) {
      if (text.isNotEmpty) {
        _transcript = text;
        notifyListeners();
      }
    });
  }

  void stopListening() {
    _deepgram.stopLiveTranscription();
    if (_transcript.isNotEmpty) _processRequest(_transcript);
    else { _state = AgentState.idle; notifyListeners(); }
  }

  Future<void> _processRequest(String text) async {
    _state = AgentState.processing;
    _stopwatch.reset(); _stopwatch.start();
    notifyListeners();

    // 1. Ask Intelligence
    final aiText = await _groq.getChatCompletion(text, _backend.groqKey);
    
    if (aiText == null) {
       _aiResponse = "System Error.";
       notifyListeners();
       return;
    }

    // 2. Check for Tool Use (Agentic Capability)
    final toolResult = await _toolEngine.execute(aiText);
    
    if (toolResult != null) {
        // Handle Tool Execution
        if (toolResult.contains("Theme")) {
             _themeColor = toolResult.contains("red") ? Colors.redAccent : Colors.cyanAccent;
        }
        _aiResponse = toolResult;
    } else {
        // Normal Chat
        _aiResponse = aiText;
    }
    
    notifyListeners();

    // 3. Generate Voice
    String? audioUrl = await _backend.cache.getCachedAudio(_aiResponse, 'falcon');
    if (audioUrl == null) {
      audioUrl = await _murf.generateAudio(_aiResponse, _backend.murfKey, 'en-US-falcon');
      if (audioUrl != null) await _backend.cache.cacheAudio(_aiResponse, 'falcon', audioUrl);
    }
    
    _stopwatch.stop();
    _latencyMs = _stopwatch.elapsedMilliseconds;
    notifyListeners();

    if (audioUrl != null) _speakUrl(audioUrl);
  }

  Future<void> _speakUrl(String url) async {
    _state = AgentState.speaking;
    notifyListeners();
    await _audioPlayer.play(UrlSource(url));
    _audioPlayer.onPlayerComplete.listen((_) {
      _state = AgentState.idle;
      notifyListeners();
    });
  }
}