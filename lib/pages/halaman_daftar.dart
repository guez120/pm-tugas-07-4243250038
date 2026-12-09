import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../models/tugas.dart';

enum FilterTugas { semua, aktif, selesai }

class HalamanDaftar extends StatefulWidget {
  const HalamanDaftar({super.key});
  @override
  State<HalamanDaftar> createState() => _HalamanDaftarState();
}

class _HalamanDaftarState extends State<HalamanDaftar> {
  // Ephemeral state: cuma dipakai halaman ini, jadi pake setState
  FilterTugas _filter = FilterTugas.semua;

  @override
  Widget build(BuildContext context) {
    final model = context.watch<TugasModel>();
    final tampil = switch (_filter) {
      FilterTugas.aktif => model.daftar.where((t) => !t.selesai).toList(),
      FilterTugas.selesai => model.daftar.where((t) => t.selesai).toList(),
      _ => model.daftar,
    };

    return Scaffold(
      appBar: AppBar(title: const Text('Planner Tugas Kuliah')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Wrap(
              spacing: 8,
              children: FilterTugas.values.map((f) {
                return FilterChip(
                  label: Text(
                    switch (f) {
                      FilterTugas.semua => 'Semua',
                      FilterTugas.aktif => 'Aktif',
                      FilterTugas.selesai => 'Selesai',
                    },
                  ),
                  selected: _filter == f,
                  onSelected: (_) => setState(() => _filter = f),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: tampil.isEmpty
                ? const Center(child: Text('Tidak ada tugas.'))
                : ListView.builder(
                    itemCount: tampil.length,
                    itemBuilder: (context, i) {
                      final t = tampil[i];
                      final indexAsli = model.daftar.indexOf(t);
                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        child: ListTile(
                          leading: Checkbox(
                            value: t.selesai,
                            onChanged: (_) =>
                                context.read<TugasModel>().tandaiSelesai(indexAsli),
                          ),
                          title: Text(
                            t.judul,
                            style: TextStyle(
                              decoration: t.selesai
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                          ),
                          subtitle: Text(
                            '${t.mataKuliah} • Tenggat: ${t.tenggat.day}/${t.tenggat.month}/${t.tenggat.year}',
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () =>
                                context.read<TugasModel>().hapus(indexAsli),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/tambah'),
        child: const Icon(Icons.add),
      ),
    );
  }
}