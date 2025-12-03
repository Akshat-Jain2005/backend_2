import 'dart:convert';
import 'package:flutter/material.dart';

class ToolEngine {
  // System prompt to inject into Groq
  static const String systemInstruction = '''
  You are an advanced voice interface.
  If the user asks to change the theme, reply ONLY with JSON: {"tool": "change_theme", "args": {"color": "red"}}
  If the user asks for a flashlight, reply ONLY with JSON: {"tool": "flashlight", "args": {"state": true}}
  Otherwise, reply normally.
  ''';

  Future<String?> execute(String rawResponse) async {
    if (!rawResponse.trim().startsWith('{')) return null;

    try {
      final Map<String, dynamic> data = jsonDecode(rawResponse);
      if (!data.containsKey('tool')) return null;

      final String tool = data['tool'];
      final Map<String, dynamic> args = data['args'] ?? {};

      if (tool == 'change_theme') {
         return "Theme changing to ${args['color']}.";
      }
      if (tool == 'flashlight') {
         return "Flashlight toggled.";
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}