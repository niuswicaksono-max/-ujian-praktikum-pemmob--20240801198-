import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

void main() {
  test('alur muat awal: storage kosong -> ambil 5 data API lalu simpan',
      () async {
    final c = makeController();
    await c.init();
    expect(c.events.length, 5);
    expect(c.registeredCount, 0);
  });

  test('jumlah isRegistered == true setelah daftar dan batal daftar', () async {
    final api = FakeApi();
    final c = makeController(api: api);
    await c.init();

    await c.register(1, 'Genius');
    expect(c.registeredCount, 1);
    await c.register(2, 'Genius');
    expect(c.registeredCount, 2);
    expect(api.postCount, 2);

    await c.cancelRegistration(1);
    expect(c.registeredCount, 1);
    await c.cancelRegistration(2);
    expect(c.registeredCount, 0);
  });

  test('pendaftaran menyimpan koordinat lokasi', () async {
    final c = makeController();
    await c.init();
    await c.register(1, 'Genius');
    final e = c.byId(1)!;
    expect(e.latitude, 6.1754);
    expect(e.longitude, 106.8272);
    expect(e.studentName, 'Genius');
  });
}
