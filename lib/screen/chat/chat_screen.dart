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
      appbar: chatAppbar(context, userName: userName, userImage: userImage),
      body: FutureBuilder(
        future: BlocProvider.of<ChatsCubit>(context).startNewChat(userId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Skeletonizer(
              enabled: true,
              child: ListView.builder(
                itemCount: 10,
                itemBuilder:
                    (context, index) => Column(
                      children: [
                        ChatBubble(
                          isMe: index % 2 == 0,
                          isRead: false,
                          message: 'safdghhdasdsfgnadsfdghnggfd',
                          time: DateTime.now(),
                        ),
                      ],
                    ),
              ),
            );
          }
          return Column(
            children: [
              ChatListBuilder(userId: userId, conversationData: snapshot.data),
              SentMessageWidget(userId: userId),
            ],
          );
        },
      ),
    );
  }
}
