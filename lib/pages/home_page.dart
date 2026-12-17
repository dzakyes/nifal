import 'package:material_ui/material_ui.dart';
import '../app_routes.dart';
import '../data/matkul.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mata Kuliah'),
        actions: [
          IconButton(
            icon: const Icon(Icons.bug_report_outlined),
            tooltip: 'Uji rute salah',
            onPressed: () => Navigator.pushNamed(context, '/salah'),
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: daftarMatkul.length,
        itemBuilder: (context, i) {
          final mk = daftarMatkul[i];
          return Card.outlined(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 6,
              ),
              leading: CircleAvatar(
                backgroundColor: skema.primaryContainer,
                foregroundColor: skema.onPrimaryContainer,
                child: Text(
                  '${mk.sks}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              title: Text(
                mk.nama,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text('${mk.kode} • ${mk.dosen}'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.detail, arguments: mk);
              },
            ),
          );
        },
      ),
    );
  }
}
