import 'package:material_ui/material_ui.dart';
import '../data/matkul.dart';

class FormTugasPage extends StatefulWidget {
  const FormTugasPage({super.key, required this.matkul});

  final Matkul matkul;

  @override
  State<FormTugasPage> createState() => _FormTugasPageState();
}

class _FormTugasPageState extends State<FormTugasPage> {
  final _controller = TextEditingController();
  bool _adaPerubahan = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<bool> _konfirmasiKeluar() async {
    final keluar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Buang perubahan?'),
        content: const Text('Tugas yang sedang diketik belum disimpan.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Buang'),
          ),
        ],
      ),
    );
    return keluar ?? false;
  }

  void _simpan() {
    final judul = _controller.text.trim();
    if (judul.isEmpty) return;
    Navigator.pop(context, judul);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope<String>(
      canPop: !_adaPerubahan,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final keluar = await _konfirmasiKeluar();
        if (keluar && mounted) Navigator.pop(this.context);
      },
      child: Scaffold(
        appBar: AppBar(title: Text('Tugas ${widget.matkul.kode}')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.matkul.nama,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _controller,
                decoration: const InputDecoration(
                  labelText: 'Judul tugas',
                  hintText: 'Contoh: Latihan ERD',
                  prefixIcon: Icon(Icons.assignment_outlined),
                  filled: true,
                  border: OutlineInputBorder(),
                ),
                onChanged: (v) => setState(() => _adaPerubahan = v.isNotEmpty),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _simpan,
                  icon: const Icon(Icons.save_outlined),
                  label: const Text('Simpan Tugas'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
