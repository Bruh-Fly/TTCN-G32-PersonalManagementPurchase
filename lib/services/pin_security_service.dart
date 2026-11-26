import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'biometric_auth_service.dart';
import 'hive_service.dart';

class PinVerifyResult {
  final bool success;
  final bool locked;
  final int remainingAttempts;
  final Duration lockoutRemaining;

  const PinVerifyResult({
    required this.success,
    required this.locked,
    required this.remainingAttempts,
    required this.lockoutRemaining,
  });
}

/// Quản lý băm PIN với salt ngẫu nhiên mật mã (`Random.secure`),
/// giới hạn số lần nhập sai (tối đa 5 lần trước khi khóa tạm) và exponential backoff.
///
/// Thời gian khóa tạm dùng đồng hồ đơn điệu (`SystemClock.elapsedRealtime()` trên Android,
/// fallback `Stopwatch` đơn điệu) nên chỉnh giờ hệ thống về tương lai KHÔNG thể vượt khóa.
class PinSecurityService {
  PinSecurityService._();

  static const MethodChannel _securityChannel = MethodChannel(
    'com.money_checker/security',
  );

  static const String _hashKey = 'pin_hash';
  static const String _saltKey = 'pin_salt';
  static const String _attemptsKey = 'pin_failed_attempts';
  static const String _legacyLockedUntilKey = 'pin_locked_until_ms';
  static const String _lockedAtElapsedKey = 'pin_locked_at_elapsed_ms';
  static const String _lockedUntilElapsedKey = 'pin_locked_until_elapsed_ms';
  static const String _lockDurationKey = 'pin_lock_duration_ms';

  static const int maxAttemptsBeforeLock = 5;

  /// Fallback đơn điệu khi không chạy trên Android (ví dụ test/desktop).
  static final Stopwatch _fallbackStopwatch = Stopwatch()..start();
  static bool _channelUnsupported = false;

  /// Hook cho unit test giả lập đồng hồ đơn điệu `elapsedRealtime` (ms).
  @visibleForTesting
  static Future<int> Function()? elapsedRealtimeProvider;

  @visibleForTesting
  static void resetClockProvider() {
    elapsedRealtimeProvider = null;
    _channelUnsupported = false;
  }

  static bool get hasPin => HiveService.settings.get(_hashKey) is String;

  static int get failedAttempts =>
      (HiveService.settings.get(_attemptsKey, defaultValue: 0) as int?) ?? 0;

  static Future<int> currentElapsedRealtimeMs() async {
    final custom = elapsedRealtimeProvider;
    if (custom != null) return custom();
    if (!_channelUnsupported) {
      try {
        final elapsed = await _securityChannel.invokeMethod<int>(
          'getElapsedRealtime',
        );
        if (elapsed != null && elapsed >= 0) return elapsed;
      } on MissingPluginException {
        _channelUnsupported = true;
      } on PlatformException {
        // Fallback sang Stopwatch đơn điệu nếu native gặp lỗi.
      }
    }
    return _fallbackStopwatch.elapsedMilliseconds;
  }

  static String generateSecureSalt({int byteLength = 16}) {
    final random = Random.secure();
    final bytes = List<int>.generate(byteLength, (_) => random.nextInt(256));
    return base64UrlEncode(bytes);
  }

  static String hashPin(String pin, String salt) =>
      sha256.convert(utf8.encode('$salt:$pin')).toString();

  static Future<void> setPin(String pin) async {
    final salt = generateSecureSalt();
    await HiveService.settings.put(_saltKey, salt);
    await HiveService.settings.put(_hashKey, hashPin(pin, salt));
    await resetLockout();
  }

  static Future<void> clearPin() async {
    await HiveService.settings.delete(_hashKey);
    await HiveService.settings.delete(_saltKey);
    await BiometricAuthService.setEnabled(false);
    await resetLockout();
  }

  static Future<void> resetLockout() async {
    await HiveService.settings.delete(_attemptsKey);
    await HiveService.settings.delete(_legacyLockedUntilKey);
    await HiveService.settings.delete(_lockedAtElapsedKey);
    await HiveService.settings.delete(_lockedUntilElapsedKey);
    await HiveService.settings.delete(_lockDurationKey);
  }

