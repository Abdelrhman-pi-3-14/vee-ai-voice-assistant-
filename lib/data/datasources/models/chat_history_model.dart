import 'messege.dart';

class HistoryModel {
  final String id;
  final String name;
  final String lastMessage;
  final DateTime lastMessageTime;
  final List<MessageModel> messages;

  HistoryModel({
    required this.id,
    required this.name,
    required this.lastMessage,
    required this.lastMessageTime,
    required this.messages,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'lastMessage': lastMessage,
      'lastMessageTime': lastMessageTime,
      'messages': messages,
    };
  }

  factory HistoryModel.fromMap(Map<String, dynamic> map) {
    return HistoryModel(
      id: map['id'],
      name: map['name'],
      lastMessage: map['lastMessage'],
      lastMessageTime: map['lastMessageTime'],
      messages: map['messages'],
    );
  }

}