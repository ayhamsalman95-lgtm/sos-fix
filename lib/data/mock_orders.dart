import '../models/order_model.dart';

/// Seed orders shown in the Orders screen before the customer submits
/// any new requests. This list is mutable and lives only in memory
/// (no backend / no local database for the MVP).
final List<OrderModel> mockOrders = [
  OrderModel(
    id: 'order_1',
    requestNumber: 'SF-1042',
    serviceId: 'plumbing',
    technicianId: 'tech_2',
    customerName: 'أنت',
    phone: '0500000000',
    address: 'حي النخيل، الرياض',
    preferredTime: 'في أقرب وقت',
    problemDescription: 'تسرب مياه أسفل الحوض',
    createdAt: DateTime.now().subtract(const Duration(days: 2)),
    status: OrderStatus.completed,
  ),
  OrderModel(
    id: 'order_2',
    requestNumber: 'SF-1051',
    serviceId: 'ac',
    technicianId: 'tech_3',
    customerName: 'أنت',
    phone: '0500000000',
    address: 'حي الملقا، الرياض',
    preferredTime: 'اليوم مساءً',
    problemDescription: 'المكيف لا يبرد بشكل جيد',
    createdAt: DateTime.now().subtract(const Duration(hours: 5)),
    status: OrderStatus.technicianOnTheWay,
  ),
];
