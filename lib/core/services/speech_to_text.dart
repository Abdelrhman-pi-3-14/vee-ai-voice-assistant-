import 'package:speech_to_text/speech_to_text.dart';

class SpeechToTextService {
  final SpeechToText _speechToText = SpeechToText();
  bool _speechEnabled = false;
  bool _isListening = false;
  String _words = "";
  double _confidence = 0.0;

  SpeechToTextService() {
    _initEverything();
  }

  bool get speechEnabled => _speechEnabled;
  bool get isListening => _isListening;
  String get words => _words;
  double get confidence => _confidence;

  Future<void> _initEverything() async {
    await initSpeech();
  }

  Future<void> initSpeech() async {
    try {
      _speechEnabled = await _speechToText.initialize(
        onStatus: (status) => print('Speech status: $status'),
        onError: (error) => print('Speech error: $error'),
      );
      print('Speech initialized: $_speechEnabled');
    } catch (e) {
      print('initSpeech error: $e');
      _speechEnabled = false;
    }
  }

  void _onSpeechResult(result) {
    _words = result.recognizedWords;
    _confidence = result.hasConfidenceRating ? result.confidence : 0.0;
    print("Recognized: $_words | Confidence: $_confidence");
  }

  Future<void> startListening() async {
    if (!_speechEnabled) {
      print('Speech not enabled, trying to init again...');
      await initSpeech();
      if (!_speechEnabled) return;
    }

    try {
      _isListening = true;
      await _speechToText.listen(
        onResult: _onSpeechResult,
        listenMode: ListenMode.dictation,
        partialResults: true,
      );
      print('Started listening...');
    } catch (e) {
      print('startListening error: $e');
    }
  }

  Future<void> stopListening() async {
    if (!_speechEnabled) {
      await initSpeech();
      if (!_speechEnabled) return;
    }

    try {
      await _speechToText.stop();
      _isListening = false;
      print('Stopped listening');
    } catch (e) {
      print('stopListening error: $e');
    }
  }

  void dispose() {
    stopListening();
    _speechToText.cancel();
  }
}
