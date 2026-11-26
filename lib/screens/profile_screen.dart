import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:money_checker/app_routes.dart';
import 'package:money_checker/l10n/l10n_ext.dart';
import 'package:money_checker/services/backup_service.dart';
import 'package:money_checker/services/biometric_auth_service.dart';
import 'package:money_checker/services/category_service.dart';
import 'package:money_checker/services/currency_service.dart';
import 'package:money_checker/services/display_settings_service.dart';
import 'package:money_checker/services/hive_service.dart';
import 'package:money_checker/services/locale_service.dart';
import 'package:money_checker/services/pin_security_service.dart';
import 'package:money_checker/services/privacy_service.dart';
import 'package:money_checker/services/theme_service.dart';
import 'package:money_checker/theme/app_colors.dart';
import 'package:money_checker/utils/currency_data.dart';
import 'package:money_checker/utils/error_logger.dart';
import 'package:money_checker/widgets/common/confirm_dialog.dart';
import 'package:money_checker/widgets/settings/display_settings_sheet.dart';
import 'package:money_checker/widgets/settings/exchange_rates_sheet.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _busy = false;
  bool _biometricSupported = false;

  @override
  void initState() {
    super.initState();
    _loadBiometricSupport();
  }

  Future<void> _loadBiometricSupport() async {
    final supported = await BiometricAuthService.isDeviceCapable();
    if (mounted) setState(() => _biometricSupported = supported);
  }

  String _themeLabel(BuildContext context, ThemeMode mode) {
    final l10n = context.l10n;
    switch (mode) {
      case ThemeMode.light:
        return l10n.themeLight;
      case ThemeMode.dark:
        return l10n.themeDark;
      case ThemeMode.system:
        return l10n.themeSystem;
    }
  }

  String _localeLabel(BuildContext context, String code) {
    final l10n = context.l10n;
    switch (code) {
      case LocaleService.codeVi:
        return l10n.languageVietnamese;
      case LocaleService.codeEn:
        return l10n.languageEnglish;
      default:
        return l10n.languageSystem;
    }
  }

  Future<void> _toggleBiometric(bool value) async {
    if (!value) {
      await BiometricAuthService.setEnabled(false);
      if (mounted) setState(() {});
      return;
    }
    final l10n = context.l10n;
    final status = await BiometricAuthService.authenticate(
      localizedReason: l10n.biometricEnableReason,
    );
    if (status == BiometricAuthStatus.success) {
      await BiometricAuthService.setEnabled(true);
      if (!mounted) return;
      setState(() {});
      _showMessage(l10n.biometricEnabledMessage);
    } else {
      if (!mounted) return;
      final msg = BiometricAuthService.messageFor(status);
      if (msg != null) _showMessage(msg);
    }
  }

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _exportBackup() async {
    if (_busy) return;
    final l10n = context.l10n;
    setState(() => _busy = true);
    try {
      await BackupService.exportAndShare();
      _showMessage(l10n.backupCreated);
    } catch (error, stackTrace) {
      ErrorLogger.log('ProfileScreen.exportBackup', error, stackTrace);
      _showMessage(l10n.backupExportFailed);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _importBackup() async {
    if (_busy) return;
    final l10n = context.l10n;
    setState(() => _busy = true);
    try {
      final payload = await BackupService.pickAndParseBackupFile();
      if (payload == null || !mounted) return;

      final mode = await showDialog<RestoreMode>(
        context: context,
        builder: (ctx) {
          final dl10n = ctx.l10n;
          return AlertDialog(
            title: Text(dl10n.restoreModeTitle),
            content: Text(
              dl10n.restoreModeContent(
                payload.schemaVersion,
                payload.expenses.length,
                payload.accounts.length,
                payload.categories.length,
                payload.budgets.length,
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: Text(dl10n.cancel),
              ),
              TextButton(
                onPressed: () => Navigator.pop(ctx, RestoreMode.merge),
                child: Text(dl10n.restoreMerge),
              ),
              TextButton(
                onPressed: () => Navigator.pop(ctx, RestoreMode.replace),
                child: Text(
                  dl10n.restoreReplaceAll,
                  style: TextStyle(color: Theme.of(ctx).colorScheme.error),
                ),
              ),
            ],
          );
        },
      );
      if (mode == null || !mounted) return;

      if (mode == RestoreMode.replace) {
        final confirmed = await showConfirmDialog(
          context,
          title: l10n.restoreReplaceConfirmTitle,
          content: l10n.restoreReplaceConfirmContent,
          confirmLabel: l10n.restoreReplaceAction,
        );
        if (!confirmed || !mounted) return;
      }

      final result = await BackupService.restore(payload, mode: mode);
      if (mode == RestoreMode.replace) {
        _showMessage(
          l10n.restoreReplaceSuccess(result.expensesAdded, result.accountsAdded),
        );
      } else {
        _showMessage(
          l10n.restoreMergeSuccess(
            result.expensesAdded,
            result.accountsAdded,
            result.skippedDuplicates,
          ),
        );
      }
    } on BackupValidationException catch (error) {
      _showMessage(error.message);
    } catch (error, stackTrace) {
      ErrorLogger.log('ProfileScreen.importBackup', error, stackTrace);
      _showMessage(l10n.restoreFailed);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  String _lastBackupLabel(BuildContext context) {
    final l10n = context.l10n;
    final raw = HiveService.settings.get(BackupService.lastBackupAtKey);
    if (raw is! String) return l10n.backupNever;
    final parsed = DateTime.tryParse(raw);
    if (parsed == null) return l10n.backupNever;
    return l10n.backupLastAt(
      DateFormat('dd/MM/yyyy HH:mm').format(parsed.toLocal()),
    );
  }

  Future<void> _pickPrimaryCurrency() async {
    final l10n = context.l10n;
    final current = CurrencyService.primaryCurrency;
    final picked = await Navigator.pushNamed(
      context,
      AppRoutes.currencyPicker,
      arguments: CurrencyPickerArgs(selected: current),
    );
    if (picked is! CurrencyInfo || picked.code == current || !mounted) return;
    await CurrencyService.setPrimaryCurrency(picked.code);
    if (mounted) {
      setState(() {});
      _showMessage(l10n.primaryCurrencyChanged(picked.code, picked.symbol));
    }
  }

  Future<void> _manageExchangeRates() async {
    await showExchangeRatesSheet(context, onMessage: _showMessage);
    if (mounted) setState(() {});
  }

  Future<void> _pickThemeMode() async {
    final current = ThemeService.themeMode;
    final picked = await showDialog<ThemeMode>(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: Text(ctx.l10n.settingsAppearance),
        children: [
          for (final mode in [
            ThemeMode.system,
            ThemeMode.light,
            ThemeMode.dark,
          ])
            SimpleDialogOption(
              onPressed: () => Navigator.pop(ctx, mode),
              child: Row(
                children: [
                  Expanded(child: Text(_themeLabel(ctx, mode))),
                  if (mode == current)
                    Icon(Icons.check, color: ctx.appColors.income),
                ],
              ),
            ),
        ],
      ),
    );
    if (picked != null && picked != current) {
      await ThemeService.setThemeMode(picked);
      if (mounted) setState(() {});
    }
  }

  Future<void> _changePin(bool enabled) async {
    final l10n = context.l10n;
    if (enabled) {
      final verified = await Navigator.pushNamed(
        context,
        AppRoutes.pinEntry,
        arguments: PinEntryArgs(title: l10n.pinEnterCurrent),
      );
      if (verified != true || !mounted) return;
    }
    await Navigator.pushNamed(
      context,
      AppRoutes.pinManagement,
      arguments: PinManagementArgs(enabled: enabled),
    );
    await PrivacyService.syncPlatformFlag();
    if (mounted) setState(() {});
  }

  Future<void> _pickLanguage() async {
    final l10n = context.l10n;
    final current = LocaleService.languageCode;
    final options = <(String, String)>[
      (LocaleService.codeVi, l10n.languageVietnamese),
      (LocaleService.codeEn, l10n.languageEnglish),
      (LocaleService.codeSystem, l10n.languageSystem),
    ];
    final chosen = await showModalBottomSheet<String>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Text(
                ctx.l10n.settingsLanguage,
                style: Theme.of(ctx).textTheme.titleMedium,
              ),
            ),
            const Divider(height: 1),
            for (final (code, label) in options)
              ListTile(
                title: Text(label),
                trailing: current == code ? const Icon(Icons.check) : null,
                onTap: () => Navigator.pop(ctx, code),
              ),
          ],
        ),
      ),
    );
    if (chosen != null) {
      await LocaleService.setLanguageCode(chosen);
      if (mounted) setState(() {});
    }
  }

  Future<void> _disablePin() async {
    final l10n = context.l10n;
    final verified = await Navigator.pushNamed(
      context,
      AppRoutes.pinEntry,
      arguments: PinEntryArgs(title: l10n.pinConfirm),
    );
    if (verified != true) return;
    await PinSecurityService.clearPin();
    await PrivacyService.syncPlatformFlag();
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final hasPin = PinSecurityService.hasPin;
    final privacyEnabled = PrivacyService.enabled;
    final currentThemeMode = ThemeService.themeMode;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.profileTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 36),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: scheme.primaryContainer,
                    child: Icon(
                      Icons.person,
                      size: 30,
                      color: scheme.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Money Checker',
                          style: theme.textTheme.titleMedium,
                        ),
                        Text(
                          l10n.profileSubtitle,
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.search),
                  title: Text(l10n.searchTransactions),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.pushNamed(context, AppRoutes.search),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.category_outlined),
                  title: Text(l10n.manageCategories),
                  subtitle: Text(l10n.categoryCount(CategoryService.all.length)),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () =>
                      Navigator.pushNamed(context, AppRoutes.categorySettings),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.brightness_6_outlined),
                  title: Text(l10n.settingsAppearance),
                  subtitle: Text(_themeLabel(context, currentThemeMode)),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: _pickThemeMode,
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.text_fields),
                  title: Text(l10n.settingsDisplay),
                  subtitle: Text(
                    '${l10n.settingsTextSize}: '
                    '${textScaleLabel(context, DisplaySettingsService.textScaleLevel)} • '
                    '${l10n.settingsIconSize}: '
                    '${iconSizeLabel(context, DisplaySettingsService.iconSizeLevel)}',
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () async {
                    await showDisplaySettingsSheet(context);
                    if (mounted) setState(() {});
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.language),
                  title: Text(l10n.settingsLanguage),
                  subtitle: Text(
                    _localeLabel(context, LocaleService.languageCode),
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: _pickLanguage,
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.currency_exchange),
                  title: Text(l10n.primaryCurrency),
                  subtitle: Text(
                    '${CurrencyService.primaryCurrency} (${currencyInfo(CurrencyService.primaryCurrency).symbol})',
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: _pickPrimaryCurrency,
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.tune),
                  title: Text(l10n.exchangeRates),
                  subtitle: Text(l10n.exchangeRatesSubtitle),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: _manageExchangeRates,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.backup_outlined),
                  title: Text(l10n.backupJson),
                  subtitle: Text(_lastBackupLabel(context)),
                  trailing: _busy
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.chevron_right),
                  onTap: _busy ? null : _exportBackup,
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.restore_outlined),
                  title: Text(l10n.restoreJson),
                  subtitle: Text(l10n.restoreSubtitle),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: _busy ? null : _importBackup,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.lock_outline),
                  title: Text(hasPin ? l10n.pinChange : l10n.pinEnable),
                  subtitle: Text(
                    hasPin ? l10n.pinEnabledSubtitle : l10n.pinDisabledSubtitle,
                  ),
                  trailing: Switch(
                    value: hasPin,
                    onChanged: (_) => _changePin(hasPin),
                  ),
                ),
                if (hasPin && _biometricSupported) ...[
                  const Divider(height: 1),
                  SwitchListTile(
                    secondary: const Icon(Icons.fingerprint),
                    title: Text(l10n.biometricTitle),
                    subtitle: Text(l10n.biometricSubtitle),
                    value: BiometricAuthService.enabled,
                    onChanged: _toggleBiometric,
                  ),
                ],
                if (hasPin)
                  ListTile(
                    leading: const Icon(Icons.lock_open),
                    title: Text(l10n.pinDisable),
                    onTap: _disablePin,
                  ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: const Icon(Icons.privacy_tip_outlined),
                  title: Text(l10n.privacyModeTitle),
                  subtitle: Text(l10n.privacyModeSubtitle),
                  value: privacyEnabled,
                  onChanged: (value) async {
                    await PrivacyService.setEnabled(value);
                    if (mounted) setState(() {});
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: const Icon(Icons.info_outline),
              title: Text(l10n.aboutPrivacyTitle),
              subtitle: Text(l10n.aboutPrivacySubtitle),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.pushNamed(context, AppRoutes.aboutPrivacy),
            ),
          ),
        ],
      ),
    );
  }
}
