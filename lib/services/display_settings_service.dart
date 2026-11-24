import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'hive_service.dart';

enum TextScaleLevel {
  small(0.85, 'small'),
  medium(1.0, 'medium'),
  large(1.15, 'large'),
  extraLarge(1.3, 'extra_large');

  final double factor;
  final String storageKey;
  const TextScaleLevel(this.factor, this.storageKey);

  static TextScaleLevel fromStorage(Object? raw) {
    if (raw is String) {
      for (final level in values) {
        if (level.storageKey == raw) return level;
      }
    }
    return TextScaleLevel.medium;
  }
}

enum IconSizeLevel {
  small(20.0, 'small'),
  medium(24.0, 'medium'),
  large(28.0, 'large');

  final double size;
  final String storageKey;
  const IconSizeLevel(this.size, this.storageKey);

  static IconSizeLevel fromStorage(Object? raw) {
    if (raw is String) {
      for (final level in values) {
        if (level.storageKey == raw) return level;
      }
    }
    return IconSizeLevel.medium;
  }
}

/// Quản lý cài đặt hiển thị (Cỡ chữ 4 mức & Cỡ icon 3 mức) lưu trong `app_settings`.
/// Người dùng cũ chưa có khóa mặc định rơi về Vừa (1.0 / 24.0), không gây lỗi.
class DisplaySettingsService {
  DisplaySettingsService._();

  static const String textScaleKey = 'display_text_scale';
  static const String iconSizeKey = 'display_icon_size';

  static const double minEffectiveTextScale = 0.8;
  static const double maxEffectiveTextScale = 2.0;

  static ValueListenable<Box<dynamic>> get listenable =>
      HiveService.settings.listenable(keys: const [textScaleKey, iconSizeKey]);

  static TextScaleLevel get textScaleLevel =>
      TextScaleLevel.fromStorage(HiveService.settings.get(textScaleKey));

  static double get textScale => textScaleLevel.factor;

  static IconSizeLevel get iconSizeLevel =>
      IconSizeLevel.fromStorage(HiveService.settings.get(iconSizeKey));

  static double get iconSize => iconSizeLevel.size;

  /// Nhân hệ số người dùng chọn với hệ số hệ thống, giới hạn trong [0.8, 2.0].
  static double effectiveTextScale(double systemScale) =>
      (systemScale * textScale).clamp(
        minEffectiveTextScale,
        maxEffectiveTextScale,
      );

  static Future<void> setTextScaleLevel(TextScaleLevel level) async {
    await HiveService.settings.put(textScaleKey, level.storageKey);
  }

  static Future<void> setIconSizeLevel(IconSizeLevel level) async {
    await HiveService.settings.put(iconSizeKey, level.storageKey);
  }
}
