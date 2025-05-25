// import 'package:osta_app/data/hostting/api.dart';
// import 'package:dio/dio.dart';

// class ConversationModel {
//   final int id;
//   final DateTime updatedAt;
//   final List<ParticipantModel> participants;

//   ConversationModel({
//     required this.id,
//     required this.updatedAt,
//     required this.participants,
//   });

//   factory ConversationModel.fromJson(Map<String, dynamic> json) {
//     return ConversationModel(
//       id: json['id'] ?? 0,
//       updatedAt: DateTime.parse(json['updated_at'] ?? ''),
//       participants:
//           (json['participants'] as List?)
//               ?.map((e) => ParticipantModel.fromJson(e))
//               .toList() ??
//           [],
//     );
//   }
// }

// class ParticipantModel {
//   final int id;
//   final int conversationId;
//   final int userId;
//   final DateTime updatedAt;
//   final UserModel user;

//   ParticipantModel({
//     required this.id,
//     required this.conversationId,
//     required this.userId,
//     required this.updatedAt,
//     required this.user,
//   });

//   factory ParticipantModel.fromJson(Map<String, dynamic> json) {
//     return ParticipantModel(
//       id: json['id'] ?? 0,
//       conversationId: json['conversation_id'] ?? 0,
//       userId: json['user_id'] ?? 0,
//       updatedAt: DateTime.parse(json['updated_at'] ?? ''),
//       user: UserModel.fromJson(json['user'] ?? {}),
//     );
//   }
// }

// class UserModel {
//   final int id;
//   final String name;
//   final String profileImage;

//   UserModel({required this.id, required this.name, required this.profileImage});

//   factory UserModel.fromJson(Map<String, dynamic> json) {
//     return UserModel(
//       id: json['id'] ?? 0,
//       name: json['name'] ?? '',
//       profileImage: json['profile_image'] ?? '',
//     );
//   }
// }

// class ChatResponseData {
//   final ConversationModel conversation;
//   final UserModel user1;
//   final List<ChatMessage> chatMessages;

//   ChatResponseData({
//     required this.conversation,
//     required this.user1,
//     required this.chatMessages,
//   });

//   factory ChatResponseData.fromJson(Map<String, dynamic> json) {
//     return ChatResponseData(
//       conversation: ConversationModel.fromJson(json['conversation']),
//       user1: UserModel.fromJson(json['user1']),
//       chatMessages:
//           (json['chat_messages'] as List)
//               .map((message) => ChatMessage.fromJson(message))
//               .toList(),
//     );
//   }
// }

// class ChatMessage {
//   final int id;
//   final int conversationId;
//   final int senderId;
//   final String message;
//   final String? image;
//   final DateTime? readAt;
//   final DateTime createdAt;
//   final DateTime updatedAt;

//   ChatMessage({
//     required this.id,
//     required this.conversationId,
//     required this.senderId,
//     required this.message,
//     this.image,
//     this.readAt,
//     required this.createdAt,
//     required this.updatedAt,
//   });

//   factory ChatMessage.fromJson(Map<String, dynamic> json) {
//     return ChatMessage(
//       id: json['id'],
//       conversationId: json['conversation_id'],
//       senderId: json['sender_id'],
//       message: json['message'],
//       image: json['image'],
//       readAt: json['read_at'] != null ? DateTime.parse(json['read_at']) : null,
//       createdAt: DateTime.parse(json['created_at']),
//       updatedAt: DateTime.parse(json['updated_at']),
//     );
//   }
// }

// class ResponseAllChatModel {
//   final bool status;
//   final String message;
//   final List<ConversationModel> data;

//   ResponseAllChatModel({
//     required this.status,
//     required this.message,
//     required this.data,
//   });

//   factory ResponseAllChatModel.fromJson(Map<String, dynamic> json) {
//     return ResponseAllChatModel(
//       status: json['status'] ?? false,
//       message: json['message'] ?? '',
//       data:
//           (json['data'] as List?)
//               ?.map((e) => ConversationModel.fromJson(e))
//               .toList() ??
//           [],
//     );
//   }
// }

// class ResponseChatModel {
//   final bool status;
//   final String message;
//   final ChatResponseData data;

//   ResponseChatModel({
//     required this.status,
//     required this.message,
//     required this.data,
//   });

//   factory ResponseChatModel.fromJson(Map<String, dynamic> json) {
//     return ResponseChatModel(
//       status: json['status'],
//       message: json['message'],
//       data: ChatResponseData.fromJson(json['data']),
//     );
//   }
// }

// class ChatController {
//   static Future<ResponseAllChatModel> getAllChat() async {
//     final response = await Api.dioWithToken.get(Api.getAllConversations);
//     if (response.statusCode == 200) {
//       return ResponseAllChatModel.fromJson(response.data);
//     } else {
//       return ResponseAllChatModel(
//         status: false,
//         message: response.statusMessage.toString(),
//         data: [],
//       );
//     }
//   }

//   static Future<ResponseChatModel> getChat(int conversationId) async {
//     final response = await Api.dioWithToken.post(
//       Api.startConversation(conversationId),
//     );
//     if (response.statusCode == 200) {
//       return ResponseChatModel.fromJson(response.data);
//     } else {
//       return ResponseChatModel(
//         status: false,
//         message: response.statusMessage.toString(),
//         data: ChatResponseData(
//           conversation: ConversationModel(
//             id: 0,
//             updatedAt: DateTime.now(),
//             participants: [],
//           ),
//           user1: UserModel(id: 0, name: '', profileImage: ''),
//           chatMessages: [],
//         ),
//       );
//     }
//   }

//   static Future<ResponseChatModel> sendMessage(
//     int conversationId,
//     String message,
//   ) async {
//     FormData formData = FormData.fromMap({
//       'message': message,
//       'conversation_id': conversationId,
//     });
//     final response = await Api.dioWithToken.post(
//       Api.sendMessage,
//       data: formData,
//     );
//     if (response.statusCode == 200) {
//       return ResponseChatModel.fromJson(response.data);
//     } else {
//       return ResponseChatModel(
//         status: false,
//         message: response.statusMessage.toString(),
//         data: ChatResponseData(
//           conversation: ConversationModel(
//             id: 0,
//             updatedAt: DateTime.now(),
//             participants: [],
//           ),
//           user1: UserModel(id: 0, name: '', profileImage: ''),
//           chatMessages: [],
//         ),
//       );
//     }
//   }
// }
