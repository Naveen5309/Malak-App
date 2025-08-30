import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:malak/core/service/firebase_local_notification.dart';
import 'package:malak/core/utils/theme.dart';
import 'package:malak/core/utils/timeago.dart';
import 'package:malak/features/splashscreen/splash_screen.dart';
import 'package:malak/core/service/local_storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timeago/timeago.dart' as timeago;

void main() {
  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();
      await FirebaseMessageService.initialize();
      // FirebaseMessaging.onBackgroundMessage(backgroundHandler);
      timeago.setLocaleMessages('en_numeric', EnNumericMessages());
      timeago.setDefaultLocale('en_numeric');
      await ScreenUtil.ensureScreenSize();
      final prefs = await SharedPreferences.getInstance();
      FlutterError.onError = (FlutterErrorDetails details) {
        FlutterError.presentError(details);
      };

      ErrorWidget.builder = (FlutterErrorDetails details) {
        return Material(
          child: Center(
            child: Text(
              'Oops! Something went wrong.',
              style: TextStyle(color: Colors.red, fontSize: 16),
            ),
          ),
        );
      };

      runApp(
        ProviderScope(
          observers: [SimpleRiverpodObserver()],
          overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
          child: const MyApp(),
        ),
      );
    },
    (error, stack) {
      debugPrint('Caught by runZonedGuarded: $error');
    },
  );
}

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   // timeago.setLocaleMessages('en', EnNumericMessages());
//   // timeago.setDefaultLocale('en_numeric');
//   timeago.setLocaleMessages('en_numeric', EnNumericMessages());
//   timeago.setDefaultLocale('en_numeric');
//   await ScreenUtil.ensureScreenSize();
//   final prefs = await SharedPreferences.getInstance();

//   FlutterError.onError = (FlutterErrorDetails details) {
//     FlutterError.presentError(details);
//   };
//   ErrorWidget.builder = (FlutterErrorDetails details) {
//     return Material(
//       child: Center(
//         child: Text(
//           'Oops! Something went wrong.',
//           style: TextStyle(color: Colors.red, fontSize: 16),
//         ),
//       ),
//     );
//   };

//   runZonedGuarded(
//     () {
//       runApp(
//         ProviderScope(
//           observers: [SimpleRiverpodObserver()],
//           overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
//           child: const MyApp(),
//         ),
//       );
//     },
//     (error, stack) {
//       debugPrint('Caught by runZonedGuarded: $error');
//     },
//   );
//   // runApp(
//   //   ProviderScope(
//   //     observers: [SimpleRiverpodObserver()],
//   //     overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
//   //     child: MyApp(),
//   //   ),
//   // );
// }

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _handleFcmToken();
    });
  }

  Future<void> _handleFcmToken() async {
    final localStorage = ref.read(localStorageServiceProvider);
    final firebaseService = ref.read(firebaseServiceProvider);

    final savedToken = localStorage.getFcmToken();
    if (savedToken != null) return;

    final newToken = await firebaseService.getFcmToken();
    if (newToken != null) {
      localStorage.setFcmToken(newToken);
      ref.invalidate(localStorageServiceProvider);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (context, child) {
        return MaterialApp(
          title: 'Flutter Demo',
          theme: Themes.lightTheme,
          home: const SplashScreen(),
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }
}

class SimpleRiverpodObserver extends ProviderObserver {
  @override
  void didUpdateProvider(
    ProviderBase provider,
    Object? previousValue,
    Object? newValue,
    ProviderContainer container,
  ) {
    super.didUpdateProvider(provider, previousValue, newValue, container);
    print('[${provider.name ?? provider.runtimeType}] => $newValue');
  }
}

