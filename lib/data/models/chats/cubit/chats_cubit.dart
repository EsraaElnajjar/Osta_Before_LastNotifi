import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:osta_app/data/models/chats/conversation.dart';
import 'package:osta_app/data/models/chats/chats_controller.dart';
import 'package:osta_app/screen/widget/progress_dialog.dart';

part 'chats_state.dart';

class ChatsCubit extends Cubit<ChatsState> {
  ChatsCubit() : super(ChatsInitial());
  Conversation? conversation;
  int messageInvChat = 0;
  ScrollController scrollController = ScrollController();
  int? hasOrder;
  int? orderId;
  XFile? image;
  String? chatImage;
  String? chatName;
  Future<List<Conversation>?> getMyChats(BuildContext context) async {
    return ChatsController().getMyChats(context);
  }

  Future<bool> acceptOffer(int id, bool accepted) async {
    progressDialog();
    var b = await ChatsController().acceptOrder(id, accepted);
    if (b) {
      hasOrder = null;
      orderId = null;
      emit(SendMessageError());
      return true;
    }
    return false;
  }

  void uplodeImage(int id) async {
    var packing = ImagePicker();
    image = await packing.pickImage(source: ImageSource.camera);
    sendMessage(id, "", image);
  }

  Future<Conversation?> startNewChat(int id, bool withUserId) async {
    chatImage = chatName = null;
    hasOrder = 0;
    orderId = null;
    conversation = await ChatsController().startConversation(id, withUserId);
    hasOrder = conversation?.hasOrder;
    orderId = conversation?.orderId;
    var storage = GetStorage();
    var type = storage.read('type');
    Participant? part;
    if (type == 'client') {
      part =
          conversation?.participants
              .where(
                (element) =>
                    element.participantType == "App\\Models\\Technician",
              )
              .singleOrNull;
    } else {
      part =
          conversation?.participants
              .where(
                (element) => element.participantType == "App\\Models\\User",
              )
              .singleOrNull;
    }
    chatName = part?.name ?? "لا يوجد اسم للمستخدم";
    chatImage = part?.profileImage ?? "";
    emit(SendMessageDone());
    return conversation;
  }

  // Future<Message?> sendMessage(int id, String text, XFile? file) async {
  //   var ch = Message(
  //     id: messageInvChat - 1,
  //     conversationId: id,
  //     senderId: -1,
  //     message: text,
  //     createdAt: DateTime.now(),
  //     updatedAt: DateTime.now(),
  //     senderType: '',
  //     isSend: 'waiting',
  //     image: file?.path,
  //   );
  //   conversation!.messages?.add(ch);
  //   emit(SendMessageWait());
  //   Message? chat = await ChatsController().sendMessage(id, text, file);
  //   if (conversation != null && chat != null) {
  //     conversation!.messages?.remove(ch);
  //     conversation!.messages?.add(chat);
  //     image = null;
  //     emit(SendMessageDone());
  //   } else {
  //     conversation!.messages?.remove(ch);
  //     ch.isSend = 'error';
  //     conversation!.messages?.add(ch);
  //     emit(SendMessageError());
  //   }
  //   return chat;
  // }
  // Future<Message?> sendMessage(int id, String text, XFile? file) async {
  //   var ch = Message(
  //     id: messageInvChat - 1,
  //     conversationId: id,
  //     senderId: -1,
  //     message: text,
  //     createdAt: DateTime.now(),
  //     updatedAt: DateTime.now(),
  //     senderType: '',
  //     isSend: 'waiting',
  //     image: file?.path,
  //   );
  //   conversation!.messages?.add(ch);
  //   emit(SendMessageWait());
  //
  //   Message? chat = await ChatsController().sendMessage(id, text, file);
  //
  //   if (conversation != null && chat != null) {
  //     conversation!.messages?.remove(ch);
  //     conversation!.messages?.add(chat);
  //     emit(SendMessageDone());
  //   } else {
  //     conversation!.messages?.remove(ch);
  //     ch.isSend = 'error';
  //     conversation!.messages?.add(ch);
  //     emit(SendMessageError());
  //   }
  //
  //   image = null; // ✅ امسحي الصورة بعد أي محاولة إرسال
  //   return chat;
  // }
  Future<Message?> sendMessage(int id, String text, XFile? file) async {
    emit(SendMessageWait());

    Message? chat = await ChatsController().sendMessage(id, text, file);

    if (conversation != null && chat != null) {
      conversation!.messages?.add(chat); // فقط أضف الرسالة اللي رجعت من السيرفر
      emit(SendMessageDone());
    } else {
      var ch = Message(
        id: messageInvChat - 1,
        conversationId: id,
        senderId: -1,
        message: text,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        senderType: '',
        isSend: 'error',
        image: file?.path,
      );
      conversation!.messages?.add(ch);
      emit(SendMessageError());
    }

    image = null;
    return chat;
  }


  void changeHasOrder(int value) {
    hasOrder = value;
    emit(SendMessageDone());
  }

  Future<void> sendImageMessage(int conversationId) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      image = pickedFile;
      await sendMessage(conversationId, "", image);
    }
  }



}
