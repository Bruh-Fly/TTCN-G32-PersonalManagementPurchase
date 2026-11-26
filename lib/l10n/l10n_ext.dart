import 'package:flutter/widgets.dart';

import 'app_localizations.dart';
import 'app_localizations_vi.dart';

/// Tiện ích lấy [AppLocalizations] an toàn cho mọi widget/screen,
/// tự động fallback về tiếng Việt trong các test nhỏ không khai báo delegates.
extension AppL10nExt on BuildContext {
  AppLocalizations get l10n =>
      AppLocalizations.of(this) ?? AppLocalizationsVi();

  bool get isEnglish =>
      (Localizations.maybeLocaleOf(this)?.languageCode ?? 'vi') == 'en';
}
