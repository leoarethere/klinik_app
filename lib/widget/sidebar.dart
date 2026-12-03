import 'package:flutter/material.dart';
import '../helpers/user_info.dart';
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
                decoration: BoxDecoration(
                  color: Colors.green,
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
                    color: Colors.white.withValues(alpha: 204),
                  ),
                ),
                currentAccountPicture: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.green,
                      width: 2,
                    ),
                  ),
                  child: const CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, size: 40, color: Colors.green),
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
                  page: const Beranda(),
                ),
                _buildMenuItem(
                  context,
                  icon: Icons.local_hospital,
                  title: "Poli",
                  page: const PoliPage(),
                ),
                _buildMenuItem(
                  context,
                  icon: Icons.people,
                  title: "Pegawai",
                  page: const PegawaiPage(),
                ),
                _buildMenuItem(
                  context,
                  icon: Icons.account_box,
                  title: "Pasien",
                  page: const PasienPage(),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text(
              "Keluar",
              style: TextStyle(color: Colors.red, fontWeight: FontWeight.w500),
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
    required Widget page,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.green[700]),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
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

