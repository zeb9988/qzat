import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

class WebViewScreen extends StatefulWidget {
  const WebViewScreen({super.key});

  @override
  State<WebViewScreen> createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {
  bool _isConnected = true;
  late final WebViewController _controller;
  late StreamSubscription _subscription;

  final String _url = "https://qzat.co.tz/customer/login.php?lang=sw";

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted);

    // Initial check + load
    _checkInternet(initialLoad: true);

    // Listen for connectivity changes
    _subscription = Connectivity().onConnectivityChanged.listen((_) {
      _checkInternet();
    });
  }

  Future<void> _checkInternet({bool initialLoad = false}) async {
    try {
      final result = await InternetAddress.lookup("google.com");
      if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
        setState(() => _isConnected = true);

        if (initialLoad) {
          _controller.loadRequest(Uri.parse(_url));
        } else {
          // Reload if connection was restored
          final currentUrl = await _controller.currentUrl();
          if (currentUrl == null || currentUrl.isEmpty) {
            _controller.loadRequest(Uri.parse(_url));
          }
        }
        return;
      }
    } on SocketException catch (_) {
      setState(() => _isConnected = false);
    }
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _isConnected
          ? SafeArea(child: WebViewWidget(controller: _controller))
          : _noInternetWidget(),
    );
  }

  Widget _noInternetWidget() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.wifi_off, size: 80, color: Colors.grey),
          const SizedBox(height: 20),
          const Text(
            "No Internet Connection",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () => _checkInternet(initialLoad: true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.white),
            child: const Text("Retry"),
          ),
        ],
      ),
    );
  }
}
