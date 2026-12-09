import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../models/tugas.dart';

class HalamanForm extends StatefulWidget {
  const HalamanForm({super.key});
  @override
  State<HalamanForm> createState() => _HalamanFormState();
}

class _HalamanFormState extends State<HalamanForm> {
  late final TextEditingController _judulController;
  late final TextEditingController _matkulController;
  DateTime _tenggat = DateTime(2026, 12, 20);

  @override
  void initState() {
    super.initState();
    // Controller dibuat sekali di initState
    _judulController = TextEditingController();
    _matkulController = TextEditingController(text: 'Pemrograman Mobile');
  }

  @override
  void dispose() {
    // Wajib dibuang di dispose biar nggak bocor memori
    _judulController.dispose();
    _matkulController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Tugas')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _judulController,
              decoration: const InputDecoration(
                labelText: 'Judul Tugas',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _matkulController,
              decoration: const InputDecoration(
                labelText: 'Mata Kuliah',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Tenggat: ${_tenggat.day}/${_tenggat.month}/${_tenggat.year}',
                  ),
                ),
                TextButton(
                  onPressed: () async {
                    final pilih = await showDatePicker(
                      context: context,
                      firstDate: DateTime(2026),
                      lastDate: DateTime(2027),
                      initialDate: _tenggat,
                    );
                    if (pilih != null) setState(() => _tenggat = pilih);
                  },
                  child: const Text('Pilih Tanggal'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () {
                if (_judulController.text.trim().isEmpty) return;
                context.read<TugasModel>().tambah(
                  TugasKuliah(
                    judul: _judulController.text.trim(),
                    mataKuliah: _matkulController.text.trim(),
                    tenggat: _tenggat,
                  ),
                );
                context.pop();
              },
              child: const Text('Simpan Tugas'),
            ),
          ],
        ),
      ),
    );
  }
}