import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'models/tugas.dart';
import 'pages/halaman_daftar.dart';
import 'pages/halaman_form.dart';
import 'pages/halaman_statistik.dart';

void main() => runApp(
  ChangeNotifierProvider(
    create: (_) => TugasModel(),
    child: const PlannerApp(),
  ),
);

final _router = GoRouter(
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) => KerangkaUtama(shell: shell),
      branches: [
        StatefulShellBranch(routes: [
          GoRoute(path: '/', builder: (c, s) => const HalamanDaftar()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/statistik', builder: (c, s) => const HalamanStatistik()),
        ]),
      ],
    ),
    GoRoute(path: '/tambah', builder: (c, s) => const HalamanForm()),
  ],
);

class PlannerApp extends StatelessWidget {
  const PlannerApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Planner Tugas Kuliah',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      routerConfig: _router,
    );
  }
}

class KerangkaUtama extends StatelessWidget {
  final StatefulNavigationShell shell;
  const KerangkaUtama({super.key, required this.shell});

  @override
  Widget build(BuildContext context) {
    // Badge pake select: cuma rebuild kalau jumlahAktif berubah
    final jumlahAktif = context.select<TugasModel, int>((m) => m.jumlahAktif);

    return Scaffold(
      body: shell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: shell.currentIndex,
        onDestinationSelected: (i) => shell.goBranch(i),
        destinations: [
          NavigationDestination(
            icon: Badge(
              label: Text('$jumlahAktif'),
              isLabelVisible: jumlahAktif > 0,
              child: const Icon(Icons.list),
            ),
            label: 'Daftar',
          ),
          const NavigationDestination(
            icon: Icon(Icons.bar_chart),
            label: 'Statistik',
          ),
        ],
      ),
    );
  }
}