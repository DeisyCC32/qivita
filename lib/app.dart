
import 'package:flutter/material.dart';
import 'screens/main_navigation.dart';

class QivitaApp extends StatelessWidget {
  const QivitaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Qivita',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF477C65),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF8F7F1),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF8F7F1),
          foregroundColor: Color(0xFF263B32),
          centerTitle: true,
          elevation: 0,
        ),
      ),
      home: const MainNavigation(),
    );
  }
}
