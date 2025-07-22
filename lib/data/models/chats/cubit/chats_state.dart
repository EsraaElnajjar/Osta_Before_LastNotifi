part of 'chats_cubit.dart';

@immutable
sealed class ChatsState {}

final class ChatsInitial extends ChatsState {}

final class SendMessageWait extends ChatsState {}

final class SendMessageDone extends ChatsState {}

final class SendMessageError extends ChatsState {}


