import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/api_service.dart';
import '../theme/app_colors.dart';

/// Екран створення та редагування користувача
class CreateEditScreen extends StatefulWidget {
  final User? user;

  const CreateEditScreen({super.key, this.user});

  bool get isEditing => user != null;

  @override
  State<CreateEditScreen> createState() => _CreateEditScreenState();
}

class _CreateEditScreenState extends State<CreateEditScreen> {
  final _formKey = GlobalKey<FormState>();
  final ApiService _apiService = ApiService();

  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _usernameController;
  late TextEditingController _websiteController;
  late TextEditingController _streetController;
  late TextEditingController _suiteController;
  late TextEditingController _cityController;
  late TextEditingController _zipcodeController;
  late TextEditingController _companyNameController;

  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    // Pre-fill форми існуючими даними при редагуванні
    _nameController = TextEditingController(text: widget.user?.name ?? '');
    _emailController = TextEditingController(text: widget.user?.email ?? '');
    _phoneController = TextEditingController(text: widget.user?.phone ?? '');
    _usernameController = TextEditingController(
      text: widget.user?.username ?? '',
    );
    _websiteController = TextEditingController(
      text: widget.user?.website ?? '',
    );
    _streetController = TextEditingController(
      text: widget.user?.address.street ?? '',
    );
    _suiteController = TextEditingController(
      text: widget.user?.address.suite ?? '',
    );
    _cityController = TextEditingController(
      text: widget.user?.address.city ?? '',
    );
    _zipcodeController = TextEditingController(
      text: widget.user?.address.zipcode ?? '',
    );
    _companyNameController = TextEditingController(
      text: widget.user?.company.name ?? '',
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _usernameController.dispose();
    _websiteController.dispose();
    _streetController.dispose();
    _suiteController.dispose();
    _cityController.dispose();
    _zipcodeController.dispose();
    _companyNameController.dispose();
    super.dispose();
  }

  /// Валідація email формату
  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email є обов\'язковим';
    }
    final emailRegex = RegExp(r'^[\w\-.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Невірний формат email';
    }
    return null;
  }

  /// Валідація обов'язкового поля
  String? _validateRequired(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName є обов\'язковим';
    }
    return null;
  }

  /// Збереження користувача (створення або оновлення)
  Future<void> _saveUser() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final user = User(
        id: widget.user?.id ?? 0,
        name: _nameController.text.trim(),
        username: _usernameController.text.trim(),
        email: _emailController.text.trim(),
        phone: _phoneController.text.trim(),
        website: _websiteController.text.trim(),
        address: Address(
          street: _streetController.text.trim(),
          suite: _suiteController.text.trim(),
          city: _cityController.text.trim(),
          zipcode: _zipcodeController.text.trim(),
          geo: widget.user?.address.geo ?? Geo(lat: '0', lng: '0'),
        ),
        company: Company(
          name: _companyNameController.text.trim(),
          catchPhrase: widget.user?.company.catchPhrase ?? '',
          bs: widget.user?.company.bs ?? '',
        ),
      );

      User result;
      if (widget.isEditing) {
        result = await _apiService.updateUser(user);
      } else {
        result = await _apiService.createUser(user);
      }

      if (mounted) {
        Navigator.pop(context, result);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Помилка: $e'),
            backgroundColor: AppColors.crimson,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.isEditing ? 'Редагувати користувача' : 'Новий користувач',
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Основна інформація
              _buildSectionTitle(
                context,
                'Основна інформація',
                Icons.person_outlined,
              ),
              const SizedBox(height: 8),
              _buildTextField(
                controller: _nameController,
                label: 'Ім\'я *',
                icon: Icons.person_outlined,
                validator: (v) => _validateRequired(v, 'Ім\'я'),
              ),
              const SizedBox(height: 12),
              _buildTextField(
                controller: _usernameController,
                label: 'Username',
                icon: Icons.alternate_email,
              ),
              const SizedBox(height: 12),
              _buildTextField(
                controller: _emailController,
                label: 'Email *',
                icon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
                validator: _validateEmail,
              ),
              const SizedBox(height: 12),
              _buildTextField(
                controller: _phoneController,
                label: 'Телефон *',
                icon: Icons.phone_outlined,
                keyboardType: TextInputType.phone,
                validator: (v) => _validateRequired(v, 'Телефон'),
              ),
              const SizedBox(height: 12),
              _buildTextField(
                controller: _websiteController,
                label: 'Веб-сайт',
                icon: Icons.language_outlined,
                keyboardType: TextInputType.url,
              ),
              const SizedBox(height: 24),

              // Адреса
              _buildSectionTitle(context, 'Адреса', Icons.location_on_outlined),
              const SizedBox(height: 8),
              _buildTextField(
                controller: _streetController,
                label: 'Вулиця',
                icon: Icons.home_outlined,
              ),
              const SizedBox(height: 12),
              _buildTextField(
                controller: _suiteController,
                label: 'Квартира',
                icon: Icons.apartment_outlined,
              ),
              const SizedBox(height: 12),
              _buildTextField(
                controller: _cityController,
                label: 'Місто',
                icon: Icons.location_city_outlined,
              ),
              const SizedBox(height: 12),
              _buildTextField(
                controller: _zipcodeController,
                label: 'Поштовий індекс',
                icon: Icons.markunread_mailbox_outlined,
              ),
              const SizedBox(height: 24),

              // Компанія
              _buildSectionTitle(context, 'Компанія', Icons.business_outlined),
              const SizedBox(height: 8),
              _buildTextField(
                controller: _companyNameController,
                label: 'Назва компанії',
                icon: Icons.business_center_outlined,
              ),
              const SizedBox(height: 32),

              // Кнопка збереження
              SizedBox(
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: _isLoading ? null : _saveUser,
                  icon: _isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Icon(widget.isEditing ? Icons.save : Icons.person_add),
                  label: Text(
                    _isLoading
                        ? 'Збереження...'
                        : (widget.isEditing
                              ? 'Зберегти зміни'
                              : 'Створити користувача'),
                    style: const TextStyle(fontSize: 16),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.orange,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  /// Заголовок секції форми
  Widget _buildSectionTitle(BuildContext context, String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: AppColors.purple, size: 22),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.purple,
          ),
        ),
      ],
    );
  }

  /// Побудова текстового поля форми
  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(labelText: label, prefixIcon: Icon(icon)),
    );
  }
}
