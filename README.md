# Менеджер користувачів (User Manager)

Flutter-додаток для управління користувачами через REST API.

## 📋 Опис

Додаток реалізує повний CRUD (Create, Read, Update, Delete) функціонал для роботи з користувачами через [JSONPlaceholder API](https://jsonplaceholder.typicode.com/users).

## 🏗️ Архітектура проекту

```
lib/
├── main.dart                      # Точка входу додатку
├── models/
│   └── user.dart                  # Моделі даних: User, Address, Company, Geo
├── services/
│   └── api_service.dart           # HTTP-клієнт для взаємодії з API
├── screens/
│   ├── list_screen.dart           # Екран списку користувачів
│   ├── detail_screen.dart         # Екран деталей користувача
│   └── create_edit_screen.dart    # Екран створення/редагування
└── widgets/
    ├── item_card.dart             # Картка користувача
    ├── error_widget.dart          # Віджет відображення помилок
    └── skeleton_loader.dart       # Skeleton loading анімація
```

## 🚀 Функціональність

### 1. Список користувачів (GET /users)
- Відображення всіх користувачів у вигляді карток
- Показано: name, email, phone, company.name
- **Pull-to-refresh** для оновлення списку
- **Skeleton loading** під час завантаження
- **Пошук/фільтрація** за ім'ям користувача

### 2. Деталі користувача (GET /users/{id})
- Повна інформація про користувача
- Контактна інформація (email, phone, website)
- Адреса (street, suite, city, zipcode)
- Географічні координати (lat, lng)
- Інформація про компанію

### 3. Додавання користувача (POST /users)
- Форма з полями: name, email, phone, username, website, адреса, компанія
- Валідація email формату (regex)
- Валідація обов'язкових полів
- Відображення створеного користувача у списку

### 4. Редагування користувача (PUT /users/{id})
- Pre-fill форми існуючими даними
- Можливість змінити всі поля
- Оновлення користувача у списку після збереження

### 5. Видалення користувача (DELETE /users/{id})
- Confirmation dialog перед видаленням
- Оновлення списку після видалення
- SnackBar з підтвердженням

## 🛠️ Технічні деталі

- **HTTP клієнт:** пакет `http`
- **Парсинг JSON:** моделі з `fromJson` та `toJson`
- **Обробка помилок:** try-catch з відображенням помилок та можливістю retry
- **UI компоненти:**
  - `ListView` для відображення списку
  - `FutureBuilder` для асинхронних операцій
  - `CircularProgressIndicator` під час збереження
  - `FadeTransition` для skeleton loading
  - `RefreshIndicator` для pull-to-refresh
- **Архітектура:** розділення на models, services, screens, widgets

## 📦 Залежності

| Пакет | Версія | Призначення |
|-------|--------|-------------|
| `http` | ^1.2.1 | HTTP-запити до API |
| `cupertino_icons` | ^1.0.8 | Іконки |

## 🏃 Запуск

```bash
# Встановлення залежностей
flutter pub get

# Запуск додатку
flutter run

# Запуск тестів
flutter test
```

## 📱 API

Використовується безкоштовний REST API: https://jsonplaceholder.typicode.com

| Метод | Endpoint | Опис |
|-------|----------|------|
| GET | /users | Отримати всіх користувачів |
| GET | /users/{id} | Отримати користувача за ID |
| POST | /users | Створити нового користувача |
| PUT | /users/{id} | Оновити користувача |
| DELETE | /users/{id} | Видалити користувача |

> **Примітка:** JSONPlaceholder — це fake API. POST, PUT та DELETE запити обробляються сервером, але дані не зберігаються на сервері постійно.

