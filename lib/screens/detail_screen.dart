import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/user.dart';
import '../theme/app_colors.dart';

/// Екран з повною інформацією про користувача
class DetailScreen extends StatelessWidget {
  final User user;

  const DetailScreen({super.key, required this.user});

  /// Відкрити координати на карті Google Maps
  Future<void> _openMap() async {
    final lat = user.address.geo.lat;
    final lng = user.address.geo.lng;
    final url = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=$lat,$lng',
    );

    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(user.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Аватар та ім'я
            CircleAvatar(
              radius: 48,
              backgroundColor: AppColors.purple,
              child: Text(
                user.name.isNotEmpty ? user.name[0].toUpperCase() : '?',
                style: const TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              user.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.darkNavy,
              ),
              textAlign: TextAlign.center,
            ),
            Text(
              '@${user.username}',
              style: const TextStyle(fontSize: 16, color: AppColors.crimson),
            ),
            const SizedBox(height: 24),

            // Контактна інформація
            _buildSectionCard(
              context,
              title: 'Контактна інформація',
              icon: Icons.contact_mail_outlined,
              children: [
                _buildInfoRow(Icons.email_outlined, 'Email', user.email),
                _buildInfoRow(Icons.phone_outlined, 'Телефон', user.phone),
                _buildInfoRow(
                  Icons.language_outlined,
                  'Веб-сайт',
                  user.website,
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Адреса
            _buildSectionCard(
              context,
              title: 'Адреса',
              icon: Icons.location_on_outlined,
              children: [
                _buildInfoRow(
                  Icons.home_outlined,
                  'Вулиця',
                  user.address.street,
                ),
                _buildInfoRow(
                  Icons.apartment_outlined,
                  'Квартира',
                  user.address.suite,
                ),
                _buildInfoRow(
                  Icons.location_city_outlined,
                  'Місто',
                  user.address.city,
                ),
                _buildInfoRow(
                  Icons.markunread_mailbox_outlined,
                  'Поштовий індекс',
                  user.address.zipcode,
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Географічні координати з картою
            _buildMapCard(context),
            const SizedBox(height: 12),

            // Компанія
            _buildSectionCard(
              context,
              title: 'Компанія',
              icon: Icons.business_outlined,
              children: [
                _buildInfoRow(
                  Icons.business_center_outlined,
                  'Назва',
                  user.company.name,
                ),
                _buildInfoRow(
                  Icons.format_quote_outlined,
                  'Слоган',
                  user.company.catchPhrase,
                ),
                _buildInfoRow(
                  Icons.work_outline,
                  'Діяльність',
                  user.company.bs,
                ),
              ],
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  /// Побудова секції з заголовком у вигляді картки
  Widget _buildSectionCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: AppColors.purple),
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
            ),
            Divider(
              height: 20,
              color: AppColors.purple.withValues(alpha: 0.15),
            ),
            ...children,
          ],
        ),
      ),
    );
  }

  /// Рядок з іконкою, підписом та значенням
  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: AppColors.orange),
          const SizedBox(width: 8),
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                color: AppColors.darkNavy.withValues(alpha: 0.6),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 14, color: AppColors.darkNavy),
            ),
          ),
        ],
      ),
    );
  }

  /// Картка з картою та координатами
  Widget _buildMapCard(BuildContext context) {
    final lat = user.address.geo.lat;
    final lng = user.address.geo.lng;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.map_outlined, color: AppColors.purple),
                const SizedBox(width: 8),
                const Text(
                  'Географічні координати',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.purple,
                  ),
                ),
              ],
            ),
            Divider(
              height: 20,
              color: AppColors.purple.withValues(alpha: 0.15),
            ),
            _buildInfoRow(Icons.north_outlined, 'Широта (lat)', lat),
            _buildInfoRow(Icons.east_outlined, 'Довгота (lng)', lng),
            const SizedBox(height: 12),

            // Кнопка для відкриття карти
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _openMap,
                icon: const Icon(Icons.map),
                label: const Text('Відкрити на карті'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.orange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),

            // Прев'ю карти (статичне зображення)
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Container(
                height: 150,
                width: double.infinity,
                color: AppColors.purpleLight,
                child: Stack(
                  children: [
                    // Фон карти
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            AppColors.purpleLight,
                            AppColors.orangeLight,
                          ],
                        ),
                      ),
                    ),
                    // Іконка маркера
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.location_on,
                            size: 48,
                            color: AppColors.crimson,
                          ),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.1),
                                  blurRadius: 4,
                                ),
                              ],
                            ),
                            child: Text(
                              '$lat, $lng',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: AppColors.darkNavy,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
