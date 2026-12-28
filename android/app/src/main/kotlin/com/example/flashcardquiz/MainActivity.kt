package com.example.flashcardquiz

import android.media.AudioManager
import android.media.ToneGenerator
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private var toneGenerator: ToneGenerator? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "flashcardquiz/sound")
            .setMethodCallHandler { call, result ->
                if (call.method == "play") {
                    playTone(call.arguments as? String)
                    result.success(null)
                } else {
                    result.notImplemented()
                }
            }
    }

    private fun playTone(name: String?) {
        try {
            val generator = toneGenerator
                ?: ToneGenerator(AudioManager.STREAM_MUSIC, 50).also { toneGenerator = it }
            if (name == "mastered") {
                generator.startTone(ToneGenerator.TONE_PROP_ACK, 150)
            } else {
                generator.startTone(ToneGenerator.TONE_PROP_BEEP, 40)
            }
        } catch (_: RuntimeException) {
            // The device has no free audio track right now.
        }
    }

    override fun onDestroy() {
        toneGenerator?.release()
        toneGenerator = null
        super.onDestroy()
    }
}
