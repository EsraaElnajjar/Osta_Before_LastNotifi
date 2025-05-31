// class Conversation {
//   final int id;
//   final String createdAt;
//   final String updatedAt;
//   final List<Participant> participants;

//   Conversation({
//     required this.id,
//     required this.createdAt,
//     required this.updatedAt,
//     required this.participants,
//   });

//   factory Conversation.fromJson(Map<String, dynamic> json) {
//     return Conversation(
//       id: json['id'],
//       createdAt: json['created_at'],
//       updatedAt: json['updated_at'],
//       participants:
//           (json['participants'] as List)
//               .map((e) => Participant.fromJson(e))
//               .toList(),
//     );
//   }
// }

// class Participant {
//   final int id;
//   final int conversationId;
//   final int userId;
//   final int deleted;
//   final String createdAt;
//   final String updatedAt;
//   final User user;

//   Participant({
//     required this.id,
//     required this.conversationId,
//     required this.userId,
//     required this.deleted,
//     required this.createdAt,
//     required this.updatedAt,
//     required this.user,
//   });

//   factory Participant.fromJson(Map<String, dynamic> json) {
//     return Participant(
//       id: json['id'],
//       conversationId: json['conversation_id'],
//       userId: json['user_id'],
//       deleted: json['deleted'],
//       createdAt: json['created_at'],
//       updatedAt: json['updated_at'],
//       user: User.fromJson(json['user']),
//     );
//   }
// }

// class User {
//   final int id;
//   final String name;
//   final String email;
//   final String phone;
//   final String profileImage;
//   final String role;
//   final String? firebaseKey;
//   final String? otpKey;
//   final int deleted;
//   final String? emailVerifiedAt;
//   final String createdAt;
//   final String updatedAt;

//   User({
//     required this.id,
//     required this.name,
//     required this.email,
//     required this.phone,
//     required this.profileImage,
//     required this.role,
//     this.firebaseKey,
//     this.otpKey,
//     required this.deleted,
//     this.emailVerifiedAt,
//     required this.createdAt,
//     required this.updatedAt,
//   });

//   factory User.fromJson(Map<String, dynamic> json) {
//     return User(
//       id: json['id'],
//       name: json['name'],
//       email: json['email'],
//       phone: json['phone'],
//       profileImage: json['profile_image'],
//       role: json['role'],
//       firebaseKey: json['firebase_key'],
//       otpKey: json['otp_key'],
//       deleted: json['deleted'],
//       emailVerifiedAt: json['email_verified_at'],
//       createdAt: json['created_at'],
//       updatedAt: json['updated_at'],
//     );
//   }
// }

// ///api/messages
// ///with token
// ///

// class ConversationData {
//   final bool status;
//   final String message;
//   final Conversation conversation;
//   final User user1;
//   final List<ChatMessage> chatMessages;

//   ConversationData({
//     required this.status,
//     required this.message,
//     required this.conversation,
//     required this.user1,
//     required this.chatMessages,
//   });

//   factory ConversationData.fromJson(Map<String, dynamic> json) {
//     return ConversationData(
//       status: json['status'] ?? false,
//       message: json['message'] ?? '',
//       conversation: Conversation.fromJson(json['data']['conversation']),
//       user1: User.fromJson(json['data']['user1']),
//       chatMessages:
//           (json['data']['chat_messages'] as List)
//               .map((e) => ChatMessage.fromJson(e))
//               .toList(),
//     );
//   }
// }

// class Conversation {
//   final int id;
//   final String createdAt;
//   final String updatedAt;
//   final Pivot pivot;
//   final List<Participant> participants;

//   Conversation({
//     required this.id,
//     required this.createdAt,
//     required this.updatedAt,
//     required this.pivot,
//     required this.participants,
//   });

//   factory Conversation.fromJson(Map<String, dynamic> json) {
//     return Conversation(
//       id: json['id'] ?? 0,
//       createdAt: json['created_at'] ?? '',
//       updatedAt: json['updated_at'] ?? '',
//       pivot: Pivot.fromJson(json['pivot']),
//       participants:
//           (json['participants'] as List)
//               .map((e) => Participant.fromJson(e))
//               .toList(),
//     );
//   }
// }

// class Pivot {
//   final int userId;
//   final int conversationId;

//   Pivot({required this.userId, required this.conversationId});

