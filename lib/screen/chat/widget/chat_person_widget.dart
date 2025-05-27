import 'package:osta_app/data/models/chats/chats.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/setting/image_manager.dart';
import 'package:osta_app/screen/service_provider_screen/cubit/service_provider_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class ChatPersonWidget extends StatelessWidget {
  const ChatPersonWidget({super.key, this.chat});
  final ConversationData? chat;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:
          () => BlocProvider.of<ServiceProviderCubit>(
            context,
          ).chatWithServiceProveder(
            chat?.user1.id ?? 0,
            chat?.user1.name ?? "",
            chat?.user1.profileImage ?? "",
          ),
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
                        chat?.user1.profileImage ?? "",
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
                          chat?.user1.name ?? "",
                          style: FontManager.s14w400(),
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          chat?.chatMessages.last.message ?? "",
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
                          chat?.conversation.updatedAt.toString() ??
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
