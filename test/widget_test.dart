import 'package:flutter_test/flutter_test.dart';
import 'package:materi_rest_api/main.dart';

void main() {
  testWidgets('Render LoginPage and navigate to HomePage smoke test', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('KantinKampus'), findsOneWidget);
    expect(find.text('Masuk'), findsOneWidget);

    await tester.ensureVisible(find.text('Masuk'));
    await tester.tap(find.text('Masuk'));
    await tester.pumpAndSettle();

    expect(find.text('Daftar Menu Kantin'), findsOneWidget);
    expect(find.text('Nasi Goreng Spesial'), findsOneWidget);
  });
}
