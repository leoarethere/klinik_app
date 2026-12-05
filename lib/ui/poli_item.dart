import 'package:flutter/material.dart';
import '../model/poli.dart';
import 'poli_detail.dart';
import '../ui/widgets/animations.dart';
import '../theme/app_theme.dart';

class PoliItem extends StatelessWidget {
  final Poli poli;

  /// Dipanggil setelah kembali dari halaman detail supaya daftar bisa
  /// memuat ulang jika data diubah atau dihapus.
  final VoidCallback? onChanged;

  const PoliItem({super.key, required this.poli, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        await Navigator.push(
          context,
          PageTransition.slideFromRight(PoliDetail(poli: poli)),
        );
        onChanged?.call();
      },
      child: Card(
        elevation: 3,
        shadowColor: AppColors.poli.withValues(alpha: 0.12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.all(16),
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.poli.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.local_hospital,
              color: AppColors.poli,
              size: 28,
            ),
          ),
          title: Text(
            poli.namaPoli,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          subtitle: Text(
            "ID: ${poli.id ?? '-'}",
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

