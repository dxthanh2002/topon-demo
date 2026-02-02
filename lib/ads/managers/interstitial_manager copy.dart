// lib/ads/managers/interstitial/interstitial_manager.dart
import 'dart:developer';
import 'package:secmtp_sdk/at_index.dart';

import '../config/topon_placement.dart';

enum InterstitialState {
  idle,
  loading,
  ready,
  showing,
}

class InterstitialManager {
  static bool _initialized = false;
  static InterstitialState _state = InterstitialState.idle;

  static int _retryCount = 0;
  static const int _maxRetry = 3;

  /// ================= INIT =================

  static void init() {
    if (_initialized) return;
    _initialized = true;

    ATListenerManager.interstitialEventHandler.listen(_onEvent);

    load(); // 🔥 preload ngay khi app sẵn sàng
  }

  /// ================= PUBLIC =================

  static bool get isReady => _state == InterstitialState.ready;

  static void load() {
    if (_state == InterstitialState.loading ||
        _state == InterstitialState.ready) return;

    log('[Interstitial] load()');
    _state = InterstitialState.loading;

    ATInterstitialManager.loadInterstitialAd(
      placementID: TopOnPlacement.interstitial,
      extraMap: const {},
    );
  }

  static void show() {
    log('[Interstitial] show() state=$_state');

    if (_state != InterstitialState.ready) {
      log('[Interstitial] ❌ not ready');
      return;
    }

    _state = InterstitialState.showing;

    ATInterstitialManager.showInterstitialAd(
      placementID: TopOnPlacement.interstitial,
    );
  }

  /// ================= EVENT =================

  static void _onEvent(ATInterstitialResponse event) {
    log('[Interstitial] event=${event.interstatus}');

    switch (event.interstatus) {
      case InterstitialStatus.interstitialAdDidFinishLoading:
        _state = InterstitialState.ready;
        _retryCount = 0; // reset retry
        log('[Interstitial] READY');
        break;

      case InterstitialStatus.interstitialDidShowSucceed:
        _state = InterstitialState.showing;
        break;

      case InterstitialStatus.interstitialAdDidClose:
        _state = InterstitialState.idle;
        // ❌ KHÔNG load ngay
        break;

      case InterstitialStatus.interstitialFailedToShow:
      case InterstitialStatus.interstitialAdFailToLoadAD:
      case InterstitialStatus.interstitialDidFailToPlayVideo:
        log('[Interstitial] ❌ failed');

        _state = InterstitialState.idle;

        if (_retryCount < _maxRetry) {
          _retryCount++;
          Future.delayed(const Duration(seconds: 10), () {
            load();
          });
        }
        break;

      default:
        break;
    }
  }
}
