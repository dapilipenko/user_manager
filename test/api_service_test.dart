import 'package:flutter_test/flutter_test.dart';
import 'package:user_manager/services/api_service.dart';
import 'package:user_manager/models/user.dart';

void main() {
  group('ApiService.getUsers()', () {
    test('повертає список користувачів', () async {
      final apiService = ApiService();
      final users = await apiService.getUsers();

      expect(users, isA<List<User>>());
      expect(users.isNotEmpty, true);
    });
  });

  group('ApiService.getUser()', () {
    test('повертає користувача за id', () async {
      final apiService = ApiService();
      final users = await apiService.getUsers();

      if (users.isNotEmpty) {
        final user = await apiService.getUser(users.first.id);
        expect(user.id, users.first.id);
      }
    });

    test('кидає Exception якщо користувач не знайдений', () async {
      final apiService = ApiService();
      await apiService.getUsers();

      expect(() => apiService.getUser(99999), throwsException);
    });
  });

  group('ApiService.createUser()', () {
    test('створює нового користувача', () async {
      final apiService = ApiService();
      final initialUsers = await apiService.getUsers();
      final initialCount = initialUsers.length;

      final newUser = User(
        id: 0,
        name: 'Тест Користувач',
        username: 'testuser',
        email: 'test@example.com',
        phone: '+380001234567',
        website: '',
        address: Address(
          street: '',
          suite: '',
          city: 'Київ',
          zipcode: '',
          geo: Geo(lat: '0', lng: '0'),
        ),
        company: Company(name: '', catchPhrase: '', bs: ''),
      );

      final createdUser = await apiService.createUser(newUser);

      expect(createdUser.id, greaterThan(0));
      expect(createdUser.name, 'Тест Користувач');

      final users = await apiService.getUsers();
      expect(users.length, initialCount + 1);
    });
  });

  group('ApiService.updateUser()', () {
    test('оновлює існуючого користувача', () async {
      final apiService = ApiService();
      final users = await apiService.getUsers();

      if (users.isNotEmpty) {
        final user = users.first;
        final updatedUser = user.copyWith(name: 'Оновлене Імя');

        final result = await apiService.updateUser(updatedUser);

        expect(result.name, 'Оновлене Імя');
      }
    });

    test('кидає Exception якщо користувач не знайдений', () async {
      final apiService = ApiService();
      await apiService.getUsers();

      final fakeUser = User(
        id: 99999,
        name: 'Fake',
        username: '',
        email: '',
        phone: '',
        website: '',
        address: Address(
          street: '',
          suite: '',
          city: '',
          zipcode: '',
          geo: Geo(lat: '0', lng: '0'),
        ),
        company: Company(name: '', catchPhrase: '', bs: ''),
      );

      expect(() => apiService.updateUser(fakeUser), throwsException);
    });
  });

  group('ApiService.deleteUser()', () {
    test('видаляє користувача', () async {
      final apiService = ApiService();
      final users = await apiService.getUsers();

      if (users.isNotEmpty) {
        final userToDelete = users.first;
        final initialCount = users.length;

        final result = await apiService.deleteUser(userToDelete.id);

        expect(result, true);

        final updatedUsers = await apiService.getUsers();
        expect(updatedUsers.length, initialCount - 1);
      }
    });

    test('кидає Exception якщо користувач не знайдений', () async {
      final apiService = ApiService();
      await apiService.getUsers();

      expect(() => apiService.deleteUser(99999), throwsException);
    });
  });
}
