import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';

/// Сервіс для взаємодії з JSONPlaceholder API
class ApiService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  // Локальний кеш для збереження створених/редагованих користувачів
  static List<User>? _cachedUsers;
  static int _nextId = 11;

  static const Map<String, String> _defaultHeaders = {
    'Content-Type': 'application/json; charset=UTF-8',
  };

  /// GET /users — отримати список всіх користувачів
  Future<List<User>> getUsers() async {
    // Якщо є кеш — повертаємо його
    if (_cachedUsers != null) {
      return List.from(_cachedUsers!);
    }

    try {
      final response = await http.get(Uri.parse('$_baseUrl/users'));

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        _cachedUsers = jsonList.map((json) => User.fromJson(json)).toList();
        return List.from(_cachedUsers!);
      } else {
        throw Exception('Помилка завантаження: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Помилка з\'єднання: $e');
    }
  }

  /// GET /users/{id} — отримати деталі користувача
  Future<User> getUser(int id) async {
    final users = await getUsers();
    return users.firstWhere(
      (u) => u.id == id,
      orElse: () => throw Exception('Користувач не знайдений'),
    );
  }

  /// POST /users — створити нового користувача
  Future<User> createUser(User user) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/users'),
        headers: _defaultHeaders,
        body: json.encode(user.toJson()),
      );

      if (response.statusCode == 201) {
        // API повертає id: 11 для всіх, тому генеруємо унікальний
        final newUser = user.copyWith(id: _nextId++);
        _cachedUsers ??= [];
        _cachedUsers!.add(newUser);
        return newUser;
      } else {
        throw Exception('Помилка створення: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Помилка з\'єднання: $e');
    }
  }

  /// PUT /users/{id} — оновити користувача
  Future<User> updateUser(User user) async {
    try {
      // JSONPlaceholder підтримує тільки id 1-10
      final apiId = (user.id > 0 && user.id <= 10) ? user.id : 1;

      final response = await http.put(
        Uri.parse('$_baseUrl/users/$apiId'),
        headers: _defaultHeaders,
        body: json.encode(user.toJson()),
      );

      if (response.statusCode == 200) {
        // Оновлюємо в кеші
        if (_cachedUsers != null) {
          final index = _cachedUsers!.indexWhere((u) => u.id == user.id);
          if (index != -1) {
            _cachedUsers![index] = user;
          }
        }
        return user;
      } else {
        throw Exception('Помилка оновлення: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Помилка з\'єднання: $e');
    }
  }

  /// DELETE /users/{id} — видалити користувача
  Future<bool> deleteUser(int id) async {
    try {
      // JSONPlaceholder підтримує тільки id 1-10
      final apiId = (id > 0 && id <= 10) ? id : 1;

      final response = await http.delete(Uri.parse('$_baseUrl/users/$apiId'));

      if (response.statusCode == 200) {
        // Видаляємо з кешу
        _cachedUsers?.removeWhere((u) => u.id == id);
        return true;
      } else {
        throw Exception('Помилка видалення: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Помилка з\'єднання: $e');
    }
  }

  /// Очистити кеш (для pull-to-refresh)
  void clearCache() {
    _cachedUsers = null;
  }
}
