import 'package:material_ui/material_ui.dart';
import 'app_routes.dart';

void main() => runApp(const KampusKuApp());

class KampusKuApp extends StatelessWidget {
  const KampusKuApp({super.key});

  @override
  Widget build(BuildContext context) {
    final skema = ColorScheme.fromSeed(seedColor: Colors.teal);
    return MaterialApp(
      title: 'KampusKu',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: skema,
        appBarTheme: AppBarTheme(
          backgroundColor: skema.primaryContainer,
          foregroundColor: skema.onPrimaryContainer,
        ),
      ),
      initialRoute: AppRoutes.home,
      onGenerateRoute: AppRoutes.generate,
    );
  }
}
