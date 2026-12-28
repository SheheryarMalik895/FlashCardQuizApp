import 'package:flutter/services.dart';
import 'package:get/get.dart';

import 'settings_service.dart';

/// Plays short study tones when "Sound Effects" is enabled in settings.
class SoundService {
  static const _channel = MethodChannel('flashcardquiz/sound');

  static void playFlip() => _play('flip');
  static void playMastered() => _play('mastered');

  static Future<void> _play(String tone) async {
    if (!Get.isRegistered<SettingsService>() ||
        !Get.find<SettingsService>().soundEffects.value) {
      return;
    }
    try {
      await _channel.invokeMethod<void>('play', tone);
    } on MissingPluginException {
      // Only Android provides the native tones.
    } on PlatformException {
      // A missing tone must never interrupt studying.
    }
  }
}