//   factory Pivot.fromJson(Map<String, dynamic> json) {
//     return Pivot(
//       userId: json['user_id'] ?? 0,
//       conversationId: json['conversation_id'] ?? 0,
//     );
//   }
// }

// class Participant {
//   final int id;
//   final int conversationId;
//   final int userId;
//   final int deleted;
//   final String createdAt;
//   final String updatedAt;

//   Participant({
//     required this.id,
//     required this.conversationId,
//     required this.userId,
//     required this.deleted,
//     required this.createdAt,
//     required this.updatedAt,
//   });

//   factory Participant.fromJson(Map<String, dynamic> json) {
//     return Participant(
//       id: json['id'] ?? 0,
//       conversationId: json['conversation_id'] ?? 0,
//       userId: json['user_id'] ?? 0,
//       deleted: json['deleted'] ?? 0,
//       createdAt: json['created_at'] ?? '',
//       updatedAt: json['updated_at'] ?? '',
//     );
//   }
// }

// class User {
//   final int id;
//   final String name;
//   final String email;
//   final String phone;
//   final String profileImage;
//   final String role;
//   final int deleted;
//   final String createdAt;
//   final String updatedAt;

//   User({
//     required this.id,
//     required this.name,
//     required this.email,
//     required this.phone,
//     required this.profileImage,
//     required this.role,
//     required this.deleted,
//     required this.createdAt,
//     required this.updatedAt,
//   });

//   factory User.fromJson(Map<String, dynamic> json) {
//     return User(
//       id: json['id'] ?? 0,
//       name: json['name'] ?? '',
//       email: json['email'] ?? '',
//       phone: json['phone'] ?? '',
//       profileImage: json['profile_image'] ?? '',
//       role: json['role'] ?? '',
//       deleted: json['deleted'] ?? 0,
//       createdAt: json['created_at'] ?? '',
//       updatedAt: json['updated_at'] ?? '',
//     );
//   }
// }

// class ChatMessage {
//   final int id;
//   final int conversationId;
//   final int senderId;
//   final String message;
//   final String? image;
//   final String? readAt;
//   final String createdAt;
//   final String updatedAt;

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
//       id: json['id'] ?? 0,
//       conversationId: json['conversation_id'] ?? 0,
//       senderId: json['sender_id'] ?? 0,
//       message: json['message'] ?? '',
//       image: json['image'],
//       readAt: json['read_at'],
//       createdAt: json['created_at'] ?? '',
//       updatedAt: json['updated_at'] ?? '',
//     );
//   }
// }

class ResponseData {
  final bool status;
  final String message;
  final List<Conversation> data;

  ResponseData({
    required this.status,
    required this.message,
    required this.data,
  });

  factory ResponseData.fromJson(Map<String, dynamic> json) {
    return ResponseData(
      status: json['status'],
      message: json['message'],
      data:
          (json['data'] as List)
              .map((conversation) => Conversation.fromJson(conversation))
              .toList(),
    );
  }
}

class Conversation {
  final int id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<Participant> participants;

  Conversation({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.participants,
  });

  factory Conversation.fromJson(Map<String, dynamic> json) {
    return Conversation(
      id: json['id'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      participants:
          (json['participants'] as List)
              .map((participant) => Participant.fromJson(participant))
              .toList(),
    );
  }
}

class Participant {
  final int id;
  final int conversationId;
  final int userId;
  final bool deleted;
  final DateTime createdAt;
  final DateTime updatedAt;
  final User user;

  Participant({
    required this.id,
    required this.conversationId,
    required this.userId,
    required this.deleted,
    required this.createdAt,
    required this.updatedAt,
    required this.user,
  });

  factory Participant.fromJson(Map<String, dynamic> json) {
    return Participant(
      id: json['id'],
      conversationId: json['conversation_id'],
      userId: json['user_id'],
      deleted: json['deleted'] == 1,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      user: User.fromJson(json['user']),
    );
  }
}

class User {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String profileImage;
  final String role;
  final String? firebaseKey;
  final String? otpKey;
  final bool deleted;
  final DateTime createdAt;
  final DateTime updatedAt;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.profileImage,
    required this.role,
    required this.firebaseKey,
    required this.otpKey,
    required this.deleted,
    required this.createdAt,
    required this.updatedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      profileImage: json['profile_image'],
      role: json['role'],
      firebaseKey: json['firebase_key'],
      otpKey: json['otp_key'],
      deleted: json['deleted'] == 1,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }
}
