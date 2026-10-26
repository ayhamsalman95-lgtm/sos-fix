import '../data/mock_customer.dart';
import '../data/mock_messages.dart';
import '../data/mock_orders.dart';
import '../data/mock_reviews.dart' as reviews_data;
import '../data/mock_services.dart';
import '../data/mock_technicians.dart';
import '../models/customer_model.dart';
import '../models/message_model.dart';
import '../models/order_model.dart';
import '../models/review_model.dart';
import '../models/service_model.dart';
import '../models/technician_model.dart';

/// Single access point for all app data.
///
/// Every screen talks to [MockRepository] instead of touching the mock
/// lists directly. Later, when a real backend (e.g. Supabase) is added,
/// only the *implementation* of these methods needs to change — the
/// method names/signatures can stay the same, so screens do not need
/// to be rewritten.
class MockRepository {
  MockRepository._();
  static final MockRepository instance = MockRepository._();

  int _orderSequence = 1052;

  // ---------------- Services ----------------
  List<ServiceModel> getAllServices() => List.unmodifiable(mockServices);

  List<ServiceModel> getPopularServices() => popularServices;

  List<ServiceModel> getAdditionalServices() => additionalServices;

  ServiceModel? getServiceById(String id) => findServiceById(id);

  // ---------------- Technicians ----------------
  List<TechnicianModel> getTechniciansByService(String serviceId) =>
      getTechniciansForService(serviceId);

  List<TechnicianModel> getNearbyTechnicians({int limit = 5}) {
    final sorted = [...mockTechnicians]
      ..sort((a, b) => a.distanceKm.compareTo(b.distanceKm));
    return sorted.take(limit).toList();
  }

  TechnicianModel? getTechnicianById(String id) => findTechnicianById(id);

  // ---------------- Reviews ----------------
  List<ReviewModel> getReviewsForTechnician(String technicianId) =>
      reviews_data.getReviewsForTechnician(technicianId);

  // ---------------- Orders ----------------
  List<OrderModel> getOrders() {
    final sorted = [...mockOrders]
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return sorted;
  }

  OrderModel? getOrderById(String id) {
    for (final o in mockOrders) {
      if (o.id == id) return o;
    }
    return null;
  }

  /// Creates a new order locally and returns it (simulates an API call).
  OrderModel submitOrder({
    required String serviceId,
    String? technicianId,
    required String customerName,
    required String phone,
    required String address,
    required String preferredTime,
    required String problemDescription,
    String notes = '',
    bool isEmergency = false,
  }) {
    _orderSequence++;
    final order = OrderModel(
      id: 'order_${DateTime.now().millisecondsSinceEpoch}',
      requestNumber: 'SF-$_orderSequence',
      serviceId: serviceId,
      technicianId: technicianId,
      customerName: customerName,
      phone: phone,
      address: address,
      preferredTime: preferredTime,
      problemDescription: problemDescription,
      notes: notes,
      isEmergency: isEmergency,
      createdAt: DateTime.now(),
      status: OrderStatus.newOrder,
    );
    mockOrders.add(order);
    return order;
  }

  /// Simulates the order moving forward one step in its lifecycle.
  /// Used only for local demo purposes (no real technician backend).
  OrderModel? advanceOrderStatus(String orderId) {
    final order = getOrderById(orderId);
    if (order == null) return null;
    final next = order.status.next;
    if (next != null) {
      order.status = next;
    }
    return order;
  }

  // ---------------- Messages ----------------
  List<ChatThreadModel> getChatThreads() {
    final sorted = [...mockChatThreads]
      ..sort((a, b) => b.lastMessageTime.compareTo(a.lastMessageTime));
    return sorted;
  }

  ChatThreadModel getOrCreateThreadForTechnician(String technicianId) {
    for (final t in mockChatThreads) {
      if (t.technicianId == technicianId) return t;
    }
    final thread = ChatThreadModel(
      id: 'thread_${DateTime.now().millisecondsSinceEpoch}',
      technicianId: technicianId,
      lastMessage: '',
      lastMessageTime: DateTime.now(),
    );
    mockChatThreads.add(thread);
    return thread;
  }

  List<MessageModel> getMessages(String threadId) =>
      getMessagesForThread(threadId);

  MessageModel sendMessage(String threadId, String text) {
    final message = MessageModel(
      id: 'msg_${DateTime.now().millisecondsSinceEpoch}',
      threadId: threadId,
      text: text,
      isFromCustomer: true,
      time: DateTime.now(),
    );
    mockMessages.add(message);

    for (final t in mockChatThreads) {
      if (t.id == threadId) {
        t.lastMessage = text;
        t.lastMessageTime = message.time;
      }
    }
    return message;
  }

  // ---------------- Customer ----------------
  CustomerModel getCustomer() => mockCustomer;
}
