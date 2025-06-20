import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:osta_app/data/models/chats/chats_controller.dart';

part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit() : super(ChatInitial());

  List<MessageChat> messageList = [];
  Future<bool> requestAccept(int? id, bool accepted) async {
    Get.back();
    return await ChatsController().acceptOrder(id!, accepted);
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
