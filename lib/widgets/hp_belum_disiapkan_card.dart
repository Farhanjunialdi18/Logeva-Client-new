// ============================================================
// hp_belum_disiapkan_card.dart
// Relawan login di HP yang BUKAN HP Anggota (belum disiapkan dari file
// kiriman admin, misal HP baru / baru dikosongkan / akun dibuat langsung di
// HP ini). Tombol KIRIM DATA KE ADMIN tidak tersedia di HP seperti ini,
// karena HP admin hanya menerima setoran dari HP yang disiapkan darinya.
// Kartu ini menjelaskan kenapa & langkah yang benar (tidak lagi hilang diam-diam).
// ============================================================

import 'package:flutter/material.dart';

import '../services/perangkat_service.dart';
import '../services/session_service.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class HpBelumDisiapkanCard extends StatelessWidget {
  /// true = versi satu baris (halaman Pengungsi / Logistik).
  final bool ringkas;

  const HpBelumDisiapkanCard({super.key, this.ringkas = false});

  /// Tampil hanya untuk relawan yang login di HP bukan HP Anggota.
  static bool get perlu =>
      !PerangkatService.isAnggota && SessionService.instance.relawan != null;

  @override
  Widget build(BuildContext context) {
    if (!perlu) return const SizedBox.shrink();
    final p = AppPalette.of(context);
    final teks = ringkas
        ? 'Tombol KIRIM DATA KE ADMIN tidak tersedia: HP ini belum disiapkan dari '
            'HP admin. Lihat penjelasan di Beranda.'
        : 'HP ini BELUM DISIAPKAN dari HP admin, jadi data tidak bisa disetor ke admin '
            '(tombol KIRIM DATA KE ADMIN tidak muncul).\n\n'
            '• Kalau ini HP admin yang dipinjam: data yang dicatat di sini sudah '
            'langsung ada di admin, tidak perlu disetor.\n'
            '• Kalau ini HP pribadi relawan: minta admin membuka Relawan → nama Anda '
            '→ BAGIKAN KE HP RELAWAN, lalu ketuk file yang diterima → Buka dengan '
            'LOGEVA → YA, SINKRONKAN. Setelah itu tombol setor muncul.\n\n'
            'Data yang terlanjur dicatat di HP ini tidak ikut pindah; catat ulang '
            'setelah HP disiapkan.';

    return Padding(
      padding: EdgeInsets.only(bottom: ringkas ? 14 : 24),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.sun.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.sun.withValues(alpha: 0.5)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.phonelink_off_rounded, color: AppColors.sun),
            const SizedBox(width: 10),
            Expanded(
              child: Text(teks,
                  style: AppTextStyles.small(p).copyWith(color: p.textPrimary)),
            ),
          ],
        ),
      ),
    );
  }
}
