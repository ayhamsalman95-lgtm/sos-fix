import 'package:flutter/material.dart';

import '../screens/splash/splash_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/services/all_services_screen.dart';
import '../screens/technicians/technician_list_screen.dart';
import '../screens/technicians/technician_profile_screen.dart';
import '../screens/request/service_request_screen.dart';
import '../screens/request/request_status_screen.dart';
import '../screens/orders/orders_screen.dart';
import '../screens/messages/messages_list_screen.dart';
import '../screens/messages/chat_screen.dart';
import '../screens/profile/customer_profile_screen.dart';
import '../screens/settings/settings_screen.dart';
import '../screens/sos/sos_screen.dart';
import '../screens/not_found/not_found_screen.dart';
import '../services/mock_repository.dart';
import 'validators.dart';

/// Route name constants. Screens that need data are passed arguments
/// via [RouteSettings.arguments] and read them back with [RouteArgs].
class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String home = '/home';
  static const String allServices = '/all-services';
  static const String technicianList = '/technician-list';
  static const String technicianProfile = '/technician-profile';
  static const String serviceRequest = '/service-request';
  static const String requestStatus = '/request-status';
  static const String orders = '/orders';
  static const String messages = '/messages';
  static const String chat = '/chat';
  static const String profile = '/profile';
  static const String settings = '/settings';
  static const String sos = '/sos';

  /// Builds the page for [settings]. Unknown routes, and routes whose
  /// arguments are missing, of the wrong type, or refer to data that does
  /// not exist, show [NotFoundScreen] instead of throwing.
  static Route<dynamic> generateRoute(RouteSettings settings) {
    final arguments = settings.arguments;
    switch (settings.name) {
      case splash:
        return _page(const SplashScreen());
      case home:
        return _page(const HomeScreen());
      case allServices:
        return _page(const AllServicesScreen());
      case technicianList:
        final serviceId = _nonEmptyString(arguments);
        if (serviceId == null || !_isKnownService(serviceId)) {
          return _notFound();
        }
        return _page(TechnicianListScreen(serviceId: serviceId));
      case technicianProfile:
        final technicianId = _nonEmptyString(arguments);
        if (technicianId == null || !_isKnownTechnician(technicianId)) {
          return _notFound();
        }
        return _page(TechnicianProfileScreen(technicianId: technicianId));
      case serviceRequest:
        if (arguments is! ServiceRequestArgs ||
            !_isValidServiceRequest(arguments)) {
          return _notFound();
        }
        return _page(ServiceRequestScreen(args: arguments));
      case requestStatus:
        if (arguments is! RequestStatusArgs ||
            !_isKnownOrder(arguments.orderId)) {
          return _notFound();
        }
        return _page(RequestStatusScreen(args: arguments));
      case orders:
        return _page(const OrdersScreen());
      case messages:
        return _page(const MessagesListScreen());
      case chat:
        final threadId = _nonEmptyString(arguments);
        if (threadId == null || !_isKnownThread(threadId)) {
          return _notFound();
        }
        return _page(ChatScreen(threadId: threadId));
      case profile:
        return _page(const CustomerProfileScreen());
      case AppRoutes.settings:
        return _page(const SettingsScreen());
      case sos:
        return _page(const SosScreen());
      default:
        return _notFound();
    }
  }

  static MaterialPageRoute _page(Widget child) {
    return MaterialPageRoute(builder: (_) => child);
  }

  static MaterialPageRoute _notFound() {
    return _page(const NotFoundScreen());
  }

  /// Returns [value] only if it is a non-empty string; otherwise null.
  static String? _nonEmptyString(Object? value) {
    if (value is String && value.trim().isNotEmpty) return value;
    return null;
  }

  static bool _isKnownService(String id) {
    return MockRepository.instance.getServiceById(id) != null;
  }

  static bool _isKnownTechnician(String id) {
    return MockRepository.instance.getTechnicianById(id) != null;
  }

  static bool _isKnownOrder(String id) {
    return MockRepository.instance.getOrderById(id) != null;
  }

  static bool _isKnownThread(String id) {
    return MockRepository.instance.getChatThreads().any((t) => t.id == id);
  }

  /// A request is valid when its service exists and, if a technician was
  /// chosen, that technician exists and provides the service.
  static bool _isValidServiceRequest(ServiceRequestArgs args) {
    if (!_isKnownService(args.serviceId)) return false;
    final technicianId = args.technicianId;
    if (technicianId == null) return true;
    return technicianProvidesService(
      MockRepository.instance.getTechnicianById(technicianId),
      args.serviceId,
    );
  }
}

/// Arguments passed to the Service Request screen.
class ServiceRequestArgs {
  final String serviceId;
  final String? technicianId;
  final bool isEmergency;

  const ServiceRequestArgs({
    required this.serviceId,
    this.technicianId,
    this.isEmergency = false,
  });
}

/// Arguments passed to the Request Status screen.
class RequestStatusArgs {
  final String orderId;
  final bool justSubmitted;

  const RequestStatusArgs({required this.orderId, this.justSubmitted = false});
}
