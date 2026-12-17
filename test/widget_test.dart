import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kampusku/app_routes.dart';
import 'package:kampusku/main.dart';

void main() {
  testWidgets('beranda menampilkan daftar matkul dan membuka detail IF-031', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const KampusKuApp());

    expect(find.text('Mata Kuliah'), findsOneWidget);
    expect(find.text('Pemrograman Mobile II'), findsOneWidget);
    expect(find.text('Basis Data Lanjut'), findsOneWidget);
    expect(find.text('Rekayasa Perangkat Lunak'), findsOneWidget);

    await tester.tap(find.text('Basis Data Lanjut'));
    await tester.pumpAndSettle();

    expect(find.text('IF-031'), findsOneWidget);
    expect(find.text('Dewi Lestari, M.Kom.'), findsOneWidget);
    expect(find.text('3 SKS'), findsOneWidget);
    expect(
      find.text('Belum ada tugas untuk mata kuliah ini.'),
      findsOneWidget,
    );
  });

  testWidgets('menambah tugas Latihan ERD dan menolak input kosong', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const KampusKuApp());

    await tester.tap(find.text('Basis Data Lanjut'));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(FloatingActionButton, 'Tugas'));
    await tester.pumpAndSettle();
    expect(find.text('Tugas IF-031'), findsOneWidget);

    await tester.tap(find.text('Simpan Tugas'));
    await tester.pumpAndSettle();
    expect(find.text('Tugas IF-031'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Latihan ERD');
    await tester.tap(find.text('Simpan Tugas'));
    await tester.pumpAndSettle();

    expect(find.text('Latihan ERD'), findsOneWidget);
    expect(find.text('Tugas "Latihan ERD" ditambahkan'), findsOneWidget);
  });

  testWidgets('popscope menguji tombol Batal dan Buang pada form terisi', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const KampusKuApp());

    await tester.tap(find.text('Basis Data Lanjut'));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(FloatingActionButton, 'Tugas'));
    await tester.pumpAndSettle();

    // Form kosong langsung keluar tanpa dialog.
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Buang perubahan?'), findsNothing);

    await tester.tap(find.widgetWithText(FloatingActionButton, 'Tugas'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Query Join');
    await tester.pump();

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Buang perubahan?'), findsOneWidget);

    await tester.tap(find.text('Batal'));
    await tester.pumpAndSettle();
    expect(find.text('Tugas IF-031'), findsOneWidget);
    expect(find.text('Query Join'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Buang'));
    await tester.pumpAndSettle();

    expect(find.text('IF-031'), findsOneWidget);
    expect(find.text('Query Join'), findsNothing);
    expect(find.byType(SnackBar), findsNothing);
  });

  testWidgets('rute salah dan argumen null menampilkan halaman error', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const KampusKuApp());

    await tester.tap(find.byTooltip('Uji rute salah'));
    await tester.pumpAndSettle();

    expect(find.text('Terjadi kesalahan'), findsOneWidget);
    expect(find.text('Halaman /salah tidak ditemukan'), findsOneWidget);

    await tester.pumpWidget(
      MaterialApp(
        onGenerateRoute: AppRoutes.generate,
        home: Builder(
          builder: (context) => ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, AppRoutes.detail),
            child: const Text('Buka'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Buka'));
    await tester.pumpAndSettle();

    expect(find.text('Terjadi kesalahan'), findsOneWidget);
    expect(find.textContaining('harus Matkul'), findsOneWidget);
  });
}
