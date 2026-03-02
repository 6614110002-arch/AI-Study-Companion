class AppConstants {
  AppConstants._();

  // ── Gemini API ────────────────────────────────
  static const String geminiModel = 'models/gemini-2.0-flash';
static const String geminiGenerateEndpoint =
    'models/gemini-2.0-flash:generateContent';

  // ── Hive Box Names ────────────────────────────
  static const String summaryBoxName = 'summary_cache';

  // ── SQLite ────────────────────────────────────
  static const String dbName = 'ai_study_companion.db';
  static const int dbVersion = 1;
  static const String notesTable = 'notes';

  // ── SharedPreferences Keys ────────────────────
  static const String themeKey = 'theme_mode';

  // ── UI ────────────────────────────────────────
  static const double cardBorderRadius = 16.0;
  static const double pagePadding = 16.0;
  static const Duration animationDuration = Duration(milliseconds: 300);

  // ── Validation ────────────────────────────────
  static const int titleMinLength = 3;
  static const int titleMaxLength = 100;
  static const int contentMinLength = 10;

  // ── AI ────────────────────────────────────────
  static const int maxSummaryTokens = 500;
  static const String summaryPrompt =
      'Summarize the following study notes into clear, concise bullet points. '
      'Focus on key concepts, definitions, and important details. '
      'Use simple language suitable for a student:\n\n';
}


