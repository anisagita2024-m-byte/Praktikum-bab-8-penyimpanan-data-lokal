import 'package:flutter/material.dart';
import 'router.dart';
import 'service/prefs_service.dart';

late final ValueNotifier<ThemeMode> themeMode;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized(); // wajib sebelum await
  await PrefsService.init();
  themeMode = ValueNotifier(
    PrefsService.isDarkMode() ? ThemeMode.dark : ThemeMode.light,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeMode,
      builder: (context, mode, _) => MaterialApp.router(
        title: 'Onboarding App',
        debugShowCheckedModeBanner: false,
        themeMode: mode,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        darkTheme: ThemeData(
          colorSchemeSeed: Colors.teal,
          brightness: Brightness.dark,
        ),
        routerConfig: router,
      ),
    );
  }
}