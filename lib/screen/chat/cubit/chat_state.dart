part of 'chat_cubit.dart';

@immutable
sealed class ChatState {}

final class ChatInitial extends ChatState {}

final class ChatSendMessage extends ChatState {}

final class ChatGetMessage extends ChatState {}
