import 'package:osta_app/data/models/chats/conversation.dart';
import 'package:osta_app/data/models/chats/cubit/chats_cubit.dart';
import 'package:osta_app/screen/Auth/cubit/auth_cubit.dart';
import 'package:osta_app/screen/Auth/login_screen.dart';
import 'package:osta_app/screen/chat/cubit/chat_cubit.dart';
import 'package:osta_app/screen/chat/widget/chat_appbar.dart';
import 'package:osta_app/screen/chat/widget/chat_bubble.dart';
import 'package:osta_app/screen/chat/widget/chat_list_builder.dart';
import 'package:osta_app/screen/chat/widget/sent_message_widget.dart';
import 'package:osta_app/screen/widget/screen_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key, required this.userId, required this.withUserId});
  final int userId;
  final bool withUserId;
  @override
  Widget build(BuildContext context) {
    if (!(BlocProvider.of<AuthCubit>(context).auth ?? false)) {
      return LoginScreen(
        screen: ChatScreen(userId: userId, withUserId: withUserId),
      );
    } else {
      return ScreenApp(
        withoutFloatingButton: true,
        appbar: chatAppbar(context, id: userId),
        body: FutureBuilder(
          future: BlocProvider.of<ChatsCubit>(
            context,
          ).startNewChat(userId, withUserId),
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
            BlocProvider.of<ChatCubit>(context).serverProvederId =
                snapshot.data?.participants
                    .where(
                      (element) =>
                          element.participantType == "App\\Models\\Technician",
                    )
                    .singleOrNull
                    ?.participantId ??
                -1;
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
}
