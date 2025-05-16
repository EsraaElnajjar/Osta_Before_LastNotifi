import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/setting/image_manager.dart';
import 'package:osta_app/screen/chat/cubit/chat_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

class ChatBubble extends StatelessWidget {
  const ChatBubble({
    super.key,
    required this.isMe,
    required this.message,
    this.time,
    this.isRead,
  });
  final bool isMe;
  final String message;
  final DateTime? time;
  final bool? isRead;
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
                  message,
                  overflow: TextOverflow.fade,
                  style: FontManager.s12w400(),
                ),
                BlocBuilder<ChatCubit, ChatState>(
                  builder: (context, state) {
                    return SizedBox(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          time != null
                              ? Text(
                                DateFormat("hh:mm").format(time!),
                                style: FontManager.s11w400(
                                  color: ColorManager.textHint2,
                                ),
                              )
                              : Icon(Icons.av_timer_outlined, size: 12),
                          SizedBox(width: 5),
                          Visibility(
                            visible: isRead ?? false,
                            child: SvgPicture.asset(ImageManager.read),
                          ),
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
