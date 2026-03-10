import 'package:flutter_test/flutter_test.dart';
import 'package:user_manager/models/user.dart';
import 'helpers/test_data.dart';

void main() {
  // ═══════════════════════════════════════════
  // Тести моделі Geo
  // ═══════════════════════════════════════════
  group('Geo Model', () {
    test('fromJson парсить координати коректно', () {
      final geo = Geo.fromJson({'lat': '-37.3159', 'lng': '81.1496'});
      expect(geo.lat, '-37.3159');
      expect(geo.lng, '81.1496');
    });

    test('fromJson з порожнім JSON повертає default значення', () {
      final geo = Geo.fromJson({});
      expect(geo.lat, '0');
      expect(geo.lng, '0');
    });

    test('toJson повертає правильну Map', () {
      final geo = Geo(lat: '50.45', lng: '30.52');
      final json = geo.toJson();
      expect(json['lat'], '50.45');
      expect(json['lng'], '30.52');
      expect(json.length, 2);
    });
  });

  // ═══════════════════════════════════════════
  // Тести моделі Address
  // ═══════════════════════════════════════════
  group('Address Model', () {
    test('fromJson парсить адресу коректно', () {
      final address = Address.fromJson({
        'street': 'Kulas Light',
        'suite': 'Apt. 556',
        'city': 'Gwenborough',
        'zipcode': '92998-3874',
        'geo': {'lat': '-37.3159', 'lng': '81.1496'},
      });
      expect(address.street, 'Kulas Light');
      expect(address.suite, 'Apt. 556');
      expect(address.city, 'Gwenborough');
      expect(address.zipcode, '92998-3874');
      expect(address.geo.lat, '-37.3159');
    });

    test('fromJson з порожнім JSON повертає порожні рядки', () {
      final address = Address.fromJson({});
      expect(address.street, '');
      expect(address.suite, '');
      expect(address.city, '');
      expect(address.zipcode, '');
      expect(address.geo.lat, '0');
    });

    test('toJson повертає правильну Map з вкладеним geo', () {
      final address = Address(
        street: 'Main St',
        suite: 'Apt 1',
        city: 'Kyiv',
        zipcode: '01001',
        geo: Geo(lat: '50.45', lng: '30.52'),
      );
      final json = address.toJson();
      expect(json['street'], 'Main St');
      expect(json['city'], 'Kyiv');
      expect(json['geo'], isA<Map>());
      expect(json['geo']['lat'], '50.45');
    });
  });

  // ═══════════════════════════════════════════
  // Тести моделі Company
  // ═══════════════════════════════════════════
  group('Company Model', () {
    test('fromJson парсить компанію коректно', () {
      final company = Company.fromJson({
        'name': 'Romaguera-Crona',
        'catchPhrase': 'Multi-layered client-server neural-net',
        'bs': 'harness real-time e-markets',
      });
      expect(company.name, 'Romaguera-Crona');
      expect(company.catchPhrase, 'Multi-layered client-server neural-net');
      expect(company.bs, 'harness real-time e-markets');
    });

    test('fromJson з порожнім JSON повертає порожні рядки', () {
      final company = Company.fromJson({});
      expect(company.name, '');
      expect(company.catchPhrase, '');
      expect(company.bs, '');
    });

    test('toJson повертає правильну Map', () {
      final company = Company(name: 'Co', catchPhrase: 'cp', bs: 'bs');
      final json = company.toJson();
      expect(json['name'], 'Co');
      expect(json['catchPhrase'], 'cp');
      expect(json['bs'], 'bs');
    });
  });

  // ═══════════════════════════════════════════
  // Тести моделі User
  // ═══════════════════════════════════════════
  group('User Model', () {
    test('fromJson парсить повного користувача з API', () {
      final user = User.fromJson(TestData.usersJsonList[0]);

      expect(user.id, 1);
      expect(user.name, 'Leanne Graham');
      expect(user.username, 'Bret');
      expect(user.email, 'Sincere@april.biz');
      expect(user.phone, '1-770-736-8031 x56442');
      expect(user.website, 'hildegard.org');
      expect(user.address.street, 'Kulas Light');
      expect(user.address.suite, 'Apt. 556');
      expect(user.address.city, 'Gwenborough');
      expect(user.address.zipcode, '92998-3874');
      expect(user.address.geo.lat, '-37.3159');
      expect(user.address.geo.lng, '81.1496');
      expect(user.company.name, 'Romaguera-Crona');
      expect(
        user.company.catchPhrase,
        'Multi-layered client-server neural-net',
      );
      expect(user.company.bs, 'harness real-time e-markets');
    });

    test('fromJson парсити список з 3 користувачів', () {
      final users = TestData.usersJsonList
          .map((json) => User.fromJson(json))
          .toList();

      expect(users.length, 3);
      expect(users[0].name, 'Leanne Graham');
      expect(users[1].name, 'Ervin Howell');
      expect(users[2].name, 'Clementine Bauch');
    });

    test('fromJson з порожнім JSON повертає default значення', () {
      final user = User.fromJson({});
      expect(user.id, 0);
      expect(user.name, '');
      expect(user.username, '');
      expect(user.email, '');
      expect(user.phone, '');
      expect(user.website, '');
      expect(user.address.street, '');
      expect(user.company.name, '');
    });

    test('toJson конвертує User у Map та назад без втрат', () {
      final original = TestData.testUser;
      final json = original.toJson();
      final restored = User.fromJson(json);

      expect(restored.id, original.id);
      expect(restored.name, original.name);
      expect(restored.email, original.email);
      expect(restored.phone, original.phone);
      expect(restored.address.city, original.address.city);
      expect(restored.address.geo.lat, original.address.geo.lat);
      expect(restored.company.name, original.company.name);
    });

    test('toJson повертає Map з усіма полями', () {
      final json = TestData.testUser.toJson();

      expect(json.containsKey('id'), true);
      expect(json.containsKey('name'), true);
      expect(json.containsKey('username'), true);
      expect(json.containsKey('email'), true);
      expect(json.containsKey('phone'), true);
      expect(json.containsKey('website'), true);
      expect(json.containsKey('address'), true);
      expect(json.containsKey('company'), true);
      expect(json['address'], isA<Map>());
      expect(json['company'], isA<Map>());
    });

    test('copyWith замінює тільки задані поля', () {
      final original = TestData.testUser;
      final updated = original.copyWith(
        name: 'Updated Name',
        email: 'updated@test.com',
      );

      // Замінені поля
      expect(updated.name, 'Updated Name');
      expect(updated.email, 'updated@test.com');

      // Незмінені поля
      expect(updated.id, original.id);
      expect(updated.username, original.username);
      expect(updated.phone, original.phone);
      expect(updated.website, original.website);
      expect(updated.address.city, original.address.city);
      expect(updated.company.name, original.company.name);
    });

    test('copyWith без аргументів повертає ідентичну копію', () {
      final original = TestData.testUser;
      final copy = original.copyWith();

      expect(copy.id, original.id);
      expect(copy.name, original.name);
      expect(copy.email, original.email);
    });

    test('copyWith може замінити вкладені об\'єкти', () {
      final original = TestData.testUser;
      final newAddress = Address(
        street: 'New Street',
        suite: 'New Suite',
        city: 'New City',
        zipcode: '00000',
        geo: Geo(lat: '0', lng: '0'),
      );
      final updated = original.copyWith(address: newAddress);

      expect(updated.address.street, 'New Street');
      expect(updated.address.city, 'New City');
      expect(updated.name, original.name); // Не змінилось
    });
  });
}
