import 'package:flutter/foundation.dart';

class TugasKuliah {
  final String judul;
  final String mataKuliah;
  final DateTime tenggat;
  final bool selesai;

  const TugasKuliah({
    required this.judul,
    required this.mataKuliah,
    required this.tenggat,
    this.selesai = false,
  });

  TugasKuliah copyWith({bool? selesai}) {
    return TugasKuliah(
      judul: judul,
      mataKuliah: mataKuliah,
      tenggat: tenggat,
      selesai: selesai ?? this.selesai,
    );
  }
}

class TugasModel extends ChangeNotifier {
  final List<TugasKuliah> _daftar = [
    TugasKuliah(
      judul: 'Laporan Praktikum Mobile',
      mataKuliah: 'Pemrograman Mobile',
      tenggat: DateTime(2026, 12, 12),
    ),
    TugasKuliah(
      judul: 'Critical Book Review',
      mataKuliah: 'Pemrograman Mobile',
      tenggat: DateTime(2026, 12, 10),
      selesai: true,
    ),
    TugasKuliah(
      judul: 'Tugas Basis Data',
      mataKuliah: 'Basis Data',
      tenggat: DateTime(2026, 12, 15),
    ),
  ];

  List<TugasKuliah> get daftar => List.unmodifiable(_daftar);
  int get total => _daftar.length;
  int get jumlahSelesai => _daftar.where((t) => t.selesai).length;
  int get jumlahAktif => total - jumlahSelesai;
  double get persenSelesai => total == 0 ? 0 : jumlahSelesai / total * 100;

  void tambah(TugasKuliah tugas) {
    _daftar.add(tugas);
    notifyListeners();
  }

  void tandaiSelesai(int index) {
    _daftar[index] = _daftar[index].copyWith(
      selesai: !_daftar[index].selesai,
    );
    notifyListeners();
  }

  void hapus(int index) {
    _daftar.removeAt(index);
    notifyListeners();
  }
}