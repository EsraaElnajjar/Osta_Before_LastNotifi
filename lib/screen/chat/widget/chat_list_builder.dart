import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/screen/chat/cubit/chat_cubit.dart';
import 'package:osta_app/screen/chat/widget/chat_bubble.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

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
                  BlocProvider.of<ChatCubit>(
                        context,
                      ).messageList[index].time?.add(Duration(days: -1)) ??
                      DateTime.now(),
                );
              } else {
                if (index != 0) {
                  date = DateFormat("yyyy/MM/dd").format(
                    BlocProvider.of<ChatCubit>(
                          context,
                        ).messageList[index - 1].time ??
                        DateTime.now(),
                  );
                } else {
                  date = DateFormat(
                    "yyyy/MM/dd",
                  ).format(DateTime.now().add(Duration(days: -1)));
                }
              }
              if (DateFormat("yyyy/MM/dd").format(
                    BlocProvider.of<ChatCubit>(
                          context,
                        ).messageList[index].time ??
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
                                BlocProvider.of<ChatCubit>(
                                      context,
                                    ).messageList[index].time ??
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
                          BlocProvider.of<ChatCubit>(
                            context,
                          ).messageList[index].isMe,
                      isRead:
                          BlocProvider.of<ChatCubit>(
                            context,
                          ).messageList[index].isRead,
                      message:
                          BlocProvider.of<ChatCubit>(
                            context,
                          ).messageList[index].message,
                      time:
                          BlocProvider.of<ChatCubit>(
                            context,
                          ).messageList[index].time,
                    ),
                  ],
                );
              } else {
                return ChatBubble(
                  isMe:
                      BlocProvider.of<ChatCubit>(
                        context,
                      ).messageList[index].isMe,
                  isRead:
                      BlocProvider.of<ChatCubit>(
                        context,
                      ).messageList[index].isRead,
                  message:
                      BlocProvider.of<ChatCubit>(
                        context,
                      ).messageList[index].message,
                  time:
                      BlocProvider.of<ChatCubit>(
                        context,
                      ).messageList[index].time,
                );
              }
            },
          ),
        );
      },
    );
  }
}
