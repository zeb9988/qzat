import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  bool _isEnglish = false; // toggle for language

  final List<Map<String, dynamic>> _screens = [];

  @override
  void initState() {
    super.initState();
    _screens.addAll([
      {
        "image": "assets/images/5.png", // replace with your illustration
        "title_sw": "Karibu Q-Zat",
        "subtitle_sw":
            "Huduma bora za kifedha kwa kila mtu.\nAnza safari yako ya akiba, malipo na mikopo kwa urahisi na usalama.\n👉 \"Tunaamini ndoto zako zinaanza na hatua ndogo ya kifedha leo.\"",
        "title_en": "Welcome to Q-Zat",
        "subtitle_en":
            "Smart financial solutions for everyone.\nStart your journey of savings, payments, and credit with ease and security.\n👉 \"We believe your dreams begin with small financial steps today.\"",
      },
      {
        "image": "assets/images/6.png",
        "title_sw": "Tunza (Akiba ya Malengo)",
        "subtitle_sw":
            "Chagua lengo lako, weka akiba kidogo kidogo mara kwa mara, na fuatilia maendeleo yako mpaka ukamilishe.\n👉 \"Tunza hukusaidia kutimiza ndoto zako bila shinikizo.\"",
        "title_en": "Tunza (Goal-Based Savings)",
        "subtitle_en":
            "Pick your goal, save small amounts regularly, and track your progress until completion.\n👉 \"Tunza helps you achieve your dreams with ease.\"",
      },
      {
        "image": "assets/images/7.png",
        "title_sw": "Ofa na Tuzo",
        "subtitle_sw":
            "Pata ofa maalum na zawadi unapoweka akiba au kufanya malipo kupitia Q-Zat.\n👉 \"Kila hatua unayochukua inaleta faida zaidi kwako.\"",
        "title_en": "Offers & Rewards",
        "subtitle_en":
            "Enjoy special deals and rewards as you save or make payments with Q-Zat.\n👉 \"Every step you take brings you greater benefits.\"",
      },
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Language toggle
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Align(
                alignment: Alignment.topRight,
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      _isEnglish = !_isEnglish;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1F9FD9),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      _isEnglish ? "Kiswahili" : "English",
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ),
            ),

            // PageView
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _screens.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemBuilder: (_, index) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(_screens[index]["image"], height: 220),
                      const SizedBox(height: 30),
                      Text(
                        _isEnglish
                            ? _screens[index]["title_en"]
                            : _screens[index]["title_sw"],
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1F9FD9),
                        ),
                      ),
                      const SizedBox(height: 15),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30),
                        child: Text(
                          _isEnglish
                              ? _screens[index]["subtitle_en"]
                              : _screens[index]["subtitle_sw"],
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.black87,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            // Indicator Dots
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _screens.length,
                (index) => Container(
                  margin: const EdgeInsets.all(4),
                  width: _currentPage == index ? 14 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _currentPage == index
                        ? const Color(0xFFFCCC0A) // yellow active
                        : Colors.grey[300],
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1F9FD9),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () async {
                    if (_currentPage == _screens.length - 1) {
                      final prefs = await SharedPreferences.getInstance();
                      await prefs.setBool('seenOnboarding', true);

                      Get.offNamed('/webview'); // go to app home
                    } else {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 500),
                        curve: Curves.ease,
                      );
                    }
                  },
                  child: Text(
                    _currentPage == _screens.length - 1
                        ? (_isEnglish ? "Get Started" : "Anza Sasa")
                        : (_isEnglish ? "Next" : "Endelea"),
                    style: const TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
