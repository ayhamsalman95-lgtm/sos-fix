/// A single chat message inside a conversation thread.
class MessageModel {
  final String id;
  final String threadId;
  final String text;
  final bool isFromCustomer;
  final DateTime time;

  const MessageModel({
    required this.id,
    required this.threadId,
    required this.text,
    required this.isFromCustomer,
    required this.time,
  });
}

/// A conversation thread between the customer and a technician.
class ChatThreadModel {
  final String id;
  final String technicianId;
  String lastMessage;
  DateTime lastMessageTime;
  int unreadCount;

  ChatThreadModel({
    required this.id,
    required this.technicianId,
    required this.lastMessage,
    required this.lastMessageTime,
    this.unreadCount = 0,
  });
}
