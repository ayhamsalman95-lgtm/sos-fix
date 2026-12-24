import 'package:flutter_test/flutter_test.dart';
import 'package:test_app3/data/mock_technicians.dart';
import 'package:test_app3/services/mock_repository.dart';
import 'package:test_app3/utils/validators.dart';

void main() {
  final repo = MockRepository.instance;

  group('validatePhone', () {
    test('accepts local and international formats', () {
      expect(validatePhone('0555123456'), isNull);
      expect(validatePhone('0555-123-456'), isNull);
      expect(validatePhone('+963 955 123 456'), isNull);
    });

    test('accepts Arabic-Indic digits and normalizes them', () {
      expect(validatePhone('٠٥٥٥١٢٣٤٥٦'), isNull);
      expect(normalizePhone('٠٥٥٥ ١٢٣-٤٥٦'), '0555123456');
    });

    test('rejects empty, too short, too long, and non-numeric input', () {
      expect(validatePhone(null), 'الرجاء إدخال رقم الجوال');
      expect(validatePhone('   '), 'الرجاء إدخال رقم الجوال');
      expect(validatePhone('12345'), isNotNull);
      expect(validatePhone('05551234567890123'), isNotNull);
      expect(validatePhone('0555abc456'), isNotNull);
    });
  });

  group('validateRequiredText', () {
    test('returns the empty message for blank input', () {
      expect(
        validateRequiredText(
          '  ',
          emptyMessage: 'empty',
          shortMessage: 'short',
          minLength: 3,
        ),
        'empty',
      );
    });

    test('returns the short message below the minimum length', () {
      expect(
        validateRequiredText(
          'ab',
          emptyMessage: 'empty',
          shortMessage: 'short',
          minLength: 3,
        ),
        'short',
      );
    });

    test('accepts input at or above the minimum length', () {
      expect(
        validateRequiredText(
          'abc',
          emptyMessage: 'empty',
          shortMessage: 'short',
          minLength: 3,
        ),
        isNull,
      );
    });
  });

  group('technicianProvidesService', () {
    test('is false for a missing technician', () {
      expect(technicianProvidesService(null, 'electricity'), isFalse);
    });

    test('is true only for services the technician lists', () {
      final tech = repo.getTechnicianById('tech_1')!;
      expect(technicianProvidesService(tech, tech.primaryServiceId), isTrue);

      final unrelated = repo
          .getAllServices()
          .firstWhere((s) => !tech.serviceIds.contains(s.id));
      expect(technicianProvidesService(tech, unrelated.id), isFalse);
    });
  });

  group('demo catalog integrity', () {
    test('every technician service id exists in the catalog', () {
      for (final tech in mockTechnicians) {
        for (final id in tech.serviceIds) {
          expect(
            repo.getServiceById(id),
            isNotNull,
            reason: '${tech.id} lists unknown service $id',
          );
        }
      }
    });

    test('every primary service is one the technician lists', () {
      for (final tech in mockTechnicians) {
        expect(
          tech.serviceIds,
          contains(tech.primaryServiceId),
          reason: '${tech.id} primary service is not in its service list',
        );
      }
    });
  });
}