  /// Trả về thời gian khóa tạm còn lại dựa trên đồng hồ đơn điệu `elapsedRealtime`.
  /// Nếu thiết bị vừa khởi động lại (`currentElapsed < lockedAtElapsed`), giữ khóa an toàn
  /// bằng cách neo lại thời lượng khóa từ `currentElapsed` thay vì mở khóa sớm.
  static Future<Duration> lockoutRemainingAsync({int? elapsedRealtimeMs}) async {
    final lockedUntilElapsed =
        HiveService.settings.get(_lockedUntilElapsedKey) as int?;
    final lockedAtElapsed =
        HiveService.settings.get(_lockedAtElapsedKey) as int?;
    final lockDurationMs = HiveService.settings.get(_lockDurationKey) as int?;

    if (lockedUntilElapsed == null) {
      // Tương thích dữ liệu cũ (nếu đang khóa từ bản trước khi nâng cấp):
      final legacyUntil =
          HiveService.settings.get(_legacyLockedUntilKey) as int?;
      if (legacyUntil == null) return Duration.zero;
      final remainingLegacy =
          legacyUntil - DateTime.now().millisecondsSinceEpoch;
      await HiveService.settings.delete(_legacyLockedUntilKey);
      if (remainingLegacy <= 0) return Duration.zero;
      final capped = remainingLegacy.clamp(1000, 300000);
      final current = elapsedRealtimeMs ?? await currentElapsedRealtimeMs();
      await HiveService.settings.put(_lockedAtElapsedKey, current);
      await HiveService.settings.put(_lockedUntilElapsedKey, current + capped);
      await HiveService.settings.put(_lockDurationKey, capped);
      return Duration(milliseconds: capped);
    }

    final currentElapsed = elapsedRealtimeMs ?? await currentElapsedRealtimeMs();

    // Thiết bị vừa khởi động lại -> đồng hồ elapsedRealtime quay về nhỏ hơn mốc khóa ban đầu.
    // Giữ nguyên khóa an toàn, không cho vượt khóa bằng cách tắt/bật máy.
    if (lockedAtElapsed != null && currentElapsed < lockedAtElapsed) {
      final fallbackDuration = (lockedUntilElapsed - lockedAtElapsed).clamp(
        1000,
        300000,
      );
      final safeDuration = (lockDurationMs != null && lockDurationMs > 0)
          ? lockDurationMs
          : fallbackDuration;
      await HiveService.settings.put(_lockedAtElapsedKey, currentElapsed);
      await HiveService.settings.put(
        _lockedUntilElapsedKey,
        currentElapsed + safeDuration,
      );
      await HiveService.settings.put(_lockDurationKey, safeDuration);
      return Duration(milliseconds: safeDuration);
    }

    final remainingMs = lockedUntilElapsed - currentElapsed;
    if (remainingMs <= 0) return Duration.zero;
    return Duration(milliseconds: remainingMs);
  }

  static Duration _backoffForAttempts(int attempts) {
    if (attempts < maxAttemptsBeforeLock) return Duration.zero;
    if (attempts == maxAttemptsBeforeLock) return const Duration(seconds: 30);
    if (attempts == maxAttemptsBeforeLock + 1) {
      return const Duration(seconds: 60);
    }
    return const Duration(minutes: 5);
  }

  static Future<PinVerifyResult> verify(
    String pin, {
    int? elapsedRealtimeMs,
  }) async {
    final currentElapsed = elapsedRealtimeMs ?? await currentElapsedRealtimeMs();
    final activeLock = await lockoutRemainingAsync(
      elapsedRealtimeMs: currentElapsed,
    );
    if (activeLock > Duration.zero) {
      return PinVerifyResult(
        success: false,
        locked: true,
        remainingAttempts: 0,
        lockoutRemaining: activeLock,
      );
    }

    final salt = HiveService.settings.get(_saltKey, defaultValue: '') as String;
    final expected = HiveService.settings.get(_hashKey);
    if (expected is String && expected == hashPin(pin, salt)) {
      await resetLockout();
      return const PinVerifyResult(
        success: true,
        locked: false,
        remainingAttempts: maxAttemptsBeforeLock,
        lockoutRemaining: Duration.zero,
      );
    }

    final nextAttempts = failedAttempts + 1;
    await HiveService.settings.put(_attemptsKey, nextAttempts);

    final backoff = _backoffForAttempts(nextAttempts);
    if (backoff > Duration.zero) {
      final durationMs = backoff.inMilliseconds;
      await HiveService.settings.put(_lockedAtElapsedKey, currentElapsed);
      await HiveService.settings.put(
        _lockedUntilElapsedKey,
        currentElapsed + durationMs,
      );
      await HiveService.settings.put(_lockDurationKey, durationMs);
      await HiveService.settings.delete(_legacyLockedUntilKey);
      return PinVerifyResult(
        success: false,
        locked: true,
        remainingAttempts: 0,
        lockoutRemaining: backoff,
      );
    }

    return PinVerifyResult(
      success: false,
      locked: false,
      remainingAttempts: maxAttemptsBeforeLock - nextAttempts,
      lockoutRemaining: Duration.zero,
    );
  }
}
