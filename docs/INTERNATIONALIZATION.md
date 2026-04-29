# Internationalization (i18n)

This project includes `translations/` (`en-US.json`, `ar-SA.json`). Two main approaches in Flutter:
- Flutter's built-in localization with `gen_l10n` (ARB files),
- JSON-based custom loaders (packages like `easy_localization`).

Common setup (built-in):
1. Add `flutter_localizations` and `intl` to `pubspec.yaml`.
2. Configure `MaterialApp` with `localizationsDelegates` and `supportedLocales`.
3. Use generated `AppLocalizations.of(context).hello` strings.

If the project uses JSON files, check `core/services/` or an `i18n` helper to see how those JSONs are loaded and wired into widgets.

RTL (Arabic):
- Flutter supports RTL automatically when the locale's text direction is RTL. Ensure `Directionality` or `MaterialApp` locale is set.

I can open the actual i18n wiring and give a concrete step-by-step for this repo if you want.
