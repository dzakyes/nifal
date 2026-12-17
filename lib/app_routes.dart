import 'package:material_ui/material_ui.dart';
import 'data/matkul.dart';
import 'pages/detail_matkul_page.dart';
import 'pages/form_tugas_page.dart';
import 'pages/home_page.dart';

class AppRoutes {
  static const home = '/';
  static const detail = '/matkul';
  static const formTugas = '/matkul/tugas-baru';

  static Route<dynamic> generate(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const HomePage(),
        );
      case detail:
        final args = settings.arguments;
        if (args is Matkul) {
          return MaterialPageRoute(
            settings: settings,
            builder: (_) => DetailMatkulPage(matkul: args),
          );
        }
        return _halamanError('Argumen untuk ${settings.name} harus Matkul');
      case formTugas:
        final mk = settings.arguments as Matkul;
        return MaterialPageRoute<String>(
          settings: settings,
          builder: (_) => FormTugasPage(matkul: mk),
        );
      default:
        return _halamanError('Halaman ${settings.name} tidak ditemukan');
    }
  }

  static Route<dynamic> _halamanError(String pesan) {
    return MaterialPageRoute(
      builder: (context) {
        final skema = Theme.of(context).colorScheme;
        return Scaffold(
          appBar: AppBar(title: const Text('Terjadi kesalahan')),
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.warning_amber_rounded,
                    size: 56,
                    color: skema.error,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    pesan,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 20),
                  FilledButton.tonalIcon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Kembali'),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
