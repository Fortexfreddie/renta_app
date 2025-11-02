import 'package:flutter/material.dart';
import 'package:renta_app/pages/auth/login_page.dart';
import 'package:renta_app/theme/app_theme.dart';

void main() {
  runApp(const RentaApp());
}

class RentaApp extends StatelessWidget {
  const RentaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Renta',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const LoginPage(),
    );
  }
}
