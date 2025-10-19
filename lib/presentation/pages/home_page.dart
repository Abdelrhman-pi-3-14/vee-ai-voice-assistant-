import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/Constants.dart' as constants;
import '../../core/services/speech_to_text.dart';
import '../../core/services/text_to_speech.dart';
import '../../providers/gemini_provider.dart';
import 'app_routes.dart';

/// HomePage: Main interactive screen for the AI assistant.
/// Handles voice input, text chat, and AI response logic.

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final VoiceService _voiceService = VoiceService();
  final SpeechToTextService _speechToTextService = SpeechToTextService();
  final TextEditingController _controller = TextEditingController();

  /// Sends user input to the Gemini API and parses the JSON response.
  /*
  Future<void> testGemini() async {
    try {

      final result = await _gemini.prompt(
        parts: [
          Part.text(constants.prompt + _speechToTextService.words),
          Part.text(constants.prompt + _controller.text),
        ],
      );

      final Map<String, dynamic> data = jsonDecode(result?.output ?? "{}");

      feeling = data["feeling"] ?? "";
      level = data["level"] ?? "";
      reply = data["response"] ?? "";
      debugPrint("Feeling: $feeling");
      debugPrint("Level: $level");
      debugPrint("Reply: $reply");
    } catch (e) {
      debugPrint("Error parsing JSON: $e");
    } finally {
      setState(() => _isLoading = false);
    }
  }
*/

  @override
  Widget build(BuildContext context) {
    final geminiProvider = Provider.of<GeminiProvider>(context, listen: true);
    final theme = Theme.of(context); // Access current theme
    return Scaffold(
      appBar: AppBar(
        title: Image.asset(
          "assets/images/vee_logo.png",
          width: 100,
          height: 100,
        ),
        leading: Builder(
          builder: (ctx) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(ctx).openDrawer(),
          ),
        ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.teal),
              child: Column(
                children: [
                  Image(
                    image: AssetImage('assets/images/ai.png'),
                    width: 100,
                    height: 100,
                  ),
                  Text(
                    'V .E .E',
                    style: TextStyle(
                      color: Colors.yellow,
                      fontSize: 24,
                      fontFamily: 'PixelFont',
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Home'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text('About'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.history),
              title: const Text('History'),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // --- AI Response / Listening Screen Box ---
            Container(
              width: double.infinity,
              alignment: Alignment.topCenter,
              child: Container(
                width: 400,
                height: 400,
                margin: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: const Color(0xFF28EFEF),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFF25AAB9), width: 8),
                ),
                child: Center(
                  child: Text(
                    _speechToTextService.words,
                    style: const TextStyle(fontSize: 24, color: Colors.black),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // --- Input Field + Buttons Section ---
            Container(
              width: 400,
              height: 120,
              padding: const EdgeInsets.all(8),
              margin: const EdgeInsets.symmetric(horizontal: 24),
              decoration: BoxDecoration(
                color: const Color(0xFFB9E5C9),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFF030D0E), width: 4),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    height: 30,
                    child: TextField(
                      controller: _controller,
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 18,
                        overflow: TextOverflow.ellipsis,
                      ),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        fillColor: Color(0xFFB9E5C9),
                        hintText: 'Say something...',
                        hintStyle: TextStyle(color: Colors.black),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      // --- Chat Screen Navigation Button ---
                      ElevatedButton(
                        onPressed: () =>
                            Navigator.pushNamed(context, AppRoutes.chat),
                        style: Theme.of(context).elevatedButtonTheme.style,
                        child: const Icon(
                          Icons.chat_bubble,
                          size: 24,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(width: 8),

                      // --- Send Message to AI Button ---
                      ElevatedButton(
                        onPressed: geminiProvider.isLoading
                            ? null
                            : () async {
                                await geminiProvider.getGeminiResponse(
                                  constants.prompt,
                                  _speechToTextService.words,
                                  _controller.text,
                                );
                                _controller.clear();
                                _voiceService.speakWithEmotion(
                                  geminiProvider.reply,
                                  geminiProvider.feeling,
                                );
                              },
                        style: Theme.of(context).elevatedButtonTheme.style,
                        child: geminiProvider.isLoading
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.black,
                                ),
                              )
                            : const Icon(
                                Icons.send,
                                size: 24,
                                color: Colors.black,
                              ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // --- Voice Input (Microphone) Button ---
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTapDown: (_) async =>
                  await _speechToTextService.startListening(),
              onTapUp: (_) async {
                _speechToTextService.stopListening();
                await geminiProvider.getGeminiResponse(
                  constants.prompt,
                  _speechToTextService.words,
                  _controller.text,
                );
                _voiceService.speakWithEmotion(
                  geminiProvider.reply,
                  geminiProvider.feeling,
                );
              },
              onTapCancel: () async {
                await _speechToTextService.stopListening();
                await geminiProvider.getGeminiResponse(
                  constants.prompt,
                  _speechToTextService.words,
                  _controller.text,
                );
                _voiceService.speakWithEmotion(
                  geminiProvider.reply,
                  geminiProvider.feeling,
                );
              },
              child: Container(
                width: 110,
                height: 110,
                decoration: BoxDecoration(
                  color: const Color(0xFFF6725A),
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFF030D0E), width: 6),
                ),
                alignment: Alignment.center,
                child: Icon(
                  _speechToTextService.isListening ? Icons.mic : Icons.mic_none,
                  size: 56,
                  color: Colors.black,
                ),
              ),
            ),

            const SizedBox(height: 12),
            Text(
              _speechToTextService.speechEnabled
                  ? 'Microphone ready'
                  : 'Microphone not ready',
              style: theme.textTheme.bodyLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Confidence: ${(_speechToTextService.confidence * 100).toStringAsFixed(0)}%',
              style: theme.textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
