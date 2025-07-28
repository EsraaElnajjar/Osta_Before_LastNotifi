import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/models/chats/conversation.dart';
import 'package:osta_app/data/models/chats/cubit/chats_cubit.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:osta_app/screen/chat/cubit/chat_cubit.dart';
import 'dart:ui' as dir;

class ChatBubble extends StatelessWidget {
  const ChatBubble({super.key, required this.chatMessage, required this.isMe});
  final Message? chatMessage;
  final bool isMe;
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: isMe ? dir.TextDirection.ltr : dir.TextDirection.rtl,
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 10),
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color:
                    isMe ? ColorManager.lightGrey : ColorManager.lightPrimary2,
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
                  // Visibility(
                  //   visible: chatMessage?.image != null,
                  //   child: InkWell(
                  //     onTap:
                  //         () => BlocProvider.of<ChatCubit>(context).showImage(
                  //           Api.imagePath + (chatMessage?.image ?? ""),
                  //         ),
                  //     child: CachedNetworkImage(
                  //       imageUrl: Api.imagePath + (chatMessage?.image ?? ""),
                  //       //height: 100,
                  //       width: MediaQuery.sizeOf(context).width - 125,
                  //       fit: BoxFit.contain,
                  //       errorWidget: (context, url, error) => Icon(Icons.error),
                  //     ),
                  //   ),
                  // ),
                  // Visibility(
                  //   visible: chatMessage?.image != null,
                  //   child: InkWell(
                  //     onTap: () {
                  //       BlocProvider.of<ChatCubit>(context).showImage(
                  //         chatMessage!.image!.startsWith("/data/")
                  //             ? chatMessage!.image!
                  //             : Api.imagePath + chatMessage!.image!,
                  //       );
                  //     },
                  //     child: chatMessage!.image!.startsWith("/data/")
                  //         ? Image.file(
                  //       File(chatMessage!.image!),
                  //       width: MediaQuery.sizeOf(context).width - 125,
                  //       fit: BoxFit.cover,
                  //     )
                  //         : CachedNetworkImage(
                  //       imageUrl: Api.imagePath + chatMessage!.image!,
                  //       width: MediaQuery.sizeOf(context).width - 125,
                  //       fit: BoxFit.cover,
                  //       placeholder: (context, url) => Center(child: CircularProgressIndicator()),
                  //       errorWidget: (context, url, error) => Icon(Icons.error),
                  //     ),
                  //   ),
                  // ),
                  // Visibility(
                  //   visible: chatMessage?.image == null,
                  //   child: SizedBox(
                  //     width: MediaQuery.sizeOf(context).width - 120,
                  //     child: Text(
                  //       chatMessage?.message ?? "",
                  //       overflow: TextOverflow.fade,
                  //       style: FontManager.s12w400(),
                  //     ),
                  //   ),
                  // ),
                  (chatMessage?.image != null && chatMessage!.image!.isNotEmpty)
                      ? InkWell(
                    onTap: () {
                      final imageUrl = chatMessage!.image!.startsWith("/data/")
                          ? chatMessage!.image!
                          : Api.imagePath + chatMessage!.image!;
                      BlocProvider.of<ChatCubit>(context).showImage(imageUrl);
                    },
                    child: chatMessage!.image!.startsWith("/data/")
                        ? Image.file(
                      File(chatMessage!.image!),
                      width: MediaQuery.sizeOf(context).width - 125,
                      fit: BoxFit.cover,
                    )
                        : CachedNetworkImage(
                      imageUrl: Api.imagePath + chatMessage!.image!,
                      width: MediaQuery.sizeOf(context).width - 125,
                      fit: BoxFit.cover,
                      placeholder: (context, url) =>
                          Center(child: CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(ColorManager.primary),
                          )),
                      errorWidget: (context, url, error) => Icon(Icons.error),
                    ),
                  )
                      : SizedBox(
                    width: MediaQuery.sizeOf(context).width - 120,
                    child: Text(
                      chatMessage?.message ?? "",
                      overflow: TextOverflow.fade,
                      style: FontManager.s12w400(),
                    ),
                  ),
                  BlocBuilder<ChatsCubit, ChatsState>(
                    builder: (context, state) {
                      IconData icon = Icons.access_time;
                      Color color = ColorManager.textHint2;
                      if (chatMessage?.isSend == 'waiting') {
                        icon = Icons.access_time;
                        color = ColorManager.textHint2;
                      } else if (chatMessage?.readAt == null) {
                        icon = Icons.check;
                        color = ColorManager.textHint2;
                      } else {
                        icon = Icons.done_all;
                        color = ColorManager.blue;
                      }
                      if (chatMessage?.isSend == 'error') {
                        icon = Icons.error;
                        color = ColorManager.red;
                      }
                      return SizedBox(
                        width: MediaQuery.sizeOf(context).width - 120,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            chatMessage?.createdAt != null
                                ? Text(
                        DateFormat("hh:mm").format(
                            chatMessage!.createdAt.add(Duration(hours: 3))
                        ),
                        style: FontManager.s11w400(
                                    color: ColorManager.textHint2,
                                  ),
                                )
                                : SizedBox(),
                            SizedBox(width: 5),
                            Visibility(
                              visible: isMe,
                              child: Icon(icon, color: color),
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
      ),
    );
  }
}
