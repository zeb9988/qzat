import 'package:flutter/material.dart';
import 'package:qzat/onboard.dart';
import 'package:qzat/splash.dart';
import 'package:get/get.dart';
import 'package:qzat/webview..dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false, // remove debug banner
      title: 'Q-Zat',
      theme: ThemeData(
        primaryColor: const Color(0xFF1F9FD9), // Blue
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme(
          brightness: Brightness.light,
          primary: const Color(0xFF1F9FD9), // Blue
          onPrimary: Colors.white,
          secondary: const Color(0xFFFCCC0A), // Yellow
          onSecondary: Colors.black,
          error: Colors.red,
          onError: Colors.white,
          background: Colors.white,
          onBackground: Colors.black,
          surface: Colors.white,
          onSurface: Colors.black,
        ),
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
          bodyMedium: TextStyle(fontSize: 16, color: Colors.black87),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1F9FD9), // Blue
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      initialRoute: '/',
      getPages: [
        GetPage(name: '/', page: () => const SplashScreen()),
        GetPage(name: '/intro', page: () => const OnboardingScreen()),
        GetPage(
          name: '/webview',
          page: () => const WebViewScreen(),
        ), // replace with your real WebView
      ],
      home: const SplashScreen(),
    );
  }
}
