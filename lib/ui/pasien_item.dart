import 'package:flutter/material.dart';
import '../model/pasien.dart';
import 'pasien_detail.dart';
import '../ui/widgets/animations.dart';
import '../theme/app_theme.dart';

class PasienItem extends StatelessWidget {
  final Pasien pasien;

  /// Dipanggil setelah kembali dari halaman detail supaya daftar bisa
  /// memuat ulang jika data diubah atau dihapus.
  final VoidCallback? onChanged;

  const PasienItem({super.key, required this.pasien, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        await Navigator.push(
          context,
          PageTransition.slideFromRight(PasienDetail(pasien: pasien)),
        );
        onChanged?.call();
      },
      child: Card(
        elevation: 3,
        shadowColor: AppColors.pasien.withValues(alpha: 0.12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.all(16),
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.pasien.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.person,
              color: AppColors.pasien,
              size: 28,
            ),
          ),
          title: Text(
            pasien.nama,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          subtitle: Text(
            "RM: ${pasien.nomorRm}",
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
            ),
          ),
          trailing: const Icon(
            Icons.chevron_right,
            color: Colors.grey,
          ),
        ),
      ),
    );
  }
}

