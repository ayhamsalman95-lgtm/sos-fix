import '../models/message_model.dart';

/// Seed chat threads (mock/local data, mutable in memory).
final List<ChatThreadModel> mockChatThreads = [
  ChatThreadModel(
    id: 'thread_1',
    technicianId: 'tech_2',
    lastMessage: 'سأصل خلال 20 دقيقة إن شاء الله',
    lastMessageTime: DateTime.now().subtract(const Duration(minutes: 15)),
    unreadCount: 1,
  ),
  ChatThreadModel(
    id: 'thread_2',
    technicianId: 'tech_3',
    lastMessage: 'تم إصلاح المكيف، شكراً لثقتكم',
    lastMessageTime: DateTime.now().subtract(const Duration(days: 1)),
    unreadCount: 0,
  ),
];

/// Seed messages per thread.
final List<MessageModel> mockMessages = [
  MessageModel(
    id: 'msg_1',
    threadId: 'thread_1',
    text: 'مرحباً، استلمت طلبكم وسأتحرك الآن',
    isFromCustomer: false,
    time: DateTime.now().subtract(const Duration(minutes: 40)),
  ),
  MessageModel(
    id: 'msg_2',
    threadId: 'thread_1',
    text: 'تمام، بانتظارك',
    isFromCustomer: true,
    time: DateTime.now().subtract(const Duration(minutes: 35)),
  ),
  MessageModel(
    id: 'msg_3',
    threadId: 'thread_1',
    text: 'سأصل خلال 20 دقيقة إن شاء الله',
    isFromCustomer: false,
    time: DateTime.now().subtract(const Duration(minutes: 15)),
  ),
  MessageModel(
    id: 'msg_4',
    threadId: 'thread_2',
    text: 'تم إصلاح المكيف، شكراً لثقتكم',
    isFromCustomer: false,
    time: DateTime.now().subtract(const Duration(days: 1)),
  ),
];

List<MessageModel> getMessagesForThread(String threadId) {
  return mockMessages.where((m) => m.threadId == threadId).toList()
    ..sort((a, b) => a.time.compareTo(b.time));
}
