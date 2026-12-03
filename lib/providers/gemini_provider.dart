import 'package:ai_pet/core/services/gemini_service.dart';
import 'package:flutter/cupertino.dart';

class GeminiProvider extends ChangeNotifier {
  final GeminiService service = GeminiService();

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  String _feeling = "";

  String get feeling => _feeling;

  String _level = "";

  String get level => _level;

  String _reply = "";

  String get reply => _reply;

  Future<void> getGeminiResponse(
    String prompt,
    String voiceInput,
    String textInput,
  ) async {
    try {
      _isLoading = true;
      notifyListeners();

      final data = await service.analyzeInput(prompt, voiceInput, textInput);
      if(data != null) {
        _feeling = data["feeling"] ?? "";
        _level = data["level"] ?? "";
        _reply = data["response"] ?? "";
      }

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = true;
      notifyListeners();
      debugPrint("Error: $e");
    }
  }
}
