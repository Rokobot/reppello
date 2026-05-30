import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

/// A timer service that runs the Hz repel tone for a user-defined duration.
/// Uses wakelock to keep the device awake and local notifications for
/// background awareness. Fully singleton and observable via ValueNotifier.
class RepelTimerService {
  RepelTimerService._();
  static final instance = RepelTimerService._();

  static const _notifId = 42;
  static const _channelId = 'repel_timer';

  final _plugin = FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  // ── Observable state ────────────────────────────────────────────────────────

  /// Total countdown seconds set by user.
  final ValueNotifier<int> totalSeconds = ValueNotifier(0);

  /// Remaining seconds.
  final ValueNotifier<int> remainingSeconds = ValueNotifier(0);

  /// Whether the timer is currently running.
  final ValueNotifier<bool> isRunning = ValueNotifier(false);

  Timer? _timer;

  // ── Init ────────────────────────────────────────────────────────────────────

  Future<void> init() async {
    if (_initialized) return;
    _initialized = true;

    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: false,
    );
    await _plugin.initialize(
      const InitializationSettings(android: android, iOS: ios),
    );

    // Create notification channel on Android
    const channel = AndroidNotificationChannel(
      _channelId,
      'Repel Timer',
      description: 'Shows countdown while the repelling tone plays.',
      importance: Importance.low,
      playSound: false,
      enableVibration: false,
    );
    await _plugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
  }

  // ── Controls ─────────────────────────────────────────────────────────────────

  /// Start the timer with [seconds] duration.
  Future<void> start(int seconds) async {
    await stop();
    totalSeconds.value = seconds;
    remainingSeconds.value = seconds;
    isRunning.value = true;

    // Keep screen / CPU awake
    await WakelockPlus.enable();

    await _showNotification(seconds);

    _timer = Timer.periodic(const Duration(seconds: 1), (_) async {
      final rem = remainingSeconds.value - 1;
      if (rem <= 0) {
        await stop();
        await _showFinishedNotification();
      } else {
        remainingSeconds.value = rem;
        // Update notification every 10 s to reduce overhead
        if (rem % 10 == 0) await _showNotification(rem);
      }
    });
  }

  Future<void> stop() async {
    _timer?.cancel();
    _timer = null;
    isRunning.value = false;
    await WakelockPlus.disable();
    await _plugin.cancel(_notifId);
  }

  void reset() {
    stop();
    remainingSeconds.value = totalSeconds.value;
  }

  // ── Notifications ─────────────────────────────────────────────────────────

  Future<void> _showNotification(int remaining) async {
    final mins = remaining ~/ 60;
    final secs = remaining % 60;
    final label =
        '${mins.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';

    await _plugin.show(
      _notifId,
      'Repello — Ton Çalır 🔊',
      'Qalan vaxt: $label',
      NotificationDetails(
        android: AndroidNotificationDetails(
          _channelId,
          'Repel Timer',
          importance: Importance.low,
          priority: Priority.low,
          ongoing: true,
          playSound: false,
          enableVibration: false,
          showWhen: false,
          icon: '@mipmap/ic_launcher',
        ),
        iOS: const DarwinNotificationDetails(
          presentAlert: false,
          presentBadge: false,
          presentSound: false,
        ),
      ),
    );
  }

  Future<void> _showFinishedNotification() async {
    await _plugin.show(
      _notifId + 1,
      'Repello — Timer Bitti ✅',
      'Müəyyən edilmiş müddət başa çatdı.',
      NotificationDetails(
        android: AndroidNotificationDetails(
          _channelId,
          'Repel Timer',
          importance: Importance.defaultImportance,
          priority: Priority.defaultPriority,
          playSound: false,
        ),
        iOS: const DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: false,
          presentSound: false,
        ),
      ),
    );
  }

  void dispose() {
    stop();
    totalSeconds.dispose();
    remainingSeconds.dispose();
    isRunning.dispose();
  }
}
