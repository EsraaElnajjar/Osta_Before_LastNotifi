import 'package:osta_app/data/models/chats/chats.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/screen/chat/cubit/chat_cubit.dart';
import 'package:osta_app/screen/chat/widget/chat_bubble.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class ChatListBuilder extends StatefulWidget {
  const ChatListBuilder({
    super.key,
    required this.userId,
    required this.conversationData,
  });
  final int userId;
  final ConversationData? conversationData;
  @override
  State<ChatListBuilder> createState() => _ChatListBuilderState();
}

class _ChatListBuilderState extends State<ChatListBuilder> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => BlocProvider.of<ChatCubit>(context).scrollController.jumpTo(
        BlocProvider.of<ChatCubit>(
          context,
        ).scrollController.position.maxScrollExtent,
      ),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChatCubit, ChatState>(
      builder: (context, state) {
        String date = "";
        return Expanded(
          child: ListView.builder(
            reverse: true,
            controller: BlocProvider.of<ChatCubit>(context).scrollController,
            itemCount: BlocProvider.of<ChatCubit>(context).messageList.length,
            itemBuilder: (context, index) {
              if (date.isEmpty) {
                date = DateFormat("yyyy/MM/dd").format(
                  DateTime.tryParse(
                        widget
                                .conversationData
                                ?.chatMessages[index]
                                .createdAt ??
                            "",
                      ) ??
                      DateTime.now(),
                );
              } else {
                if (index != 0) {
                  date = DateFormat("yyyy/MM/dd").format(
                    DateTime.tryParse(
                          widget
                                  .conversationData
                                  ?.chatMessages[index - 1]
                                  .createdAt ??
                              "",
                        ) ??
                        DateTime.now(),
                  );
                }
                // else {
                //   date = DateFormat(
                //     "yyyy/MM/dd",
                //   ).format(DateTime.now().add(Duration(days: -1)));
                // }
              }
              if (DateFormat("yyyy/MM/dd").format(
                    DateTime.tryParse(
                          widget
                                  .conversationData
                                  ?.chatMessages[index]
                                  .createdAt ??
                              "",
                        ) ??
                        DateTime.now(),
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
                                DateTime.tryParse(
                                      widget
                                              .conversationData
                                              ?.chatMessages[index]
                                              .createdAt ??
                                          "",
                                    ) ??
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
                      isMe:
                          widget
                              .conversationData
                              ?.chatMessages[index]
                              .senderId ==
                          widget.userId,
                      isRead:
                          widget.conversationData?.chatMessages[index].readAt !=
                          null,
                      message:
                          widget
                              .conversationData
                              ?.chatMessages[index]
                              .message ??
                          "",
                      time:
                          DateTime.tryParse(
                            widget
                                    .conversationData
                                    ?.chatMessages[index]
                                    .createdAt ??
                                "",
                          ) ??
                          DateTime.now(),
                    ),
                  ],
                );
              } else {
                return ChatBubble(
                  isMe:
                      widget.conversationData?.chatMessages[index].senderId ==
                      widget.userId,
                  isRead:
                      widget.conversationData?.chatMessages[index].readAt !=
                      null,
                  message:
                      widget.conversationData?.chatMessages[index].message ??
                      "",
                  time:
                      DateTime.tryParse(
                        widget
                                .conversationData
                                ?.chatMessages[index]
                                .createdAt ??
                            "",
                      ) ??
                      DateTime.now(),
                );
              }
            },
          ),
        );
      },
    );
  }
}
