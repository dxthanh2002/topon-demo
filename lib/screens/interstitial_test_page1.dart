import 'package:flutter/material.dart';

import '../ads/managers/interstitial_manager.dart';
import '../ads/managers/rewarded_manager.dart';
import '../ads/managers/banner_manager.dart';

class InterstitialTestPage extends StatefulWidget {
  final bool adsReady;

  const InterstitialTestPage({
    Key? key,
    required this.adsReady,
  }) : super(key: key);

  @override
  State<InterstitialTestPage> createState() => _InterstitialTestPageState();
}

class _InterstitialTestPageState extends State<InterstitialTestPage> {
  @override
  void initState() {
    super.initState();
    BannerManager.init();
    BannerManager.load();
  }

  @override
  void dispose() {
    debugPrint('🧹 Remove banner on InterstitialTestPage');
    BannerManager.remove();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ads Test')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// ================= INTERSTITIAL =================
            ElevatedButton(
              onPressed: widget.adsReady
                  ? () async {
                      debugPrint('👉 User tapped Show Interstitial');

                      // ⚠️ show() có thể fail / no-fill / 4001
                      await InterstitialManager.show();

                      // 🔥 QUY TẮC UX:
                      // Ads có hay không → user vẫn đi tiếp
                      _goNext(context);
                    }
                  : null,
              child: Text(
                widget.adsReady ? 'Show Interstitial' : 'Initializing ads...',
              ),
            ),

            const SizedBox(height: 16),

            /// ================= REWARDED =================
            ElevatedButton(
              onPressed: widget.adsReady
                  ? () async {
                      debugPrint('👉 User tapped Show Rewarded');

                      final result = await RewardedManager.showAndWait(
                        rewardData: {
                          'type': 'coin',
                          'amount': 50,
                          'from': 'ads_test_page',
                        },
                      );

                      debugPrint('🎯 Reward result = $result');

                      if (result == null) {
                        debugPrint('❌ Rewarded not ready');
                        return;
                      }

                      switch (result.status) {
                        case RewardResultStatus.success:
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('🎉 Reward earned!'),
                            ),
                          );

                          _goNext(context);

                          break;

                        case RewardResultStatus.cancelled:
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Bạn chưa xem hết video'),
                            ),
                          );
                          break;

                        case RewardResultStatus.failed:
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Quảng cáo lỗi, thử lại sau'),
                            ),
                          );
                          break;
                      }
                    }
                  : null,
              child: const Text('Show Rewarded'),
            ),
          ],
        ),
      ),
    );
  }

  /// =====================================================
  /// 👉 Điều hướng sang màn tiếp theo (KHÔNG phụ thuộc ads)
  /// =====================================================
  void _goNext(BuildContext context) {
    debugPrint('➡️ Go to next page');

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const NextPage(),
      ),
    );
  }
}

/// =====================================================
/// MÀN HÌNH TIẾP THEO (demo)
/// =====================================================
class NextPage extends StatelessWidget {
  const NextPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Next Page')),
      body: const Center(
        child: Text(
          '🎉 You are on the next page',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
