import 'package:easy_localization/easy_localization.dart';
import 'package:edu_app/services/firebase_notification_service.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/colors.dart';
import 'firebase_options.dart';
import 'modules/auth/views/splash_view.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Set up background message handler
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

  runApp(
    ProviderScope(
      child: EasyLocalization(
        supportedLocales: const [Locale('ar'), Locale('en')],
        path: 'assets/translations',
        fallbackLocale: const Locale('en'),

        startLocale: const Locale('ar'),
        useOnlyLangCode: true,
        child: MyApp(),
      ),
    ),
  );
}

final GlobalKey<NavigatorState> globalNavigatorKey =
GlobalKey<NavigatorState>();

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    ref.read(firebaseNotificationServiceProvider).initialize();

    return ScreenUtilInit(
      designSize: const Size(393, 852),
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          key: globalNavigatorKey,
          title: 'Edu',
          localizationsDelegates: [...context.localizationDelegates],
          supportedLocales: context.supportedLocales,
          locale: context.locale,
          theme: ThemeData(
            scaffoldBackgroundColor: AppColors.white,
            primaryColor: AppColors.primary,
            useMaterial3: false,
            fontFamily: 'Almarai',
            appBarTheme: AppBarTheme(
              elevation: 0,
              iconTheme: IconThemeData(color: AppColors.primary,),
              scrolledUnderElevation: 0,
              surfaceTintColor: Colors.transparent,
            ),
          ),
          home: SplashView(),
        );
      },
    );
  }
}
