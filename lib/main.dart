import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_ecommerce_firebase/screens/login_screen.dart';

void main() async {
  // التأكد من تهيئة أدوات فلاتر الأساسية
  WidgetsFlutterBinding.ensureInitialized();

  // تشغيل الفايربيس (للأندرويد)
  await Firebase.initializeApp();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'تطبيق المتجر',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const LoginScreen(), // البداية من شاشة تسجيل الدخول
    );
  }
}