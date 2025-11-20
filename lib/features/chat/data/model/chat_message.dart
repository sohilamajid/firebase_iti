class ChatMessage {
  final String id;
  final String senderId;
  final String content;
  final String date;

  ChatMessage({
    required this.id,
    required this.senderId,
    required this.content,
    required this.date,
  });

  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    return ChatMessage(
      id: json['id'],
      senderId: json['senderId'],
      content: json['content'],
      date: json['datetime'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'senderId': senderId,
      'content': content,
      'datetime': date,
    };
  }

  @override
  String toString() {
    return 'ChatMessage{id: $id, senderId: $senderId, content: $content, date: $date}';
  }
}
