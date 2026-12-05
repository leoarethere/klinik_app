import 'package:flutter/material.dart';
import '../model/pegawai.dart';
import 'pegawai_detail.dart';
import '../ui/widgets/animations.dart';
import '../theme/app_theme.dart';

class PegawaiItem extends StatelessWidget {
  final Pegawai pegawai;

  /// Dipanggil setelah kembali dari halaman detail supaya daftar bisa
  /// memuat ulang jika data diubah atau dihapus.
  final VoidCallback? onChanged;

  const PegawaiItem({super.key, required this.pegawai, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        await Navigator.push(
          context,
          PageTransition.slideFromRight(PegawaiDetail(pegawai: pegawai)),
        );
        onChanged?.call();
      },
      child: Card(
        elevation: 3,
        shadowColor: AppColors.pegawai.withValues(alpha: 0.12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.all(16),
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.pegawai.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.person,
              color: AppColors.pegawai,
              size: 28,
            ),
          ),
          title: Text(
            pegawai.nama,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          subtitle: Text(
            "NIP: ${pegawai.nip}",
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

