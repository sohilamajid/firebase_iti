import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/cupertino.dart';
import 'package:iti_firebase/features/chat/data/model/chat_message.dart';

class FirebaseRealtimeChatService {
  FirebaseRealtimeChatService._();

  ValueNotifier<List<ChatMessage>> chatNotifier = ValueNotifier([]);
  static final FirebaseRealtimeChatService instance =
      FirebaseRealtimeChatService._();

  final DatabaseReference _reference = FirebaseDatabase.instance.ref();

  //insert
  Future<void> insertMessage(ChatMessage message) async {
    try {
      await _reference
          .child('messages')
          .child(message.senderId)
          .child(message.id)
          .set(message.toJson());
    } on FirebaseException catch (e) {
      rethrow;
    }
  }

  //read
  Future<void> readMessages() async {
    try {
      _reference.child('messages').child(FirebaseAuth.instance.currentUser!.uid).onValue.listen((
        DatabaseEvent event,
      ) {
        Map<String, dynamic> messageMap = Map.from(
          event.snapshot.value as Map<Object?, Object?>,
        );
        List<ChatMessage> chatMessages = messageMap.values
            .map(
              (e) => ChatMessage.fromJson(Map.from(e as Map<Object?, Object?>)),
            )
            .toList();
        chatNotifier.value = chatMessages;
      });
    } on FirebaseException catch (e) {
      rethrow;
    }
  }
}
