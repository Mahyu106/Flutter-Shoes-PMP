import 'package:flutter/material.dart';
import 'pages/splash_screen.dart';
import 'theme/app_theme.dart'; // ← tambahkan ini

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'YU SHOES',
      debugShowCheckedModeBanner: false, // ← hilangkan banner DEBUG
      theme: AppTheme.darkTheme,         // ← sambungkan tema
      home: SplashScreen(),
    );
  }
}


 
