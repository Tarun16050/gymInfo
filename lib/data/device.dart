import 'package:flutter/services.dart';

/// Small bridge to the phone: vibration and keeping the screen on.
class Device {
  static const _channel = MethodChannel('gym_starter/device');

  static Future<void> vibrate() async {
    try {
      await _channel.invokeMethod<void>('vibrate');
    } catch (_) {
      await HapticFeedback.vibrate();
    }
  }

  static Future<void> keepScreenOn(bool on) async {
    try {
      await _channel.invokeMethod<void>('keepScreenOn', on);
    } catch (_) {
      // Not available on this platform. The timer still works.
    }
  }
}
