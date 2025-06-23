import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/models/chats/conversation.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/setting/image_manager.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:osta_app/screen/chat/chat_screen.dart';
import 'package:osta_app/screen/widget/transition_page.dart';

class ChatPersonWidget extends StatelessWidget {
  const ChatPersonWidget({super.key, this.chat, this.type});
  final Conversation? chat;
  final String? type;
  @override
  Widget build(BuildContext context) {
    Participant? user;
    if (type == 'client') {
      user = chat?.participants.singleWhere(
        (element) => element.participantType == 'App\\Models\\Technician',
      );
    } else {
      user = chat?.participants.singleWhere(
        (element) => element.participantType == 'App\\Models\\User',
      );
    }
    return InkWell(
      onTap: () {
        getTo(
          ChatScreen(
            userId: user?.id ?? 0,
            userName: user?.name ?? "",
            userImage: user?.profileImage ?? "",
          ),
        );
      },
      // BlocProvider.of<ServiceProviderCubit>(
      //   context,
      // ).chatWithServiceProveder(
      //   user?.id ?? 0,
      //   user?.name ?? "",
      //   user?.profileImage ?? "",
      // ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 10, left: 10, right: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      backgroundImage: NetworkImage(
                        Api.imagePath +
                            (chat?.participants.last.profileImage ?? ""),
                      ),
                      onBackgroundImageError:
                          (exception, stackTrace) =>
                              AssetImage(ImageManager.personLogo),
                      maxRadius: 25,
                      minRadius: 25,
                    ),
                    SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          chat?.participants.last.name ?? "مستخدم بدون اسم",
                          style: FontManager.s14w400(),
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          chat?.messages?.firstOrNull?.message ?? "",
                          style: FontManager.s12w400(
                            color: ColorManager.textHint2,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      DateFormat('yyyy/MM/dd').format(
                        DateTime.parse(
                          chat?.updatedAt.toString() ??
                              DateTime.now().toString(),
                        ),
                      ),
                    ),
                    Icon(Icons.arrow_forward_ios, size: 15),
                  ],
                ),
              ],
            ),
          ),
          Divider(),
        ],
      ),
    );
  }
}
