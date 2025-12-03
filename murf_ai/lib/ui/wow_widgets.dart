import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LatencyMeter extends StatelessWidget {
  final int latencyMs;
  final Color color;
  const LatencyMeter({super.key, required this.latencyMs, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.black54,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.5)),
        boxShadow: [BoxShadow(color: color.withOpacity(0.2), blurRadius: 10)],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.bolt, color: Colors.yellow, size: 20),
          const SizedBox(width: 8),
          Text("$latencyMs ms", style: GoogleFonts.jetbrainsMono(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
        ],
      ),
    );
  }
}

class AgentOrb extends StatelessWidget {
  final bool isListening;
  final bool isSpeaking;
  final bool isProcessing;
  final Color color;

  const AgentOrb({super.key, required this.isListening, required this.isSpeaking, required this.isProcessing, required this.color});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: isSpeaking ? 180 : 150,
      height: isSpeaking ? 180 : 150,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [color.withOpacity(0.8), color.withOpacity(0.1), Colors.transparent],
          stops: const [0.2, 0.6, 1.0],
        ),
        boxShadow: [BoxShadow(color: color.withOpacity(0.6), blurRadius: isListening ? 50 : 20, spreadRadius: isListening ? 10 : 0)],
      ), 
      child: Center(
        child: isProcessing 
          ? const CircularProgressIndicator(color: Colors.white)
          : Icon(isListening ? Icons.mic : (isSpeaking ? Icons.graphic_eq : Icons.mic_none), color: Colors.white, size: 50),
      ),
    );
  }
}