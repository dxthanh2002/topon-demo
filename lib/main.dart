import 'package:flutter/material.dart';

import 'ads/ads_initializer.dart';

import 'screens/interstitial_test_page1.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await TopOnInitializer.init(enableLog: true);
//   runApp(const MyApp());
// }

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _adsReady = false;

  @override
  void initState() {
    super.initState();

    /// ⏳ Chờ frame đầu tiên → Activity / ViewController ready
    WidgetsBinding.instance.addPostFrameCallback((_) {
      AdsInitializer.init(
        onReady: () {
          if (!mounted) return;
          setState(() {
            _adsReady = true;
          });
        },
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: InterstitialTestPage(
        adsReady: _adsReady,
      ),
    );
  }
}
