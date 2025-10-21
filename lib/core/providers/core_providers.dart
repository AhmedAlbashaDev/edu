
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/user_model.dart';

final userProvider = StateProvider<UserModel?>((ref) => null);

final firebaseUserId = StateProvider<String?>((ref) => null);
final firebaseUserToken = StateProvider<String?>((ref) => null);


/// TOKEN PROVIDER

final tokenProvider = StateProvider<String?>((ref) => null);

final refreshTokenProvider = StateProvider<String?>((ref) => null);

final cookiesProvider = StateProvider<String?>((ref) => null);

final currentAppLocaleProvider = StateProvider<AppLocale>((ref) =>
AppLocale.en
);


/// APP MODES
enum AppLocale {
  en,
  ar,
}