import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:test_app3/screens/messages/chat_screen.dart';
import 'package:test_app3/screens/not_found/not_found_screen.dart';
import 'package:test_app3/screens/request/request_status_screen.dart';
import 'package:test_app3/screens/request/service_request_screen.dart';
import 'package:test_app3/screens/technicians/technician_list_screen.dart';
import 'package:test_app3/screens/technicians/technician_profile_screen.dart';
import 'package:test_app3/services/mock_repository.dart';
import 'package:test_app3/utils/routes.dart';

/// Opens [name] with [arguments] from a host page and waits for it to settle.
Future<void> openRoute(
  WidgetTester tester,
  String name,
  Object? arguments,
) async {
  await tester.pumpWidget(
    MaterialApp(
      onGenerateRoute: AppRoutes.generateRoute,
      home: Builder(
        builder: (context) => TextButton(
          onPressed: () =>
              Navigator.pushNamed(context, name, arguments: arguments),
          child: const Text('open'),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
}

void main() {
  final repo = MockRepository.instance;

  testWidgets('unknown route name shows NotFound', (tester) async {
    await openRoute(tester, '/does-not-exist', null);
    expect(find.byType(NotFoundScreen), findsOneWidget);
  });

  testWidgets('technician list rejects an unknown service id', (tester) async {
    await openRoute(tester, AppRoutes.technicianList, 'no_such_service');
    expect(find.byType(NotFoundScreen), findsOneWidget);
  });

  testWidgets('technician list rejects a non-string argument', (tester) async {
    await openRoute(tester, AppRoutes.technicianList, 42);
    expect(find.byType(NotFoundScreen), findsOneWidget);
  });

  testWidgets('technician list opens for a catalog service', (tester) async {
    final serviceId = repo.getAllServices().first.id;
    await openRoute(tester, AppRoutes.technicianList, serviceId);
    expect(find.byType(TechnicianListScreen), findsOneWidget);
  });

  testWidgets('technician profile rejects an unknown technician id', (
    tester,
  ) async {
    await openRoute(tester, AppRoutes.technicianProfile, 'tech_missing');
    expect(find.byType(NotFoundScreen), findsOneWidget);
  });

  testWidgets('technician profile opens for a known technician', (
    tester,
  ) async {
    await openRoute(tester, AppRoutes.technicianProfile, 'tech_1');
    expect(find.byType(TechnicianProfileScreen), findsOneWidget);
  });

  testWidgets('service request rejects a wrong argument type', (tester) async {
    await openRoute(tester, AppRoutes.serviceRequest, 'electricity');
    expect(find.byType(NotFoundScreen), findsOneWidget);
  });

  testWidgets('service request rejects an unknown service', (tester) async {
    await openRoute(
      tester,
      AppRoutes.serviceRequest,
      const ServiceRequestArgs(serviceId: 'no_such_service'),
    );
    expect(find.byType(NotFoundScreen), findsOneWidget);
  });

  testWidgets('service request rejects a technician who lacks the service', (
    tester,
  ) async {
    final tech = repo.getTechnicianById('tech_1')!;
    final unrelated = repo
        .getAllServices()
        .firstWhere((s) => !tech.serviceIds.contains(s.id));
    await openRoute(
      tester,
      AppRoutes.serviceRequest,
      ServiceRequestArgs(serviceId: unrelated.id, technicianId: tech.id),
    );
    expect(find.byType(NotFoundScreen), findsOneWidget);
  });

  testWidgets('service request rejects an unknown technician', (tester) async {
    final serviceId = repo.getAllServices().first.id;
    await openRoute(
      tester,
      AppRoutes.serviceRequest,
      ServiceRequestArgs(serviceId: serviceId, technicianId: 'tech_missing'),
    );
    expect(find.byType(NotFoundScreen), findsOneWidget);
  });

  testWidgets('service request opens for a compatible technician', (
    tester,
  ) async {
    final tech = repo.getTechnicianById('tech_1')!;
    await openRoute(
      tester,
      AppRoutes.serviceRequest,
      ServiceRequestArgs(serviceId: tech.primaryServiceId, technicianId: tech.id),
    );
    expect(find.byType(ServiceRequestScreen), findsOneWidget);
  });

  testWidgets('request status rejects an unknown order', (tester) async {
    await openRoute(
      tester,
      AppRoutes.requestStatus,
      const RequestStatusArgs(orderId: 'no_such_order'),
    );
    expect(find.byType(NotFoundScreen), findsOneWidget);
  });

  testWidgets('chat rejects an unknown thread', (tester) async {
    await openRoute(tester, AppRoutes.chat, 'thread_missing');
    expect(find.byType(NotFoundScreen), findsOneWidget);
    expect(find.byType(ChatScreen), findsNothing);
  });
}
