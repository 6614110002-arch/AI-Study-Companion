import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:ai_study_companion/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('End-to-End App Test', () {
    testWidgets('open app → create note → appears in list', (tester) async {
      // ── Launch app ──────────────────────────────
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // ── Verify home screen ──────────────────────
      expect(find.text('Study Notes'), findsOneWidget);

      // ── Tap New Note button ─────────────────────
      await tester.tap(find.text('New Note'));
      await tester.pumpAndSettle();

      // ── Verify Add Note page ────────────────────
      expect(find.text('New Note'), findsWidgets);

      // ── Fill in the form ────────────────────────
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Title *'),
        'Integration Test Note',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Content *'),
        'This note was created by an integration test.',
      );

      // ── Save the note ───────────────────────────
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // ── Verify note appears in list ─────────────
      expect(find.text('Integration Test Note'), findsOneWidget);
    });

    testWidgets('form validation prevents empty save', (tester) async {
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // ── Navigate to Add Note ────────────────────
      await tester.tap(find.text('New Note'));
      await tester.pumpAndSettle();

      // ── Try to save without filling form ────────
      await tester.tap(find.text('Save'));
      await tester.pump();

      // ── Validation errors should appear ─────────
      expect(find.text('Title is required'), findsOneWidget);
    });
  });
}