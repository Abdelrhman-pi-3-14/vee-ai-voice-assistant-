import 'package:flutter/cupertino.dart';

import '../data/datasources/models/messege.dart';

class ChatProvider extends ChangeNotifier {
  final List<MessageModel> _messages = [];

  List<MessageModel> get messages => _messages;

  void addMessageText(String text, bool isUser) {
    _messages.add(
      MessageModel(text: text, isUser: isUser, dateTime: DateTime.now()),
    );
    notifyListeners();
  }



  void clearMessages() {
    _messages.clear();
    notifyListeners();
  }

  void removeMessage(int index) {
    _messages.removeAt(index);
    notifyListeners();
  }

  void updateMessage(int index, MessageModel message) {
    _messages[index] = message;
    notifyListeners();
  }

  List<MessageModel> getMessages() {
    return _messages;
  }
}
