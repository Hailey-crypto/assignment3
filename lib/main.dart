import 'package:flutter/material.dart';
import 'package:tasks/theme.dart';
import 'package:tasks/pages/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool light = true;
  void onLightChanged() {
    // 라이트 테마 여부 상태변경 후 MyApp rebuild
    setState(() {
      light = !light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: light ? ThemeMode.light : ThemeMode.dark,
      theme: lightTheme,
      darkTheme: darkTheme,
      home: HomePage(light: light, onLightChanged: onLightChanged),
    );
  }
}
