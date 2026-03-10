import 'dart:convert';
import 'package:user_manager/models/user.dart';

/// Sanitized helper test data — detailed test records removed for privacy/cleanup.
/// Этот файл предоставляет ту же внешнюю API, но возвращает минимальные/пустые значения.
class TestData {
  TestData._();

  // ─── JSON відповіді (санитизировано) ───
  static String get usersJsonResponse => json.encode(usersJsonList);
  static String get singleUserJsonResponse =>
      json.encode(usersJsonList.isNotEmpty ? usersJsonList[0] : {});
  static String get createUserJsonResponse => json.encode({});
  static String get updateUserJsonResponse => json.encode({});
  static String get deleteJsonResponse => json.encode({});

  // ─── JSON списки (пусті) ───
  static List<Map<String, dynamic>> get usersJsonList => [];

  // ─── Об'єкти моделі (мінімальні заглушки) ───
  static User get testUser => User(
    id: 0,
    name: '',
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

  static User get newUser => testUser;

  static User get minimalUser => testUser;

  // ─── Дані для валідації email (порожні списки) ───
  static List<String> get validEmails => [];
  static List<String> get invalidEmails => [];

  // ─── Пошукові запити та очікувана кількість результатів (порожня) ───
  static Map<String, int> get searchQueries => {};
}
