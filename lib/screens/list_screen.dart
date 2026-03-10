import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/api_service.dart';
import '../widgets/item_card.dart';
import '../widgets/error_widget.dart';
import '../widgets/skeleton_loader.dart';
import '../theme/app_colors.dart';
import 'detail_screen.dart';
import 'create_edit_screen.dart';

/// Екран списку користувачів з пошуком та pull-to-refresh
class ListScreen extends StatefulWidget {
  const ListScreen({super.key});

  @override
  State<ListScreen> createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {
  final ApiService _apiService = ApiService();
  late Future<List<User>> _usersFuture;
  List<User> _allUsers = [];
  List<User> _filteredUsers = [];
  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    _usersFuture = _loadUsers();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// Завантаження списку користувачів
  Future<List<User>> _loadUsers() async {
    final users = await _apiService.getUsers();
    _allUsers = users;
    _filteredUsers = users;
    return users;
  }

  /// Оновлення списку (pull-to-refresh)
  Future<void> _refreshUsers() async {
    setState(() {
      _usersFuture = _loadUsers();
      _searchController.clear();
      _isSearching = false;
    });
  }

  /// Фільтрація користувачів по імені
  void _filterUsers(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredUsers = _allUsers;
      } else {
        _filteredUsers = _allUsers
            .where(
              (user) => user.name.toLowerCase().contains(query.toLowerCase()),
            )
            .toList();
      }
    });
  }

  /// Діалог підтвердження видалення
  Future<void> _confirmDelete(User user) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(
          'Підтвердження видалення',
          style: TextStyle(color: AppColors.darkNavy),
        ),
        content: Text(
          'Ви впевнені, що хочете видалити користувача "${user.name}"?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            style: TextButton.styleFrom(foregroundColor: AppColors.darkNavy),
            child: const Text('Скасувати'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: AppColors.crimson),
            child: const Text('Видалити'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      try {
        await _apiService.deleteUser(user.id);
        setState(() {
          _allUsers.removeWhere((u) => u.id == user.id);
          _filteredUsers.removeWhere((u) => u.id == user.id);
        });
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Користувача "${user.name}" видалено'),
              backgroundColor: AppColors.purple,
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Помилка видалення: $e'),
              backgroundColor: AppColors.crimson,
            ),
          );
        }
      }
    }
  }

  /// Перехід до екрану створення користувача
  Future<void> _navigateToCreate() async {
    final result = await Navigator.push<User>(
      context,
      MaterialPageRoute(builder: (context) => const CreateEditScreen()),
    );

    if (result != null && mounted) {
      // Перезавантажуємо дані з сервісу, щоб отримати актуальний список
      final users = await _apiService.getUsers();
      setState(() {
        _allUsers = users;
        _filterUsers(_searchController.text);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Користувача "${result.name}" створено'),
          backgroundColor: AppColors.purple,
        ),
      );
    }
  }

  /// Перехід до екрану редагування
  Future<void> _navigateToEdit(User user) async {
    final result = await Navigator.push<User>(
      context,
      MaterialPageRoute(builder: (context) => CreateEditScreen(user: user)),
    );

    if (result != null && mounted) {
      // Перезавантажуємо дані з сервісу, щоб отримати актуальний список
      final users = await _apiService.getUsers();
      setState(() {
        _allUsers = users;
        _filterUsers(_searchController.text);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Користувача "${result.name}" оновлено'),
          backgroundColor: AppColors.purple,
        ),
      );
    }
  }

  /// Перехід до деталей користувача
  void _navigateToDetail(User user) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => DetailScreen(user: user)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: _isSearching
            ? TextField(
                controller: _searchController,
                autofocus: true,
                decoration: InputDecoration(
                  hintText: 'Пошук за ім\'ям...',
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  filled: false,
                  hintStyle: TextStyle(
                    color: Colors.white.withValues(alpha: 0.7),
                  ),
                  contentPadding: EdgeInsets.zero,
                ),
                style: const TextStyle(color: Colors.white, fontSize: 18),
                cursorColor: AppColors.orange,
                onChanged: _filterUsers,
              )
            : const Text('Менеджер користувачів'),
        actions: [
          IconButton(
            icon: Icon(_isSearching ? Icons.close : Icons.search),
            onPressed: () {
              setState(() {
                if (_isSearching) {
                  _searchController.clear();
                  _filteredUsers = _allUsers;
                }
                _isSearching = !_isSearching;
              });
            },
            tooltip: _isSearching ? 'Закрити пошук' : 'Пошук',
          ),
        ],
      ),
      body: FutureBuilder<List<User>>(
        future: _usersFuture,
        builder: (context, snapshot) {
          // Стан завантаження — skeleton loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const SkeletonLoader();
          }

          // Стан помилки
          if (snapshot.hasError) {
            return ErrorDisplayWidget(
              message: snapshot.error.toString(),
              onRetry: _refreshUsers,
            );
          }

          // Порожній список
          if (_filteredUsers.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.people_outline, size: 64, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    _searchController.text.isNotEmpty
                        ? 'Користувачів не знайдено'
                        : 'Список порожній',
                    style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                  ),
                ],
              ),
            );
          }

          // Список користувачів з pull-to-refresh
          return RefreshIndicator(
            onRefresh: _refreshUsers,
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: _filteredUsers.length,
              itemBuilder: (context, index) {
                final user = _filteredUsers[index];
                return ItemCard(
                  user: user,
                  onTap: () => _navigateToDetail(user),
                  onEdit: () => _navigateToEdit(user),
                  onDelete: () => _confirmDelete(user),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToCreate,
        tooltip: 'Додати користувача',
        child: const Icon(Icons.person_add),
      ),
    );
  }
}
