class Conversation {
  final int id;
  final String createdAt;
  final String updatedAt;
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
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      participants:
          (json['participants'] as List)
              .map((e) => Participant.fromJson(e))
              .toList(),
    );
  }
}

class Participant {
  final int id;
  final int conversationId;
  final int userId;
  final int deleted;
  final String createdAt;
  final String updatedAt;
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
      deleted: json['deleted'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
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
  final int deleted;
  final String? emailVerifiedAt;
  final String createdAt;
  final String updatedAt;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.profileImage,
    required this.role,
    this.firebaseKey,
    this.otpKey,
    required this.deleted,
    this.emailVerifiedAt,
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
      deleted: json['deleted'],
      emailVerifiedAt: json['email_verified_at'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}


///api/messages
///with token 