package com.example.laba14

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

class MainActivity : FlutterActivity() {
    private val CHANNEL = "lab14/native"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result ->
                if (call.method == "getCurrentDate") {
                    val sdf = SimpleDateFormat("dd.MM.yyyy", Locale.getDefault())
                    val dateString = sdf.format(Date())
                    result.success(dateString)
                } else {
                    result.notImplemented()
                }
            }
    }
}
