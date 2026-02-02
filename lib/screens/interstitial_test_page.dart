import 'package:flutter/material.dart';
import '../ads/managers/interstitial_manager.dart';
import '../ads/managers/rewarded_manager.dart';

class InterstitialTestPage extends StatelessWidget {
  final bool adsReady;

  const InterstitialTestPage({
    Key? key,
    required this.adsReady,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ads Test')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// INTERSTITIAL
            ElevatedButton(
              onPressed: adsReady
                  ? () {
                      InterstitialManager.show();
                    }
                  : null,
              child: Text(
                adsReady ? 'Show Interstitial' : 'Initializing ads...',
              ),
            ),

            const SizedBox(height: 16),

            /// ================= REWARDED =================
            ElevatedButton(
              onPressed: adsReady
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
                          debugPrint(
                            '✅ SUCCESS rewardData=${result.rewardData}',
                          );

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('🎉 Reward earned!'),
                            ),
                          );
                          break;

                        case RewardResultStatus.cancelled:
                          debugPrint('⚠️ User closed video early');

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Bạn chưa xem hết video'),
                            ),
                          );
                          break;

                        case RewardResultStatus.failed:
                          debugPrint('❌ Rewarded failed');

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
}
