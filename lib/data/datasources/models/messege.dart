class MessageModel {
  final String text;
  final bool isUser;
  final DateTime dateTime;

  MessageModel({
    required this.text,
    required this.isUser,
    required this.dateTime,
  });

  Map<String, dynamic> toMap() {
    return {
      'text': text,
      'isUser': isUser,
      'dateTime': dateTime,
    };
  }

  factory MessageModel.fromMap(Map<String, dynamic> map) {
    return MessageModel(
      text: map['text'],
      isUser: map['isUser'],
      dateTime: map['dateTime'],
    );
  }

}
