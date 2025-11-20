import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iti_firebase/features/chat/cubit/chat_state.dart';
import 'package:iti_firebase/features/chat/data/model/chat_message.dart';
import 'package:iti_firebase/services/firebase_auth_service.dart';
import 'package:iti_firebase/services/firebase_realtime_chat_service.dart';
import 'package:uuid/uuid.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit() : super(ChatInitial());

  Future<void> sentMessage(String message) async {
    emit(ChatLoading());
    try {
      await FirebaseRealtimeChatService.instance.insertMessage(
        ChatMessage(
          id: Uuid().v4(),
          senderId: FirebaseAuthService.instance.getCurrentUser()!.uid,
          content: message,
          date: DateTime.now().toIso8601String(),
        ),
      );
      emit(ChatMessageSent());
    } on FirebaseException catch (e) {
      emit(ChatFailure(e.message ?? 'Failed to send message'));
    }
  }
  Future<void> loadMessages() async {
    emit(ChatLoading());
    try {
      await FirebaseRealtimeChatService.instance.readMessages();
      emit(ChatMessageReceived());
    } on FirebaseException catch (e) {
      emit(ChatFailure(e.message ?? 'Failed to load messages'));
    }
  }
}
