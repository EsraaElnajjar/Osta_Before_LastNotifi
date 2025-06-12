import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:osta_app/data/models/chats/Conversation.dart';
import 'package:osta_app/data/models/chats/chats.dart' as response_data;
import 'package:osta_app/data/models/chats/chats_controller.dart';

part 'chats_state.dart';

class ChatsCubit extends Cubit<ChatsState> {
  ChatsCubit() : super(ChatsInitial());
  Conversation? conversation;
  int messageInvChat = 0;
  ScrollController scrollController = ScrollController();
  Future<response_data.ResponseData?> getMyChats() async {
    return ChatsController().getMyChats();
  }

  Future<Conversation?> startNewChat(int id, bool withUserId) async {
    conversation = await ChatsController().startConversation(id, withUserId);
    emit(SendMessageDone());
    return conversation;
  }

  Future<ChatMessage?> sendMessage(int id, String text) async {
    var ch = ChatMessage(
      id: messageInvChat - 1,
      conversationId: id,
      senderId: -1,
      message: text,
      image: "",
      readAt: null,
      createdAt: null,
      updatedAt: null,
      state: 'wait',
    );
    conversation!.chatMessages.add(ch);
    emit(SendMessageWait());
    ChatMessage? chat = await ChatsController().sendMessage(id, text);
    if (conversation != null && chat != null) {
      conversation!.chatMessages.remove(ch);
      conversation!.chatMessages.add(chat);
      emit(SendMessageDone());
    } else {
      conversation!.chatMessages.remove(ch);
      ch.state = 'error';
      conversation!.chatMessages.add(ch);
      emit(SendMessageError());
    }
    return chat;
  }
}
