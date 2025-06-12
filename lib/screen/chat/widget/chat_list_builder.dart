import 'package:osta_app/data/models/chats/cubit/chats_cubit.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:osta_app/screen/chat/widget/chat_bubble.dart';

class ChatListBuilder extends StatefulWidget {
  const ChatListBuilder({super.key, required this.userId});
  final int userId;
  @override
  State<ChatListBuilder> createState() => _ChatListBuilderState();
}

class _ChatListBuilderState extends State<ChatListBuilder> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => BlocProvider.of<ChatsCubit>(context).scrollController.jumpTo(
        BlocProvider.of<ChatsCubit>(
          context,
        ).scrollController.position.maxScrollExtent,
      ),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChatsCubit, ChatsState>(
      builder: (context, state) {
        String date = "";
        var chats = BlocProvider.of<ChatsCubit>(context).conversation;
        if (chats == null) {
          return Expanded(child: Center(child: Text('لا يوجد رسائل لعرضها')));
        }
        return Expanded(
          child: ListView.builder(
            reverse: true,
            controller: BlocProvider.of<ChatsCubit>(context).scrollController,
            itemCount: chats.chatMessages.length,
            itemBuilder: (context, index) {
              if (date.isEmpty) {
                date = DateFormat("yyyy/MM/dd").format(chats.createdAt);
              } else {
                if (index != 0) {
                  date = DateFormat("yyyy/MM/dd").format(
                    chats.chatMessages[index - 1].createdAt ?? DateTime.now(),
                  );
                }
              }
              if (DateFormat("yyyy/MM/dd").format(
                    chats.chatMessages[index].createdAt ?? DateTime.now(),
                  ) !=
                  date) {
                return Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: 21,
                          width: 100,
                          decoration: BoxDecoration(
                            color: ColorManager.grey,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Text(
                              DateFormat("yyyy/MM/dd").format(
                                chats.chatMessages[index].createdAt ??
                                    DateTime.now(),
                              ),
                              style: FontManager.s12w400(
                                color: ColorManager.darkGrey,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    ChatBubble(
                      isMe: chats.chatMessages[index].senderId == widget.userId,
                      chatMessage: chats.chatMessages[index],
                    ),
                  ],
                );
              } else {
                return ChatBubble(
                  isMe: chats.chatMessages[index].senderId == widget.userId,
                  chatMessage: chats.chatMessages[index],
                  // stateMessage: chats?.chatMessages[index].state,
                  // isMe: chats?.chatMessages[index].senderId == widget.userId,
                  // isRead: chats?.chatMessages[index].readAt != null,
                  // message: chats?.chatMessages[index].message ?? "",
                  // time: chats?.chatMessages[index].createdAt ?? DateTime.now(),
                );
              }
            },
          ),
        );
      },
    );
  }
}
