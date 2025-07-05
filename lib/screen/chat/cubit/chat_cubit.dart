import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:osta_app/data/models/chats/chats_controller.dart';

part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit() : super(ChatInitial());
  List<MessageChat> messageList = [];
  int serverProvederId = -1;
  Future<bool> requestAccept(int? id, bool accepted) async {
    return await ChatsController().acceptOrder(id!, accepted);
  }

  Future<bool> addOffer(int? id) async {
    Get.back();
    return await ChatsController().addOffer(id!);
  }

  void showImage(String url) {
    Get.dialog(
      Dialog.fullscreen(
        backgroundColor: Color(0x22000000),
        child: CachedNetworkImage(
          imageUrl: url,
          fit: BoxFit.contain,
          errorWidget: (context, url, error) => Icon(Icons.error),
        ),
      ),
    );
  }
}

class MessageChat {
  late bool isMe;
  late String message;
  late DateTime? time;
  late bool? isRead;
  MessageChat({
    required this.isMe,
    required this.message,
    this.time,
    this.isRead,
  });
}
