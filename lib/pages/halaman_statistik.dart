import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../models/tugas.dart';

class HalamanStatistik extends StatelessWidget {
  const HalamanStatistik({super.key});
  @override
  Widget build(BuildContext context) {
    final model = context.watch<TugasModel>();
    return Scaffold(
      appBar: AppBar(title: const Text('Statistik')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              child: ListTile(
                title: const Text('Total Tugas'),
                trailing: Text('${model.total}'),
              ),
            ),
            Card(
              child: ListTile(
                title: const Text('Selesai'),
                trailing: Text('${model.jumlahSelesai}'),
              ),
            ),
            Card(
              child: ListTile(
                title: const Text('Aktif'),
                trailing: Text('${model.jumlahAktif}'),
              ),
            ),
            const SizedBox(height: 12),
            LinearProgressIndicator(value: model.persenSelesai / 100),
            const SizedBox(height: 8),
            Text(
              'Persentase selesai: ${model.persenSelesai.toStringAsFixed(0)}%',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}