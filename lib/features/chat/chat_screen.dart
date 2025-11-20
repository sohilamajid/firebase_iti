import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iti_firebase/core/common_widgets/app_text_field.dart';
import 'package:iti_firebase/core/utils/context_extension.dart';
import 'package:iti_firebase/features/chat/cubit/chat_cubit.dart';
import 'package:iti_firebase/features/chat/cubit/chat_state.dart';
import 'package:iti_firebase/features/chat/widgets/chat_list.dart';
import 'package:iti_firebase/services/firebase_realtime_chat_service.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocConsumer<ChatCubit, ChatState>(
          builder: (context, state) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                state is ChatLoading
                    ? Center(child: CircularProgressIndicator())
                    : ChatList(
                        messages: FirebaseRealtimeChatService
                            .instance
                            .chatNotifier
                            .value,
                      ),
                Form(
                  key: _formKey,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: AppTextField(
                          label: '',
                          hint: 'Write your message',
                          controller: _messageController,
                        ),
                      ),
                      IconButton(
                        onPressed: () => context.read<ChatCubit>().sentMessage(
                          _messageController.text,
                        ),
                        icon: Icon(Icons.send),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
          listenWhen: (previous, current) =>
              current is ChatMessageSent || current is ChatFailure,
          listener: (context, state) {
            if (state is ChatFailure) {
              context.showSnackBar(
                'Failed to send message: ${state.errorMessage}',
              );
            } else if (state is ChatMessageSent) {
              context.showSnackBar('Message sent successfully');
              _messageController.clear();
            }
          },
        ),
      ),
    );
  }
}

/*
      ValueListenableBuilder<List<ChatMessage>>(
              valueListenable:
                  FirebaseRealtimeChatService.instance.chatNotifier,
              builder: (context, messages, child) {
                return ListView.builder(
                  shrinkWrap: true,
                  itemBuilder: (context, index) => ListTile(
                    title: Text(messages[index].content),
                    subtitle: Text(messages[index].date),
                  ),
                  itemCount: messages.length,
                );
              },
            ),
 */
/*
Auth
Firestore
Realtime Database
Notifications
Local Notifications
 */
