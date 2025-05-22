class StatusMessage {
  final bool status;
  final String message;

  StatusMessage({required this.status, required this.message});

  factory StatusMessage.fromJson(Map<String, dynamic> json) {
    return StatusMessage(status: json['status'], message: json['message']);
  }
}
