// Relawan di HP yang belum disiapkan dari HP admin: tombol setor tidak
// tersedia, tetapi ada penjelasan (tidak hilang diam-diam).

import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/relawan_session.dart';
import 'package:flutter_application_1/services/perangkat_service.dart';
import 'package:flutter_application_1/services/session_service.dart';
import 'package:flutter_application_1/theme/app_theme.dart';
import 'package:flutter_application_1/widgets/kirim_ke_admin_button.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<void> tampil(WidgetTester t) => t.pumpWidget(MaterialApp(
        theme: AppTheme.dark,
        home: const Scaffold(body: SingleChildScrollView(child: KirimKeAdminButton())),
      ));

  setUp(() => SessionService.instance.startRelawan(
      const RelawanSession(nama: 'Andi', relawanId: 1, poskoId: 1, posko: 'Desa A')));
  tearDown(() => PerangkatService.anggota.value = false);

  testWidgets('HP belum disiapkan: penjelasan, bukan tombol', (t) async {
    PerangkatService.anggota.value = false;
    await tampil(t);
    expect(find.textContaining('belum disiapkan'), findsOneWidget);
    expect(find.text('KIRIM DATA KE ADMIN (BLUETOOTH)'), findsNothing);
  });

  testWidgets('HP Anggota: tombol setor tampil', (t) async {
    PerangkatService.anggota.value = true;
    await tampil(t);
    expect(find.text('KIRIM DATA KE ADMIN (BLUETOOTH)'), findsOneWidget);
    expect(find.textContaining('belum disiapkan'), findsNothing);
  });
}
