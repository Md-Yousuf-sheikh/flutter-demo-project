import 'enums/environment_enum.dart';

const _environment = String.fromEnvironment(
  'ENVIRONMENT',
  defaultValue: 'development',
);
final environment = Environment.values.byName(_environment);

String get kTranslationsResourceUrl => switch (environment) {
  _ => 'assets/translations',
};

// Fonts
const kFontFamily = 'Giest';
