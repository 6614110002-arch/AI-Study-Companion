import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'features/notes/presentation/pages/add_note_page.dart';
import 'features/notes/presentation/pages/edit_note_page.dart';
import 'features/notes/presentation/pages/note_detail_page.dart';
import 'features/notes/presentation/pages/note_list_page.dart';
import 'features/settings/presentation/pages/settings_page.dart';

part 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
        AutoRoute(page: NoteListRoute.page, initial: true),
        AutoRoute(page: AddNoteRoute.page),
        AutoRoute(page: NoteDetailRoute.page, path: '/note/:noteId'),
        AutoRoute(page: EditNoteRoute.page, path: '/note/:noteId/edit'),
        AutoRoute(page: SettingsRoute.page),
      ];
}