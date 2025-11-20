import 'package:flutter/material.dart';
import 'package:iti_firebase/features/chat/data/model/chat_message.dart';

class ChatList extends StatelessWidget {
  const ChatList({required this. messages, super.key});
  final List<ChatMessage> messages;
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemBuilder: (context, index) => ListTile(
        title: Text(messages[index].content),
        subtitle: Text(messages[index].date),
      ),
      itemCount: messages.length,
    );
  }
}
