import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:materi_rest_api/main.dart';
import 'package:materi_rest_api/pages/login_page.dart';
import 'package:materi_rest_api/pages/register_page.dart';
import 'package:materi_rest_api/utils/constants.dart';

void main() {
  test('konstanta global emailRegex memvalidasi format email', () {
    final regex = RegExp(emailRegex);

    expect(regex.hasMatch('mahasiswa@kantinkampus.test'), isTrue);
    expect(regex.hasMatch('bukan-email'), isFalse);
  });

  testWidgets('Render LoginPage dan navigasi ke RegisterPage', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('KantinKampus'), findsOneWidget);
    expect(find.text('Masuk'), findsOneWidget);
    expect(find.byType(Form), findsOneWidget);
    expect(find.byType(TextFormField), findsNWidgets(2));

    await tester.ensureVisible(find.text('Daftar Sekarang'));
    await tester.tap(find.text('Daftar Sekarang'));
    await tester.pumpAndSettle();

    expect(find.text('Buat Akun Baru'), findsOneWidget);
    expect(find.byType(Form), findsOneWidget);
    expect(find.byType(TextFormField), findsNWidgets(3));
  });

  testWidgets('LoginPage mengaktifkan toggle tampil/sembunyi password', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: LoginPage()));

    EditableText passwordEditable() =>
        tester.widgetList<EditableText>(find.byType(EditableText)).last;

    expect(passwordEditable().obscureText, isTrue);
    expect(find.byIcon(Icons.visibility_off_outlined), findsOneWidget);

    await tester.tap(find.byIcon(Icons.visibility_off_outlined));
    await tester.pump();

    expect(passwordEditable().obscureText, isFalse);
    expect(find.byIcon(Icons.visibility_outlined), findsOneWidget);

    await tester.tap(find.byIcon(Icons.visibility_outlined));
    await tester.pump();

    expect(passwordEditable().obscureText, isTrue);
    expect(find.byIcon(Icons.visibility_off_outlined), findsOneWidget);
  });

  testWidgets('RegisterPage mengaktifkan toggle tampil/sembunyi password', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: RegisterPage()));

    EditableText passwordEditable() =>
        tester.widgetList<EditableText>(find.byType(EditableText)).last;

    expect(passwordEditable().obscureText, isTrue);
    expect(find.byIcon(Icons.visibility_off_outlined), findsOneWidget);

    await tester.tap(find.byIcon(Icons.visibility_off_outlined));
    await tester.pump();

    expect(passwordEditable().obscureText, isFalse);
    expect(find.byIcon(Icons.visibility_outlined), findsOneWidget);

    await tester.tap(find.byIcon(Icons.visibility_outlined));
    await tester.pump();

    expect(passwordEditable().obscureText, isTrue);
    expect(find.byIcon(Icons.visibility_off_outlined), findsOneWidget);
  });
}
