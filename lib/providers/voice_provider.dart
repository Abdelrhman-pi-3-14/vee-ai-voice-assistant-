import 'package:ai_pet/core/services/text_to_speech.dart';
import 'package:flutter/cupertino.dart';
import 'package:speech_to_text/speech_to_text.dart';

class VoiceProvider extends ChangeNotifier {
  final SpeechToText _speechToText = SpeechToText();
  final VoiceService _voiceService = VoiceService();

  bool _isListening = false;
  bool _isSpeaking = false;
  String _recognizedText = '';

  bool get isListening => _isListening;

  bool get isSpeaking => _isSpeaking;

  String get recognizedText => _recognizedText;

  Future<void> initVoice() async {
    await _speechToText.initialize();
    await _voiceService.setBmoVoice();
    notifyListeners();
  }

  Future<void> listen() async {
    if (!_isListening) {
      _isListening = true;
      notifyListeners();
    }
    await _speechToText.listen(
      onResult: (result) {
        _recognizedText = result.recognizedWords;
        notifyListeners();
      },
    );
  }

  Future<void> stopListening() async {
    if (!_isListening) return;
    await _speechToText.stop();
    _isListening = false;
    notifyListeners();
  }

  Future<void> speak(String text) async {
    if (!_isSpeaking) {
      _isSpeaking = true;
      notifyListeners();
    }
    _voiceService.speak(text);
    _isSpeaking = false;
    notifyListeners();
  }
}
