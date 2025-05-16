import 'package:osta_app/data/model/chat_model/chat_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit() : super(ChatInitial());
  ScrollController scrollController = ScrollController();
  List<MessageChat> messageList = [];
  void requestAccept() {}
  void requestRejected() {}
  void sendMudia() {}
  Future<void> getMessage(int id) async {
    var data = await ChatController.getChat(id);
    if (data.status) {
      messageList.clear();
      for (var element in data.data.chatMessages) {
        messageList.add(
          MessageChat(
            isMe: element.senderId != id,
            message: element.message,
            time: element.createdAt,
            isRead: element.readAt == null ? false : true,
          ),
        );
      }
      messageList.sort((b, a) => a.time!.compareTo(b.time!));
      emit(ChatGetMessage());
      scrollController.animateTo(
        duration: Duration(milliseconds: 10),
        curve: Curves.linear,
        scrollController.position.maxScrollExtent,
      );
    }
  }

  Future<void> sendMessage(String text, int id) async {
    var message = MessageChat(isMe: true, message: text);
    messageList.insert(0, message);
    emit(ChatSendMessage());
    var respons = await ChatController.sendMessage(id, text);
    if (respons.status) {
      {
        int index = messageList.indexOf(message);
        messageList[index].time = DateTime.now();
        emit(ChatSendMessage());
      }
    }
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
