class Conversation {
  final int id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<Participant> participants;
  final List<Message>? messages;
  final int? orderId;
  final int? hasOrder;

  Conversation({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.participants,
    required this.messages,
    required this.hasOrder,
    required this.orderId,
  });

  factory Conversation.fromJson(
    Map<String, dynamic> json,
    bool isAllChat,
    int? hasOrder,
    int? orderId,
  ) {
    List<Message> list = [];
    if (isAllChat && json['last_message'] != null) {
      list.add(Message.fromJson(json['last_message']));
    }
    if (json.containsKey('messages') && json['messages'] != null) {
      list =
          (json['messages'] as List).map((e) => Message.fromJson(e)).toList();
    }
    list.sort((a, b) => a.createdAt.compareTo(b.createdAt));
    return Conversation(
      id: json['id'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      participants:
          (json['participants'] as List)
              .map((participantJson) => Participant.fromJson(participantJson))
              .toList(),
      messages: list,
      hasOrder: hasOrder,
      orderId: orderId,
    );
  }
}

class Participant {
  final int id;
  final int conversationId;
  final int participantId;
  final String participantType;
  final bool deleted;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? name;
  final String? profileImage;
  final String? role;

  Participant({
    required this.id,
    required this.conversationId,
    required this.participantId,
    required this.participantType,
    required this.deleted,
    required this.createdAt,
    required this.updatedAt,
    required this.name,
    required this.profileImage,
    required this.role,
  });

  factory Participant.fromJson(Map<String, dynamic> json) {
    return Participant(
      id: json['id'],
      conversationId: json['conversation_id'],
      participantId: json['participant_id'],
      participantType: json['participant_type'],
      deleted: json['deleted'] == 1,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      name: json['name'],
      profileImage: json['profile_image'],
      role: json['role'],
    );
  }
}

class Message {
  int id;
  late int conversationId;
  late int senderId;
  late String senderType;
  late String message;
  late DateTime createdAt;
  late DateTime updatedAt;
  late DateTime? readAt;
  late String? image;
  late String isSend;

  Message({
    required this.id,
    required this.conversationId,
    required this.senderId,
    required this.senderType,
    required this.message,
    required this.createdAt,
    required this.updatedAt,
    this.readAt,
    this.image,
    required this.isSend,
  });

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      id: json['id'],
      conversationId: json['conversation_id'],
      senderId: json['sender_id'],
      senderType: json['sender_type'],
      message: json['message'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      readAt: json['read_at'] != null ? DateTime.parse(json['read_at']) : null,
      image: json['image'],
      isSend: 'success',
    );
  }
}
