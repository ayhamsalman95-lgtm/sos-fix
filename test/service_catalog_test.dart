import 'package:flutter_test/flutter_test.dart';
import 'package:test_app3/data/mock_services.dart';
import 'package:test_app3/data/service_photos.dart';

/// Expected catalog, copied from lib/data/mock_services.dart as
/// "id|nameAr". IDs and names must not change in this batch.
const List<String> _expectedPopular = [
  'electricity|كهرباء',
  'plumbing|سباكة',
  'ac|تكييف وتبريد',
  'locks|أقفال ومفاتيح',
  'cars|سيارات',
  'general_maintenance|صيانة عامة',
  'carpentry|نجارة',
  'glass_aluminum|زجاج وألمنيوم',
];

const List<String> _expectedAdditional = [
  'washing_machines|غسالات',
  'refrigerators|ثلاجات',
  'ovens|أفران',
  'water_heaters|سخانات مياه',
  'water_pumps|مضخات مياه',
  'generators|مولدات',
  'blacksmithing|حدادة',
  'aluminum|ألمنيوم',
  'painting|دهان',
  'gypsum_decor|جبس وديكور',
  'furniture_install|تركيب أثاث',
  'doors_locks|أبواب وأقفال',
  'furniture_repair|إصلاح أثاث',
  'mobile_mechanic|ميكانيكي متنقل',
  'car_electrician|كهربائي سيارات',
  'battery_change|تبديل بطارية',
  'tire_change|تبديل إطار',
  'car_towing|سحب سيارات',
  'car_unlock|فتح سيارة',
  'oil_change|تغيير زيت',
  'car_ac|تكييف سيارات',
  'cleaning|تنظيف',
  'pest_control|مكافحة حشرات',
  'tank_cleaning|تنظيف خزانات',
  'furniture_moving|نقل أثاث',
  'gardens|حدائق',
  'phone_maintenance|صيانة هواتف',
  'computer_maintenance|صيانة كمبيوتر',
  'networks_internet|شبكات وإنترنت',
  'security_cameras|كاميرات مراقبة',
  'satellite|ستالايت',
];

void main() {
  group('service catalog is preserved', () {
    test('contains exactly 39 services in the expected order', () {
      final actual = mockServices.map((s) => '${s.id}|${s.nameAr}').toList();
      expect(actual, [..._expectedPopular, ..._expectedAdditional]);
      expect(mockServices.length, 39);
    });

    test('service IDs are unique', () {
      final ids = mockServices.map((s) => s.id).toSet();
      expect(ids.length, mockServices.length);
    });

    test('home shows exactly the 8 popular services', () {
      final popular = popularServices.map((s) => '${s.id}|${s.nameAr}').toList();
      expect(popular, _expectedPopular);
      expect(popularServices.length, 8);
    });

    test('additional services are the remaining 31', () {
      expect(additionalServices.length, 31);
    });
  });

  group('service photo registry', () {
    test('is empty until photographs are approved and added', () {
      expect(servicePhotoRegistry, isEmpty);
    });

    test('returns null for every existing service while empty', () {
      for (final service in mockServices) {
        expect(servicePhotoAssetFor(service.id), isNull, reason: service.id);
      }
    });

    test('returns null for an unknown service ID', () {
      expect(servicePhotoAssetFor('no_such_service'), isNull);
    });

    test('returns the registered path for a registered service', () {
      final registry = {
        'electricity': 'assets/images/services/electricity.jpg',
      };
      expect(
        servicePhotoAssetFor('electricity', registry: registry),
        'assets/images/services/electricity.jpg',
      );
    });

    test('returns null for services missing from a partial registry', () {
      final registry = {
        'electricity': 'assets/images/services/electricity.jpg',
      };
      expect(servicePhotoAssetFor('plumbing', registry: registry), isNull);
    });

    test('every registry key refers to an existing catalog service', () {
      final ids = mockServices.map((s) => s.id).toSet();
      for (final key in servicePhotoRegistry.keys) {
        expect(ids, contains(key));
      }
    });
  });
}
