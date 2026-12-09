import 'package:flutter_test/flutter_test.dart';
import 'package:pm_tugas_07_4243250038/models/tugas.dart';

void main() {
  test('tambah tugas menambah total dan jumlahAktif', () {
    final m = TugasModel();
    final awal = m.total;
    m.tambah(TugasKuliah(
      judul: 'Tugas Baru',
      mataKuliah: 'Mobile',
      tenggat: DateTime(2026, 12, 25),
    ));
    expect(m.total, awal + 1);
    expect(m.jumlahAktif, 2);
  });

  test('tandai selesai mengubah persentase', () {
    final m = TugasModel();
    m.tandaiSelesai(0);
    expect(m.daftar[0].selesai, true);
    expect(m.jumlahSelesai, 2);
  });

  test('hapus tugas mengurangi total dan notify', () {
    final m = TugasModel();
    var notifikasi = 0;
    m.addListener(() => notifikasi++);
    m.hapus(0);
    expect(m.total, 2);
    expect(notifikasi, 1);
  });
}