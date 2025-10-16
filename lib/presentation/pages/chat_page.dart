import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'chat_card.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {

  final TextEditingController _controller = TextEditingController();
  final List<Map<String, dynamic>> messages = [];

  void _sendMessage() {
    if (_controller.text
        .trim()
        .isEmpty)
      return;

    setState(() {
      messages.add({
        "text": _controller.text,
        "isUser": true,
      });
      _controller.clear();
    });
  }


  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text("Chat"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
          children: [
            Expanded(child: ListView.builder(
              reverse: true,
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final message = messages[messages.length - index - 1];
                return ChatCard(
                  text: message["text"],
                  isUser: message["isUser"],
                );
              },
            )
            ),
            Container(
              child: TextField(
                controller: _controller,
                onSubmitted: (value) {
                  _sendMessage();
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  hintText: "Send a message...",
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.send),
                    onPressed: _sendMessage,
                  ),
                ),
              ),
            )
          ]
      ),
    );
  }
}
