import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:materi_rest_api/main.dart';
import 'package:materi_rest_api/pages/login_page.dart';
import 'package:materi_rest_api/pages/register_page.dart';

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

  group('LoginPage Form & Password Visibility', () {
    testWidgets('menampilkan error validasi dan menahan navigasi jika input tidak valid', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: LoginPage()));

      expect(find.byType(Form), findsOneWidget);

      final fields = find.byType(TextFormField);
      expect(fields, findsNWidgets(2));

      // Kosongkan email & masukkan password kurang dari 6 karakter
      await tester.enterText(fields.at(0), '');
      await tester.enterText(fields.at(1), '123');
      await tester.pump();

      await tester.ensureVisible(find.text('Masuk'));
      await tester.tap(find.text('Masuk'));
      await tester.pumpAndSettle();

      expect(find.text('Email wajib diisi'), findsOneWidget);
      expect(find.text('Password minimal 6 karakter'), findsOneWidget);
      expect(find.text('Daftar Menu Kantin'), findsNothing);

      // Uji format email tidak valid
      await tester.enterText(fields.at(0), 'bukan-email');
      await tester.pump();

      expect(find.text('Format email tidak valid'), findsOneWidget);
    });

    testWidgets('mengaktifkan toggle tampil/sembunyi password', (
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
  });

  group('RegisterPage Form & Password Visibility', () {
    testWidgets('menampilkan error validasi dan menahan navigasi jika input tidak valid', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: RegisterPage()));

      expect(find.byType(Form), findsOneWidget);

      final fields = find.byType(TextFormField);
      expect(fields, findsNWidgets(3));

      await tester.enterText(fields.at(0), '');
      await tester.enterText(fields.at(1), 'sinta@invalid');
      await tester.enterText(fields.at(2), '12345');
      await tester.pump();

      await tester.ensureVisible(find.text('Daftar Sekarang'));
      await tester.tap(find.text('Daftar Sekarang'));
      await tester.pumpAndSettle();

      expect(find.text('Nama lengkap wajib diisi'), findsOneWidget);
      expect(find.text('Format email tidak valid'), findsOneWidget);
      expect(find.text('Password minimal 6 karakter'), findsOneWidget);
      expect(find.text('Daftar Menu Kantin'), findsNothing);
    });

    testWidgets('mengaktifkan toggle tampil/sembunyi password dan submit valid', (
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

      await tester.ensureVisible(find.text('Daftar Sekarang'));
      await tester.tap(find.text('Daftar Sekarang'));
      await tester.pumpAndSettle();

      expect(find.text('Daftar Menu Kantin'), findsOneWidget);
    });
  });
}
