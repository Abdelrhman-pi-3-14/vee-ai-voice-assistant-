// presentation/pages/home_page.dart
// ignore_for_file: unnecessary_brace_in_string_interps

import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final SpeechToText _speechToText = SpeechToText();
  final TextEditingController _controller = TextEditingController();
  bool _speechEnabled = false;
  String _words = "";
  double _confidence = 0.0;
  String _userInput = "";

  @override
  void initState() {
    super.initState();
    _initEverything();
  }

  Future<void> _initEverything() async {
    await initSpeech();
  }

  Future<void> initSpeech() async {
    try {
      _speechEnabled = await _speechToText.initialize(
        onStatus: (status) => print('Speech status: $status'),
        onError: (error) => print('Speech error: $error'),
      );
      setState(() {});
      print('Speech initialized: $_speechEnabled');
    } catch (e) {
      print('initSpeech error: $e');
      _speechEnabled = false;
      setState(() {});
    }
  }

  void onSpeechResult(result) {
    setState(() {
      _words = result.recognizedWords;
      _confidence = result.confidence ?? 0.0;
    });
    print("Recognized: $_words | Confidence: $_confidence");
  }

  Future<void> startListening() async {
    if (!_speechEnabled) {
      print('Speech not enabled, trying to init again...');
      await initSpeech();
      if (!_speechEnabled) return;
    }

    try {
      await _speechToText.listen(onResult: onSpeechResult);
      print('Started listening...');
      print('what the user says : ${_words}');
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
      await _speechToText.listen();
      onResult:
      onSpeechResult;
      ListenMode:
      ListenMode.dictation;
      partialResults:true;
      print('Stopped listening');
    } catch (e) {
      print('stopListening error: $e');
    }
  }

  @override
  void dispose() {
    stopListening();
    _speechToText.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 23, 122, 106),
      appBar: AppBar(
        title: const Text("AI Pet"),
        backgroundColor: Colors.teal,
        leading: Builder(
          builder: (ctx) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(ctx).openDrawer(),
          ),
        ),
      ),
      drawer: Drawer(
        backgroundColor: Colors.white,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.teal),
              child: Text(
                'Menu',
                style: TextStyle(color: Colors.white, fontSize: 24),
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
              leading: const Icon(Icons.settings),
              title: const Text('settings'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.email),
              title: const Text('Contact Us'),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              alignment: Alignment.topCenter,
              child: Container(
                width: 400,
                height: 400,
                margin: const EdgeInsets.only(top: 24, left: 24, right: 24),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 40, 239, 239),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: const Color.fromARGB(255, 37, 170, 185),
                    width: 8,
                  ),
                ),
                child: Center(
                  child: Text(
                    _words,
                    style: const TextStyle(fontSize: 24, color: Colors.black),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),
            Container(
              width: 400,
              height: 100,
              padding: const EdgeInsets.all(8),
              margin: const EdgeInsets.symmetric(horizontal: 24),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 185, 229, 201),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color.fromARGB(255, 3, 13, 14),
                  width: 4,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Say something...',
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 12,
                        ),
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      ElevatedButton(
                        onPressed: () => print('Button 1'),
                        style: ElevatedButton.styleFrom(
                          elevation: 5,
                          fixedSize: const Size(40, 30),
                          backgroundColor: const Color.fromARGB(
                            255,
                            8,
                            187,
                            246,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(12),
                              bottomRight: Radius.circular(12),
                              bottomLeft: Radius.circular(30),
                              topLeft: Radius.circular(30),
                            ),
                            side: const BorderSide(
                              color: Color.fromARGB(255, 3, 13, 14),
                              width: 4,
                            ),
                          ),
                        ),
                        child: const Icon(
                          Icons.attach_file,
                          size: 24,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () => _controller.clear(),
                        style: ElevatedButton.styleFrom(
                          elevation: 5,
                          fixedSize: const Size(40, 30),
                          backgroundColor: const Color.fromARGB(
                            255,
                            8,
                            187,
                            246,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(30),
                              bottomRight: Radius.circular(30),
                              bottomLeft: Radius.circular(12),
                              topLeft: Radius.circular(12),
                            ),
                            side: const BorderSide(
                              color: Color.fromARGB(255, 3, 13, 14),
                              width: 4,
                            ),
                          ),
                        ),
                        child: const Icon(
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

            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTapDown: (_) async => startListening(),
              onTapUp: (_) async => await stopListening(),
              onTapCancel: () async => await stopListening(),
              child: Container(
                width: 110,
                height: 110,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 246, 114, 90),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color.fromARGB(255, 3, 13, 14),
                    width: 6,
                  ),
                ),
                alignment: Alignment.center,
                child: Icon(
                  _speechToText.isListening ? Icons.mic : Icons.mic_none,
                  size: 56,
                  color: Colors.black,
                ),
              ),
            ),

            const SizedBox(height: 12),

            Text(
              _speechEnabled ? 'Microphone ready' : 'Microphone not ready',
              style: const TextStyle(color: Colors.white),
            ),

            const SizedBox(height: 8),

            Text(
              'Confidence: ${(_confidence * 100).toStringAsFixed(0)}%',
              style: const TextStyle(color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }
}
