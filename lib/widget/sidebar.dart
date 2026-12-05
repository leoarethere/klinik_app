import 'package:flutter/material.dart';
import '../helpers/user_info.dart';
import '../theme/app_theme.dart';
import '../ui/beranda.dart';
import '../ui/login.dart';
import '../ui/poli_page.dart';
import '../ui/pegawai_page.dart';
import '../ui/pasien_page.dart';
import '../ui/widgets/animations.dart';

class Sidebar extends StatelessWidget {
  const Sidebar({super.key});

  Future<String?> _getUsername() async {
    final username = await UserInfo().getUsername();
    return username;
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          FutureBuilder<String?>(
            future: _getUsername(),
            builder: (context, snapshot) {
              final displayName = snapshot.data ?? 'Admin';
              return UserAccountsDrawerHeader(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.primaryDark, AppColors.primary],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                accountName: Text(
                  displayName,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                accountEmail: Text(
                  "${displayName.toLowerCase().replaceAll(' ', '')}@klinik.com",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withValues(alpha: 0.8),
                  ),
                ),
                currentAccountPicture: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white,
                      width: 2,
                    ),
                  ),
                  child: const CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.person,
                      size: 40,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              );
            },
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildMenuItem(
                  context,
                  icon: Icons.home,
                  title: "Beranda",
                  accent: AppColors.primary,
                  page: const Beranda(),
                ),
                _buildMenuItem(
                  context,
                  icon: Icons.local_hospital,
                  title: "Poli",
                  accent: AppColors.poli,
                  page: const PoliPage(),
                ),
                _buildMenuItem(
                  context,
                  icon: Icons.people,
                  title: "Pegawai",
                  accent: AppColors.pegawai,
                  page: const PegawaiPage(),
                ),
                _buildMenuItem(
                  context,
                  icon: Icons.account_box,
                  title: "Pasien",
                  accent: AppColors.pasien,
                  page: const PasienPage(),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.logout, color: AppColors.error),
            title: const Text(
              "Keluar",
              style: TextStyle(
                color: AppColors.error,
                fontWeight: FontWeight.w500,
              ),
            ),
            onTap: () async {
              await UserInfo().logout();
              if (!context.mounted) return;
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const Login()),
                (route) => false,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required Color accent,
    required Widget page,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: accent.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: accent, size: 22),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 16,
          color: AppColors.textPrimary,
        ),
      ),
      shape: const RoundedRectangleBorder(),
      onTap: () {
        Navigator.pushReplacement(
          context,
          PageTransition.slideFromRight(page),
        );
      },
    );
  }
}

