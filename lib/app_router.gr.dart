// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

/// generated route for
/// [AddNotePage]
class AddNoteRoute extends PageRouteInfo<void> {
  const AddNoteRoute({List<PageRouteInfo>? children})
    : super(AddNoteRoute.name, initialChildren: children);

  static const String name = 'AddNoteRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const AddNotePage();
    },
  );
}

/// generated route for
/// [EditNotePage]
class EditNoteRoute extends PageRouteInfo<EditNoteRouteArgs> {
  EditNoteRoute({Key? key, required int noteId, List<PageRouteInfo>? children})
    : super(
        EditNoteRoute.name,
        args: EditNoteRouteArgs(key: key, noteId: noteId),
        rawPathParams: {'noteId': noteId},
        initialChildren: children,
      );

  static const String name = 'EditNoteRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<EditNoteRouteArgs>(
        orElse: () => EditNoteRouteArgs(noteId: pathParams.getInt('noteId')),
      );
      return EditNotePage(key: args.key, noteId: args.noteId);
    },
  );
}

class EditNoteRouteArgs {
  const EditNoteRouteArgs({this.key, required this.noteId});

  final Key? key;

  final int noteId;

  @override
  String toString() {
    return 'EditNoteRouteArgs{key: $key, noteId: $noteId}';
  }
}

/// generated route for
/// [NoteDetailPage]
class NoteDetailRoute extends PageRouteInfo<NoteDetailRouteArgs> {
  NoteDetailRoute({
    Key? key,
    required int noteId,
    List<PageRouteInfo>? children,
  }) : super(
         NoteDetailRoute.name,
         args: NoteDetailRouteArgs(key: key, noteId: noteId),
         rawPathParams: {'noteId': noteId},
         initialChildren: children,
       );

  static const String name = 'NoteDetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<NoteDetailRouteArgs>(
        orElse: () => NoteDetailRouteArgs(noteId: pathParams.getInt('noteId')),
      );
      return NoteDetailPage(key: args.key, noteId: args.noteId);
    },
  );
}

class NoteDetailRouteArgs {
  const NoteDetailRouteArgs({this.key, required this.noteId});

  final Key? key;

  final int noteId;

  @override
  String toString() {
    return 'NoteDetailRouteArgs{key: $key, noteId: $noteId}';
  }
}

/// generated route for
/// [NoteListPage]
class NoteListRoute extends PageRouteInfo<void> {
  const NoteListRoute({List<PageRouteInfo>? children})
    : super(NoteListRoute.name, initialChildren: children);

  static const String name = 'NoteListRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const NoteListPage();
    },
  );
}

/// generated route for
/// [SettingsPage]
class SettingsRoute extends PageRouteInfo<void> {
  const SettingsRoute({List<PageRouteInfo>? children})
    : super(SettingsRoute.name, initialChildren: children);

  static const String name = 'SettingsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SettingsPage();
    },
  );
}
