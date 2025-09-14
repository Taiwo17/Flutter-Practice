import 'package:flutter/material.dart';
import 'package:practice/data/constants.dart';
import 'package:practice/data/notifiers.dart';
import 'package:practice/views/pages/welcome_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
// import 'package:practice/views/widget_tree.dart';

void main() {
  runApp(const MyApp());
}

// stateless
// material app
// scaffold
String title = 'My Flutter App';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    initThemeMode();
    super.initState();
  }

  void initThemeMode() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    final bool? repeat = prefs.getBool(KConstants.themeModeKey);
    isDarkNotifier.value = repeat ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: isDarkNotifier,
      builder: (context, isDarkMode, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.teal,
              brightness: isDarkMode ? Brightness.light : Brightness.dark,
            ),
          ),
          home: WelcomePage(),
        );
      },
    );
  }
}
