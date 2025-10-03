import 'dart:math';

import 'package:flutter_tts/flutter_tts.dart';


class VoiceService {
  final FlutterTts _flutterTts = FlutterTts();

  VoiceService() {
    _initTTS();
  }

  void _initTTS() async {
    // BMO-like settings
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.5);  // Slightly faster for cheerful tone
    await _flutterTts.setPitch(1.3);       // Higher pitch for friendly, youthful sound
    await _flutterTts.setVolume(1.0);

    // Additional settings for more human-like speech
    await _flutterTts.setPitch(1.2);

    // Try to find a more expressive voice
    await _setBmoLikeVoice();
  }

  Future<void> _setBmoLikeVoice() async {
    // Get available voices and try to find a suitable one
    var voices = await _flutterTts.getVoices;

    // Look for voices that might sound more like BMO
    // Prefer female or child-like voices with high clarity
    var preferredVoices = [
      "en-us-x-sfg#female_1-local",
      "en-us-x-sfg#female_2-local",
      "en-us-x-sfg#male_1-local",
      "com.apple.ttsbundle.Samantha-premium", // iOS
      "com.apple.ttsbundle.Karen-premium",    // iOS
    ];

    for (var voice in voices) {
      if (voice["name"].toString().toLowerCase().contains("female") ||
          voice["name"].toString().toLowerCase().contains("child") ||
          voice["name"].toString().toLowerCase().contains("young")) {
        await _flutterTts.setVoice({"name": voice["name"], "locale": voice["locale"]});
        print("Set voice to: ${voice["name"]}");
        break;
      }
    }
  }

  void speak(String text) {
    _flutterTts.stop();

    // Add BMO-like enthusiasm by slightly modifying the text
    String bmoText = _addBmoPersonality(text);
    _flutterTts.speak(bmoText);
  }

  String _addBmoPersonality(String text) {
    // Make the speech more BMO-like
    if (text.endsWith('.')) {
      text = text.substring(0, text.length - 1);
    }

    // Add occasional BMO-isms
    final random = Random();
    if (random.nextDouble() < 0.3) { // 30% chance to add BMO flair
      List<String> bmoExpressions = [
        " Oh!",
        " Yes!",
        " Fun!",
        " Okay!",
        " I like that!"
      ];
      text += bmoExpressions[random.nextInt(bmoExpressions.length)];
    }

    return text;
  }

  // Enhanced BMO settings
  Future<void> setBmoVoice() async {
    await _flutterTts.setSpeechRate(0.52);  // Energetic but clear
    await _flutterTts.setPitch(1.4);        // Higher for friendly tone
    await _flutterTts.setVolume(0.9);       // Slightly lower for softer sound

    // Add some speech characteristics
    if (await _flutterTts.isLanguageAvailable("en-US")) {
      await _flutterTts.setLanguage("en-US");
    }
  }

  // Method for more human-like natural speech
  Future<void> setNaturalHumanVoice() async {
    await _flutterTts.setSpeechRate(0.45);  // Natural speaking pace
    await _flutterTts.setPitch(1.1);        // Closer to natural human pitch
    await _flutterTts.setVolume(1.0);
  }

  // Express different emotions like BMO
  void speakWithEmotion(String text, String emotion) {
    switch (emotion.toLowerCase()) {
      case "excited":
        _flutterTts.setSpeechRate(0.6);
        _flutterTts.setPitch(1.6);
        break;
      case "sad":
        _flutterTts.setSpeechRate(0.4);
        _flutterTts.setPitch(0.9);
        break;
      case "curious":
        _flutterTts.setSpeechRate(0.5);
        _flutterTts.setPitch(1.3);
        break;
      default: // normal/happy (BMO's default)
        _flutterTts.setSpeechRate(0.52);
        _flutterTts.setPitch(1.4);
    }

    speak(text);
  }

  Future<void> setVoice(String voiceName, String locale) async {
    await _flutterTts.setVoice({"name": voiceName, "locale": locale});
  }
}