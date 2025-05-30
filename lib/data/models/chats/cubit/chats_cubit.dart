import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:osta_app/data/models/chats/chats.dart';
import 'package:osta_app/data/models/chats/chats_controller.dart';

part 'chats_state.dart';

class ChatsCubit extends Cubit<ChatsState> {
  ChatsCubit() : super(ChatsInitial());
  Future<List<ConversationData>?> getMyChats() async {
    return ChatsController().getMyChats();
  }

  Future<ConversationData?> startNewChat(int id) async {
    return ChatsController().startConversation(id, true);
  }
}
