package io.github.cairn_way.refuge

import android.content.Intent
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val channel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, PlaybackService.CHANNEL)
        channel.setMethodCallHandler { call, result ->
            val service = Intent(this, PlaybackService::class.java)
            when (call.method) {
                "start" -> try {
                    startService(
                        service
                            .putExtra(PlaybackService.TITLE, call.argument<String>("title"))
                            .putExtra(PlaybackService.TEXT, call.argument<String>("text"))
                            .putExtra(PlaybackService.STOP_LABEL, call.argument<String>("stopLabel")),
                    )
                    result.success(null)
                } catch (e: IllegalStateException) {
                    // Android refuses to start a service from the background.
                    result.error("refused", e.message, null)
                }
                "stop" -> {
                    stopService(service)
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
        PlaybackService.onRequest = { channel.invokeMethod(it, null) }
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        PlaybackService.onRequest = null
        stopService(Intent(this, PlaybackService::class.java))
        super.cleanUpFlutterEngine(flutterEngine)
    }
}
