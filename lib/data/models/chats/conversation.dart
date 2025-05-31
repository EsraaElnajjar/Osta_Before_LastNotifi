class Conversation {
  final int id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<Participant> participants;
  final List<ChatMessage> chatMessages;

  Conversation({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.participants,
    required this.chatMessages,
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
      chatMessages:
          (json['chatmessages'] as List)
              .map((message) => ChatMessage.fromJson(message))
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

  Participant({
    required this.id,
    required this.conversationId,
    required this.userId,
    required this.deleted,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Participant.fromJson(Map<String, dynamic> json) {
    return Participant(
      id: json['id'],
      conversationId: json['conversation_id'],
      userId: json['user_id'],
      deleted: json['deleted'] == 1,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }
}

class ChatMessage {
  late int id;
  late int conversationId;
  late int senderId;
  late String message;
  late String? image;
  late DateTime? readAt;
  late DateTime? createdAt;
  late DateTime? updatedAt;
  late String? state;

  ChatMessage({
    required this.id,
    required this.conversationId,
    required this.senderId,
    required this.message,
    required this.image,
    required this.readAt,
    required this.createdAt,
    required this.updatedAt,
    this.state,
  });

  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    return ChatMessage(
      id: json['id'],
      conversationId: json['conversation_id'],
      senderId: json['sender_id'],
      message: json['message'],
      image: json['image'],
      readAt: json['read_at'] != null ? DateTime.parse(json['read_at']) : null,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      //state: "done",
    );
  }
}
