import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:user_manager/main.dart';
import 'package:user_manager/screens/detail_screen.dart';
import 'package:user_manager/screens/create_edit_screen.dart';
import 'package:user_manager/widgets/item_card.dart';
import 'package:user_manager/widgets/error_widget.dart';
import 'package:user_manager/widgets/skeleton_loader.dart';
import 'helpers/test_data.dart';

void main() {
  // ═══════════════════════════════════════════
  // ItemCard Widget
  // ═══════════════════════════════════════════
  group('ItemCard Widget', () {
    testWidgets('відображає name, email, phone, company', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ItemCard(
              user: TestData.testUser,
              onTap: () {},
              onEdit: () {},
              onDelete: () {},
            ),
          ),
        ),
      );

      // Перевіряємо відображення даних
      expect(find.text('Leanne Graham'), findsOneWidget);
      expect(find.text('Sincere@april.biz'), findsOneWidget);
      expect(find.text('1-770-736-8031 x56442'), findsOneWidget);
      expect(find.text('Romaguera-Crona'), findsOneWidget);
    });

    testWidgets('показує першу літеру імені в аватарі', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ItemCard(
              user: TestData.testUser,
              onTap: () {},
              onEdit: () {},
              onDelete: () {},
            ),
          ),
        ),
      );

      expect(find.text('L'), findsOneWidget); // Перша літера "Leanne"
    });

    testWidgets('натискання на картку викликає onTap', (tester) async {
      bool tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ItemCard(
              user: TestData.testUser,
              onTap: () => tapped = true,
              onEdit: () {},
              onDelete: () {},
            ),
          ),
        ),
      );

      await tester.tap(find.byType(ItemCard));
      expect(tapped, true);
    });

    testWidgets('кнопка редагування викликає onEdit', (tester) async {
      bool editTapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ItemCard(
              user: TestData.testUser,
              onTap: () {},
              onEdit: () => editTapped = true,
              onDelete: () {},
            ),
          ),
        ),
      );

      await tester.tap(find.byIcon(Icons.edit_outlined));
      expect(editTapped, true);
    });

    testWidgets('кнопка видалення викликає onDelete', (tester) async {
      bool deleteTapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ItemCard(
              user: TestData.testUser,
              onTap: () {},
              onEdit: () {},
              onDelete: () => deleteTapped = true,
            ),
          ),
        ),
      );

      await tester.tap(find.byIcon(Icons.delete_outlined));
      expect(deleteTapped, true);
    });
  });

  // ═══════════════════════════════════════════
  // ErrorDisplayWidget
  // ═══════════════════════════════════════════
  group('ErrorDisplayWidget', () {
    testWidgets('відображає повідомлення про помилку', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ErrorDisplayWidget(
              message: 'Немає інтернету',
              onRetry: () {},
            ),
          ),
        ),
      );

      expect(find.text('Щось пішло не так'), findsOneWidget);
      expect(find.text('Немає інтернету'), findsOneWidget);
      expect(find.text('Спробувати знову'), findsOneWidget);
      expect(find.byIcon(Icons.error_outline), findsOneWidget);
    });

    testWidgets('кнопка retry викликає onRetry', (tester) async {
      bool retried = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ErrorDisplayWidget(
              message: 'Помилка',
              onRetry: () => retried = true,
            ),
          ),
        ),
      );

      await tester.tap(find.text('Спробувати знову'));
      expect(retried, true);
    });
  });

  // ═══════════════════════════════════════════
  // SkeletonLoader Widget
  // ═══════════════════════════════════════════
  group('SkeletonLoader Widget', () {
    testWidgets('відображає 6 skeleton карток', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: SkeletonLoader())),
      );

      // Має бути 6 Card віджетів (skeleton placeholders)
      expect(find.byType(Card), findsNWidgets(6));
    });

    testWidgets('містить CircleAvatar placeholders', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: SkeletonLoader())),
      );

      expect(find.byType(CircleAvatar), findsNWidgets(6));
    });
  });

  // ═══════════════════════════════════════════
  // DetailScreen
  // ═══════════════════════════════════════════
  group('DetailScreen', () {
    testWidgets('відображає повну інформацію про користувача', (tester) async {
      await tester.pumpWidget(
        MaterialApp(home: DetailScreen(user: TestData.testUser)),
      );

      // Ім'я та username
      expect(find.text('Leanne Graham'), findsWidgets);
      expect(find.text('@Bret'), findsOneWidget);

      // Контактна інформація
      expect(find.text('Sincere@april.biz'), findsOneWidget);
      expect(find.text('1-770-736-8031 x56442'), findsOneWidget);
      expect(find.text('hildegard.org'), findsOneWidget);

      // Адреса
      expect(find.text('Kulas Light'), findsOneWidget);
      expect(find.text('Apt. 556'), findsOneWidget);
      expect(find.text('Gwenborough'), findsOneWidget);
      expect(find.text('92998-3874'), findsOneWidget);
    });

    testWidgets('відображає географічні координати', (tester) async {
      await tester.pumpWidget(
        MaterialApp(home: DetailScreen(user: TestData.testUser)),
      );

      // Прокрутимо вниз, щоб побачити координати
      await tester.drag(
        find.byType(SingleChildScrollView),
        const Offset(0, -300),
      );
      await tester.pumpAndSettle();

      expect(find.text('-37.3159'), findsOneWidget);
      expect(find.text('81.1496'), findsOneWidget);
    });

    testWidgets('відображає інформацію про компанію', (tester) async {
      await tester.pumpWidget(
        MaterialApp(home: DetailScreen(user: TestData.testUser)),
      );

      await tester.drag(
        find.byType(SingleChildScrollView),
        const Offset(0, -500),
      );
      await tester.pumpAndSettle();

      expect(find.text('Romaguera-Crona'), findsOneWidget);
      expect(
        find.text('Multi-layered client-server neural-net'),
        findsOneWidget,
      );
      expect(find.text('harness real-time e-markets'), findsOneWidget);
    });

    testWidgets('відображає секції з заголовками', (tester) async {
      await tester.pumpWidget(
        MaterialApp(home: DetailScreen(user: TestData.testUser)),
      );

      expect(find.text('Контактна інформація'), findsOneWidget);
      expect(find.text('Адреса'), findsOneWidget);
    });
  });

  // ═══════════════════════════════════════════
  // CreateEditScreen — Створення
  // ═══════════════════════════════════════════
  group('CreateEditScreen — Create mode', () {
    testWidgets('показує заголовок "Новий користувач"', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: CreateEditScreen()));

      expect(find.text('Новий користувач'), findsOneWidget);
    });

    testWidgets('показує порожні поля форми', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: CreateEditScreen()));

      // Перевіряємо наявність полів
      expect(find.byType(TextFormField), findsWidgets);
      expect(find.text('Створити користувача'), findsOneWidget);
    });

    testWidgets('валідація не пропускає порожні обов\'язкові поля', (
      tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: CreateEditScreen()));

      // Прокрутимо вниз до кнопки збереження
      await tester.drag(
        find.byType(SingleChildScrollView),
        const Offset(0, -600),
      );
      await tester.pumpAndSettle();

      // Натискаємо кнопку збереження без заповнення полів
      await tester.tap(find.text('Створити користувача'));
      await tester.pumpAndSettle();

      // Повинні з'явитися повідомлення валідації
      expect(find.textContaining('обов\'язковим'), findsWidgets);
    });

    testWidgets('валідація показує помилку для невалідного email', (
      tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: CreateEditScreen()));

      // Заповнюємо ім'я та телефон (обов'язкові)
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Ім\'я *'),
        'Test User',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Телефон *'),
        '123456',
      );

      // Вводимо невалідний email
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Email *'),
        'invalid-email',
      );

      // Прокрутимо вниз до кнопки
      await tester.scrollUntilVisible(
        find.text('Створити користувача'),
        200,
        scrollable: find.byType(Scrollable),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Створити користувача'));
      await tester.pumpAndSettle();

      // Прокрутимо вгору, щоб побачити помилку валідації email
      await tester.scrollUntilVisible(
        find.text('Невірний формат email'),
        -200,
        scrollable: find.byType(Scrollable),
      );
      await tester.pumpAndSettle();

      expect(find.text('Невірний формат email'), findsOneWidget);
    });

    testWidgets('показує секції форми з заголовками', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: CreateEditScreen()));

      expect(find.text('Основна інформація'), findsOneWidget);
      expect(find.text('Адреса'), findsOneWidget);
    });
  });

  // ═══════════════════════════════════════════
  // CreateEditScreen — Редагування
  // ═══════════════════════════════════════════
  group('CreateEditScreen — Edit mode', () {
    testWidgets('показує заголовок "Редагувати користувача"', (tester) async {
      await tester.pumpWidget(
        MaterialApp(home: CreateEditScreen(user: TestData.testUser)),
      );

      expect(find.text('Редагувати користувача'), findsOneWidget);
    });

    testWidgets('pre-fill полів існуючими даними', (tester) async {
      await tester.pumpWidget(
        MaterialApp(home: CreateEditScreen(user: TestData.testUser)),
      );

      // Поля мають бути заповнені даними користувача
      expect(find.text('Leanne Graham'), findsOneWidget);
      expect(find.text('Sincere@april.biz'), findsOneWidget);
      expect(find.text('1-770-736-8031 x56442'), findsOneWidget);
      expect(find.text('Bret'), findsOneWidget);
    });

    testWidgets('кнопка показує "Зберегти зміни"', (tester) async {
      await tester.pumpWidget(
        MaterialApp(home: CreateEditScreen(user: TestData.testUser)),
      );

      await tester.drag(
        find.byType(SingleChildScrollView),
        const Offset(0, -600),
      );
      await tester.pumpAndSettle();

      expect(find.text('Зберегти зміни'), findsOneWidget);
    });
  });

  // ═══════════════════════════════════════════
  // MyApp — запуск додатку
  // ═══════════════════════════════════════════
  group('MyApp', () {
    testWidgets('запускається без помилок', (tester) async {
      await tester.pumpWidget(const MyApp());
      // Додаток повинен запуститися з заголовком
      expect(find.text('Менеджер користувачів'), findsOneWidget);
    });

    testWidgets('має FAB для додавання користувача', (tester) async {
      await tester.pumpWidget(const MyApp());
      expect(find.byType(FloatingActionButton), findsOneWidget);
      expect(find.byIcon(Icons.person_add), findsOneWidget);
    });

    testWidgets('має кнопку пошуку в AppBar', (tester) async {
      await tester.pumpWidget(const MyApp());
      expect(find.byIcon(Icons.search), findsOneWidget);
    });
  });
}
