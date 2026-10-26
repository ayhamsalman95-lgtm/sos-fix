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

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return _page(const SplashScreen());
      case home:
        return _page(const HomeScreen());
      case allServices:
        return _page(const AllServicesScreen());
      case technicianList:
        final serviceId = settings.arguments as String;
        return _page(TechnicianListScreen(serviceId: serviceId));
      case technicianProfile:
        final technicianId = settings.arguments as String;
        return _page(TechnicianProfileScreen(technicianId: technicianId));
      case serviceRequest:
        final args = settings.arguments as ServiceRequestArgs;
        return _page(ServiceRequestScreen(args: args));
      case requestStatus:
        final args = settings.arguments as RequestStatusArgs;
        return _page(RequestStatusScreen(args: args));
      case orders:
        return _page(const OrdersScreen());
      case messages:
        return _page(const MessagesListScreen());
      case chat:
        final threadId = settings.arguments as String;
        return _page(ChatScreen(threadId: threadId));
      case profile:
        return _page(const CustomerProfileScreen());
      case AppRoutes.settings:
        return _page(const SettingsScreen());
      case sos:
        return _page(const SosScreen());
      default:
        return _page(const HomeScreen());
    }
  }

  static MaterialPageRoute _page(Widget child) {
    return MaterialPageRoute(builder: (_) => child);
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

  const RequestStatusArgs({
    required this.orderId,
    this.justSubmitted = false,
  });
}
