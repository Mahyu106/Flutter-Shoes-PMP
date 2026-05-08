import 'package:flutter/material.dart';
import 'pages/splash_screen.dart';  
import 'theme/app_theme.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'YU SHOES',
      debugShowCheckedModeBanner: false ,
      theme: AppTheme.darkTheme,
      home: SplashScreen(),
    );
  }
}