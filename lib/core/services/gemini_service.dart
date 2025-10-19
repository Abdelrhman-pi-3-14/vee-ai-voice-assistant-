import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter_gemini/flutter_gemini.dart';

class GeminiService {

  final Gemini _gemini = Gemini.instance;

  Future<Map<String,dynamic>> analyzeInput(
      String prompt,
      String voiceInput ,
      String textInput,
      ) async {
    try {
       final result = await _gemini.prompt(
         parts: [
           Part.text(prompt + voiceInput),
           Part.text(prompt + textInput),
         ],
       );

       if(result?.output == null) {
         throw Exception("Gemini result is null");
       }

       final Map<String, dynamic> data = jsonDecode(result?.output ?? "{}");
       debugPrint("Gemini result: $data");
       return data;
    } catch (e) {
      debugPrint('Error in GeminiService: $e');
      rethrow;
    }

  }

}