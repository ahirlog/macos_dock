import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'shared_preferences_provider.g.dart';

/// Synchronous access to [SharedPreferences].
///
/// Overridden in `bootstrap()` with an instance that has already been
/// loaded, so dependants can read persisted state without a loading phase.
@Riverpod(keepAlive: true)
SharedPreferences sharedPreferences(Ref ref) => throw UnimplementedError(
  'sharedPreferencesProvider must be overridden in ProviderScope.',
);
