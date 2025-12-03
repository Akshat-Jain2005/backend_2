import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:animate_do/animate_do.dart';
import 'package:avatar_glow/avatar_glow.dart';
import '../providers/agent_provider.dart';
import '../ui/wow_widgets.dart';

class HackathonHome extends StatelessWidget {
  const HackathonHome({super.key});

  @override
  Widget build(BuildContext context) {
    final agent = context.watch<AgentProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFF0A0E14),
      body: Stack(
        children: [
          Positioned(
            top: -100, left: -100,
            child: Container(
              width: 300, height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: agent.themeColor.withOpacity(0.15),
                backgroundBlendMode: BlendMode.screen,
                boxShadow: [BoxShadow(color: agent.themeColor, blurRadius: 100)],
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      FadeInDown(
                        child: Text("MURF // FALCON", style: GoogleFonts.orbitron(color: Colors.white70, letterSpacing: 2, fontWeight: FontWeight.bold)),
                      ),
                      FadeInDown(delay: const Duration(milliseconds: 200), child: LatencyMeter(latencyMs: agent.latencyMs, color: agent.themeColor)),
                    ],
                  ),
                ),
                const Spacer(),
                ZoomIn(
                  child: GestureDetector(
                    onTap: agent.toggleListening,
                    child: AvatarGlow(
                      animate: agent.state == AgentState.listening,
                      glowColor: agent.themeColor,
                      duration: const Duration(milliseconds: 1500),
                      repeat: true,
                      child: AgentOrb(
                        isListening: agent.state == AgentState.listening,
                        isProcessing: agent.state == AgentState.processing,
                        isSpeaking: agent.state == AgentState.speaking,
                        color: agent.themeColor,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                FadeInUp(
                  child: Text(
                    agent.state.toString().split('.').last.toUpperCase(),
                    style: GoogleFonts.jetbrainsMono(color: Colors.grey, letterSpacing: 3, fontSize: 12),
                  ),
                ),
                const Spacer(),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.05),
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
                    border: Border(top: BorderSide(color: Colors.white.withOpacity(0.1))),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (agent.transcript.isNotEmpty)
                        FadeInLeft(child: Text("USER >> ${agent.transcript}", style: GoogleFonts.rajdhani(color: Colors.white70, fontSize: 18))),
                      const SizedBox(height: 16),
                      if (agent.aiResponse.isNotEmpty)
                        FadeInUp(child: Text("AI // ${agent.aiResponse}", style: GoogleFonts.rajdhani(color: agent.themeColor, fontSize: 22, fontWeight: FontWeight.bold))),
                      if (agent.state == AgentState.processing)
                        Padding(padding: const EdgeInsets.only(top: 20), child: LinearProgressIndicator(color: agent.themeColor, backgroundColor: Colors.white10))
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}