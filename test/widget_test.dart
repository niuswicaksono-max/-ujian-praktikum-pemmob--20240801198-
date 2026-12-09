import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uprak_pm/constants.dart';
import 'package:uprak_pm/main.dart';
import 'package:uprak_pm/state/settings_controller.dart';

import 'helpers.dart';

Future<void> openHome(WidgetTester tester) async {
  await tester.pumpWidget(UprakApp(
    events: makeController(),
    settings: SettingsController(),
  ));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Masuk Portal Kegiatan'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('judul AppBar memuat NIM (format Judul - NIM)', (tester) async {
    await openHome(tester);
    expect(
      find.descendant(
        of: find.byType(AppBar),
        matching: find.text('Kegiatan Kampus - $kNim'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('validasi form: nama mahasiswa tidak boleh kosong',
      (tester) async {
    await openHome(tester);
    await tester.tap(find.byKey(const Key('eventCard_1')));
    await tester.pumpAndSettle();

    final registerBtn = find.widgetWithText(FilledButton, 'Daftar');
    await tester.ensureVisible(registerBtn);
    await tester.tap(registerBtn);
    await tester.pumpAndSettle();

    expect(find.text('Masukkan nama mahasiswa'), findsOneWidget);
  });

  testWidgets('mendaftar dengan nama valid menampilkan SnackBar',
      (tester) async {
    await openHome(tester);
    await tester.tap(find.byKey(const Key('eventCard_1')));
    await tester.pumpAndSettle();

    await tester.enterText(
        find.byKey(const Key('studentNameField')), 'Genius Wicaksono');
    final registerBtn = find.widgetWithText(FilledButton, 'Daftar');
    await tester.ensureVisible(registerBtn);
    await tester.tap(registerBtn);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('Pendaftaran berhasil'), findsOneWidget);
  });
}
