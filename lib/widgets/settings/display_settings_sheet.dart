import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../../services/display_settings_service.dart';

String textScaleLabel(BuildContext context, TextScaleLevel level) {
  final l10n = AppLocalizations.of(context);
  switch (level) {
    case TextScaleLevel.small:
      return l10n?.sizeSmall ?? 'Nhỏ';
    case TextScaleLevel.medium:
      return l10n?.sizeMedium ?? 'Vừa';
    case TextScaleLevel.large:
      return l10n?.sizeLarge ?? 'Lớn';
    case TextScaleLevel.extraLarge:
      return l10n?.sizeExtraLarge ?? 'Rất lớn';
  }
}

String iconSizeLabel(BuildContext context, IconSizeLevel level) {
  final l10n = AppLocalizations.of(context);
  switch (level) {
    case IconSizeLevel.small:
      return l10n?.sizeSmall ?? 'Nhỏ';
    case IconSizeLevel.medium:
      return l10n?.sizeMedium ?? 'Vừa';
    case IconSizeLevel.large:
      return l10n?.sizeLarge ?? 'Lớn';
  }
}

Future<void> showDisplaySettingsSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (ctx) => const _DisplaySettingsSheet(),
  );
}

class _DisplaySettingsSheet extends StatelessWidget {
  const _DisplaySettingsSheet();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return SafeArea(
      child: ValueListenableBuilder(
        valueListenable: DisplaySettingsService.listenable,
        builder: (context, _, _) {
          final currentText = DisplaySettingsService.textScaleLevel;
          final currentIcon = DisplaySettingsService.iconSizeLevel;

          return SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n?.settingsDisplay ?? 'Hiển thị',
                  style: theme.textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                Text(
                  l10n?.settingsTextSize ?? 'Cỡ chữ',
                  style: theme.textTheme.titleSmall,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final level in TextScaleLevel.values)
                      ChoiceChip(
                        label: Text(textScaleLabel(context, level)),
                        selected: currentText == level,
                        onSelected: (_) =>
                            DisplaySettingsService.setTextScaleLevel(level),
                      ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  l10n?.settingsIconSize ?? 'Cỡ icon',
                  style: theme.textTheme.titleSmall,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final level in IconSizeLevel.values)
                      ChoiceChip(
                        label: Text(iconSizeLabel(context, level)),
                        selected: currentIcon == level,
                        onSelected: (_) =>
                            DisplaySettingsService.setIconSizeLevel(level),
                      ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
