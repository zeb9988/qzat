import 'package:get/get.dart';
import 'package:qzat/onboard.dart';
import 'package:qzat/splash.dart';

final routes = [
  GetPage(name: '/', page: () => SplashScreen()),
  GetPage(name: '/intro', page: () => OnboardingScreen()),
  // GetPage(name: '/third', page: () => ThirdScreen()),
];
