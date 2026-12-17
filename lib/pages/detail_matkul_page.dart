import 'package:material_ui/material_ui.dart';
import '../app_routes.dart';
import '../data/matkul.dart';

class DetailMatkulPage extends StatefulWidget {
  const DetailMatkulPage({super.key, required this.matkul});

  final Matkul matkul;

  @override
  State<DetailMatkulPage> createState() => _DetailMatkulPageState();
}

class _DetailMatkulPageState extends State<DetailMatkulPage> {
  final List<String> _tugas = [];

  Future<void> _tambahTugas() async {
    final judul = await Navigator.pushNamed<String>(
      context,
      AppRoutes.formTugas,
      arguments: widget.matkul,
    );
    if (judul == null || !mounted) return;
    setState(() => _tugas.add(judul));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        content: Text('Tugas "$judul" ditambahkan'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final mk = widget.matkul;
    final skema = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text(mk.kode)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _tambahTugas,
        icon: const Icon(Icons.add_task),
        label: const Text('Tugas'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            elevation: 0,
            color: skema.secondaryContainer.withValues(alpha: 0.5),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    mk.nama,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(Icons.person_outline, size: 18),
                      const SizedBox(width: 6),
                      Expanded(child: Text(mk.dosen)),
                      Chip(
                        label: Text('${mk.sks} SKS'),
                        visualDensity: VisualDensity.compact,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Daftar Tugas',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                '${_tugas.length} item',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
          const SizedBox(height: 10),
          if (_tugas.isEmpty)
            Card.outlined(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 28,
                ),
                child: Column(
                  children: [
                    Icon(
                      Icons.inbox_outlined,
                      size: 36,
                      color: skema.outline,
                    ),
                    const SizedBox(height: 8),
                    const Text('Belum ada tugas untuk mata kuliah ini.'),
                  ],
                ),
              ),
            ),
          for (final t in _tugas)
            Card.outlined(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: Icon(Icons.check_circle_outline, color: skema.primary),
                title: Text(t),
              ),
            ),
        ],
      ),
    );
  }
}
