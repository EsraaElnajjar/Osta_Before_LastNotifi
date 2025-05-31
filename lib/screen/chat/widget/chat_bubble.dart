import 'package:osta_app/data/models/chats/Conversation.dart';
import 'package:osta_app/data/models/chats/cubit/chats_cubit.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class ChatBubble extends StatelessWidget {
  const ChatBubble({
    super.key,
    required this.chatMessage,
    required this.isMe,
    // required this.message,
    // this.time,
    // this.isRead,
    // this.stateMessage,
  });
  final ChatMessage? chatMessage;
  final bool isMe;
  // final String message;
  // final DateTime? time;
  // final bool? isRead;
  // final String? stateMessage;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 10),
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              color: isMe ? ColorManager.lightGrey : ColorManager.lightPrimary2,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(isMe ? 0 : 10),
                topLeft: Radius.circular(10),
                topRight: Radius.circular(10),
                bottomRight: Radius.circular(isMe ? 10 : 0),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  chatMessage?.message ?? "",
                  overflow: TextOverflow.fade,
                  style: FontManager.s12w400(),
                ),
                BlocBuilder<ChatsCubit, ChatsState>(
                  builder: (context, state) {
                    IconData icon = Icons.access_time;
                    Color color = ColorManager.textHint2;
                    if (chatMessage?.createdAt == null) {
                      icon = Icons.access_time;
                      color = ColorManager.textHint2;
                    } else if (chatMessage?.readAt == null) {
                      icon = Icons.check;
                      color = ColorManager.textHint2;
                    } else {
                      icon = Icons.done_all;
                      color = ColorManager.blue;
                    }
                    if (chatMessage?.state == 'error') {
                      icon = Icons.error;
                      color = ColorManager.red;
                    }
                    return SizedBox(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          chatMessage?.createdAt != null
                              ? Text(
                                DateFormat(
                                  "hh:mm",
                                ).format(chatMessage!.createdAt!),
                                style: FontManager.s11w400(
                                  color: ColorManager.textHint2,
                                ),
                              )
                              : SizedBox(),
                          SizedBox(width: 5),
                          Icon(icon, color: color),
                          // Visibility(
                          //   visible: isRead ?? false,
                          //   child: SvgPicture.asset(ImageManager.read),
                          // ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
