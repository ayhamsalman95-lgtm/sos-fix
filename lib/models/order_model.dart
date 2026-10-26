/// Lifecycle of a service request, matching the Arabic statuses
/// required by the product spec.
enum OrderStatus {
  newOrder,
  accepted,
  technicianOnTheWay,
  technicianArrived,
  inProgress,
  completed,
  cancelled,
}

extension OrderStatusLabel on OrderStatus {
  String get labelAr {
    switch (this) {
      case OrderStatus.newOrder:
        return 'طلب جديد';
      case OrderStatus.accepted:
        return 'تم قبول الطلب';
      case OrderStatus.technicianOnTheWay:
        return 'الفني في الطريق';
      case OrderStatus.technicianArrived:
        return 'وصل الفني';
      case OrderStatus.inProgress:
        return 'قيد التنفيذ';
      case OrderStatus.completed:
        return 'مكتمل';
      case OrderStatus.cancelled:
        return 'ملغي';
    }
  }

  /// Returns the next status in the normal flow, or null if this is a
  /// terminal state. Used only to simulate progress locally (no backend).
  OrderStatus? get next {
    switch (this) {
      case OrderStatus.newOrder:
        return OrderStatus.accepted;
      case OrderStatus.accepted:
        return OrderStatus.technicianOnTheWay;
      case OrderStatus.technicianOnTheWay:
        return OrderStatus.technicianArrived;
      case OrderStatus.technicianArrived:
        return OrderStatus.inProgress;
      case OrderStatus.inProgress:
        return OrderStatus.completed;
      case OrderStatus.completed:
      case OrderStatus.cancelled:
        return null;
    }
  }
}

/// Represents a single service request submitted by a customer.
class OrderModel {
  final String id;
  final String requestNumber;
  final String serviceId;
  final String? technicianId;
  final String customerName;
  final String phone;
  final String address;
  final String preferredTime;
  final String problemDescription;
  final String notes;
  final bool isEmergency;
  final DateTime createdAt;
  OrderStatus status;

  OrderModel({
    required this.id,
    required this.requestNumber,
    required this.serviceId,
    this.technicianId,
    required this.customerName,
    required this.phone,
    required this.address,
    required this.preferredTime,
    required this.problemDescription,
    this.notes = '',
    this.isEmergency = false,
    required this.createdAt,
    this.status = OrderStatus.newOrder,
  });
}
