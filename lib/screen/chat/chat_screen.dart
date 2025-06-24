import 'package:osta_app/data/models/chats/conversation.dart';
import 'package:osta_app/data/models/chats/cubit/chats_cubit.dart';
import 'package:osta_app/screen/chat/widget/chat_appbar.dart';
import 'package:osta_app/screen/chat/widget/chat_bubble.dart';
import 'package:osta_app/screen/chat/widget/chat_list_builder.dart';
import 'package:osta_app/screen/chat/widget/sent_message_widget.dart';
import 'package:osta_app/screen/widget/screen_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({
    super.key,
    required this.userId,
    required this.userName,
    required this.userImage,
  });
  final int userId;
  final String userName;
  final String userImage;
  @override
  Widget build(BuildContext context) {
    return ScreenApp(
      withoutFloatingButton: true,
      appbar: chatAppbar(
        context,
        userName: userName,
        userImage: userImage,
        id: userId,
      ),
      body: FutureBuilder(
        future: BlocProvider.of<ChatsCubit>(
          context,
        ).startNewChat(userId, false),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Skeletonizer(
              enabled: true,
              child: ListView.builder(
                itemCount: snapshot.data?.messages?.length,
                itemBuilder:
                    (context, index) => Column(
                      children: [
                        ChatBubble(
                          isMe: index % 2 == 0,
                          chatMessage: Message(
                            isSend: 'waiting',
                            senderType: '',
                            id: -1,
                            conversationId: -1,
                            senderId: -1,
                            message: 'test test test',
                            image: null,
                            readAt: null,
                            createdAt: DateTime.now(),
                            updatedAt: DateTime.now(),
                          ),
                        ),
                      ],
                    ),
              ),
            );
          }
          return Column(
            children: [
              ChatListBuilder(userId: userId),
              SentMessageWidget(conversationId: snapshot.data?.id ?? -1),
            ],
          );
        },
      ),
    );
  }
}
