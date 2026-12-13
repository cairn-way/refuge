package io.github.cairn_way.refuge

import android.annotation.TargetApi
import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.content.pm.ServiceInfo
import android.graphics.drawable.Icon
import android.media.AudioAttributes
import android.media.AudioFocusRequest
import android.media.AudioManager
import android.os.Build
import android.os.IBinder
import android.os.PowerManager

/**
 * Keeps the app in the foreground while an ambient sound plays, so that
 * Android lets it go on once the phone is locked. The sound itself is played
 * from Dart: this shows the notification and passes on what the system asks
 * of the sound.
 */
class PlaybackService : Service() {
    private lateinit var audio: AudioManager
    private lateinit var awake: PowerManager.WakeLock

    private val unplugged = object : BroadcastReceiver() {
        override fun onReceive(context: Context, intent: Intent) = requestStop()
    }

    // A call takes the sound and gives it back. Another app that starts
    // playing keeps it, and the service would stay up for a sound nobody hears.
    private val focusChange = AudioManager.OnAudioFocusChangeListener { change ->
        when (change) {
            AudioManager.AUDIOFOCUS_LOSS -> requestStop()
            AudioManager.AUDIOFOCUS_LOSS_TRANSIENT -> onRequest?.invoke("pause")
            AudioManager.AUDIOFOCUS_GAIN -> onRequest?.invoke("resume")
        }
    }

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onCreate() {
        super.onCreate()
        audio = getSystemService(AudioManager::class.java)
        awake = getSystemService(PowerManager::class.java)
            .newWakeLock(PowerManager.PARTIAL_WAKE_LOCK, "refuge:playback")
            .apply { setReferenceCounted(false) }
        val filter = IntentFilter(AudioManager.ACTION_AUDIO_BECOMING_NOISY)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            registerReceiver(unplugged, filter, Context.RECEIVER_NOT_EXPORTED)
        } else {
            registerReceiver(unplugged, filter)
        }
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        if (intent == null || intent.action == ACTION_STOP || !takeFocus()) {
            requestStop()
            return START_NOT_STICKY
        }
        val notification = notification(
            intent.getStringExtra(TITLE).orEmpty(),
            intent.getStringExtra(TEXT).orEmpty(),
            intent.getStringExtra(STOP_LABEL).orEmpty(),
        )
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            startForeground(NOTIFICATION_ID, notification, ServiceInfo.FOREGROUND_SERVICE_TYPE_MEDIA_PLAYBACK)
        } else {
            startForeground(NOTIFICATION_ID, notification)
        }
        // The timer that ends the sound runs in Dart, and nothing else
        // promises it a processor once the screen is off.
        awake.acquire()
        return START_NOT_STICKY
    }

    // Android does not end a process that has a foreground service when its
    // app is swiped away, so the sound would outlive its screen.
    override fun onTaskRemoved(rootIntent: Intent?) = requestStop()

    override fun onDestroy() {
        awake.release()
        dropFocus()
        unregisterReceiver(unplugged)
        super.onDestroy()
    }

    private fun requestStop() {
        onRequest?.invoke("stop")
        stopSelf()
    }

    private fun takeFocus(): Boolean {
        val result = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            audio.requestAudioFocus(focusRequest())
        } else {
            @Suppress("DEPRECATION")
            audio.requestAudioFocus(focusChange, AudioManager.STREAM_MUSIC, AudioManager.AUDIOFOCUS_GAIN)
        }
        return result == AudioManager.AUDIOFOCUS_REQUEST_GRANTED
    }

    private fun dropFocus() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            audio.abandonAudioFocusRequest(focusRequest())
        } else {
            @Suppress("DEPRECATION")
            audio.abandonAudioFocus(focusChange)
        }
    }

    @TargetApi(Build.VERSION_CODES.O)
    private fun focusRequest() = AudioFocusRequest.Builder(AudioManager.AUDIOFOCUS_GAIN)
        .setAudioAttributes(
            AudioAttributes.Builder()
                .setUsage(AudioAttributes.USAGE_MEDIA)
                .setContentType(AudioAttributes.CONTENT_TYPE_MUSIC)
                .build(),
        )
        .setOnAudioFocusChangeListener(focusChange)
        .build()

    private fun notification(title: String, text: String, stopLabel: String): Notification {
        val builder = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            getSystemService(NotificationManager::class.java).createNotificationChannel(
                NotificationChannel(CHANNEL_ID, title, NotificationManager.IMPORTANCE_LOW),
            )
            Notification.Builder(this, CHANNEL_ID)
        } else {
            @Suppress("DEPRECATION")
            Notification.Builder(this)
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            // Android 12 and later hold a service notification back for ten
            // seconds unless told otherwise.
            builder.setForegroundServiceBehavior(Notification.FOREGROUND_SERVICE_IMMEDIATE)
        }
        val stop = PendingIntent.getService(
            this,
            0,
            Intent(this, PlaybackService::class.java).setAction(ACTION_STOP),
            PendingIntent.FLAG_IMMUTABLE,
        )
        return builder
            .setSmallIcon(R.drawable.ic_notification)
            .setContentTitle(title)
            .setContentText(text)
            .setContentIntent(
                PendingIntent.getActivity(
                    this,
                    0,
                    packageManager.getLaunchIntentForPackage(packageName),
                    PendingIntent.FLAG_IMMUTABLE,
                ),
            )
            .setOngoing(true)
            .setVisibility(Notification.VISIBILITY_PUBLIC)
            .addAction(Notification.Action.Builder(null as Icon?, stopLabel, stop).build())
            .build()
    }

    companion object {
        const val CHANNEL = "io.github.cairn_way.refuge/playback"
        const val TITLE = "title"
        const val TEXT = "text"
        const val STOP_LABEL = "stopLabel"

        private const val ACTION_STOP = "io.github.cairn_way.refuge.STOP_SOUND"
        private const val CHANNEL_ID = "playback"

        // 1 and 2 are the reminders scheduled from Dart.
        private const val NOTIFICATION_ID = 3

        var onRequest: ((String) -> Unit)? = null
    }
}
