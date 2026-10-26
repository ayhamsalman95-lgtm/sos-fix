/// Represents the (mock) logged-in customer.
class CustomerModel {
  final String id;
  final String name;
  final String phone;
  final String email;
  final String address;
  final String avatarLabel;

  const CustomerModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.address,
    required this.avatarLabel,
  });
}
