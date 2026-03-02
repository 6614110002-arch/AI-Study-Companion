import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ai_study_companion/features/notes/presentation/bloc/note/note_bloc.dart';
import 'package:ai_study_companion/features/notes/presentation/bloc/note/note_event.dart';
import 'package:ai_study_companion/features/notes/presentation/bloc/note/note_state.dart';

class MockNoteBloc extends MockBloc<NoteEvent, NoteState> implements NoteBloc {}

void main() {
  late MockNoteBloc mockNoteBloc;

  setUp(() {
    mockNoteBloc = MockNoteBloc();
    when(() => mockNoteBloc.state).thenReturn(const NoteInitial());
  });

  Widget buildTestWidget() {
    return MaterialApp(
      home: BlocProvider<NoteBloc>.value(
        value: mockNoteBloc,
        child: Scaffold(
          body: Builder(
            builder: (context) {
              final formKey = GlobalKey<FormState>();
              return Form(
                key: formKey,
                child: Column(
                  children: [
                    TextFormField(
                      key: const Key('titleField'),
                      decoration:
                          const InputDecoration(labelText: 'Title *'),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Title is required';
                        }
                        if (value.trim().length < 3) {
                          return 'Title must be at least 3 characters';
                        }
                        return null;
                      },
                    ),
                    TextFormField(
                      key: const Key('contentField'),
                      decoration:
                          const InputDecoration(labelText: 'Content *'),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Content is required';
                        }
                        if (value.trim().length < 10) {
                          return 'Content must be at least 10 characters';
                        }
                        return null;
                      },
                    ),
                    ElevatedButton(
                      key: const Key('saveButton'),
                      onPressed: () => formKey.currentState!.validate(),
                      child: const Text('Save'),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  testWidgets('shows error when title is empty', (tester) async {
    await tester.pumpWidget(buildTestWidget());

    await tester.tap(find.byKey(const Key('saveButton')));
    await tester.pump();

    expect(find.text('Title is required'), findsOneWidget);
  });

  testWidgets('shows error when title is too short', (tester) async {
    await tester.pumpWidget(buildTestWidget());

    await tester.enterText(find.byKey(const Key('titleField')), 'AB');
    await tester.tap(find.byKey(const Key('saveButton')));
    await tester.pump();

    expect(find.text('Title must be at least 3 characters'), findsOneWidget);
  });

  testWidgets('shows error when content is empty', (tester) async {
    await tester.pumpWidget(buildTestWidget());

    await tester.enterText(
        find.byKey(const Key('titleField')), 'Valid Title');
    await tester.tap(find.byKey(const Key('saveButton')));
    await tester.pump();

    expect(find.text('Content is required'), findsOneWidget);
  });

  testWidgets('shows error when content is too short', (tester) async {
    await tester.pumpWidget(buildTestWidget());

    await tester.enterText(
        find.byKey(const Key('titleField')), 'Valid Title');
    await tester.enterText(
        find.byKey(const Key('contentField')), 'Short');
    await tester.tap(find.byKey(const Key('saveButton')));
    await tester.pump();

    expect(
        find.text('Content must be at least 10 characters'), findsOneWidget);
  });

  testWidgets('shows no errors when form is valid', (tester) async {
    await tester.pumpWidget(buildTestWidget());

    await tester.enterText(
        find.byKey(const Key('titleField')), 'Valid Title');
    await tester.enterText(find.byKey(const Key('contentField')),
        'This is valid content that is long enough.');
    await tester.tap(find.byKey(const Key('saveButton')));
    await tester.pump();

    expect(find.text('Title is required'), findsNothing);
    expect(find.text('Content is required'), findsNothing);
  });
}