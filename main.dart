import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() => runApp(const MyLittleEnglishWorld());

class MyLittleEnglishWorld extends StatelessWidget {
  const MyLittleEnglishWorld({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Little English World',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF258ED0)),
        scaffoldBackgroundColor: const Color(0xFFF3FAFF),
        fontFamily: 'Roboto',
        cardTheme: CardThemeData(
          elevation: 2,
          color: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
