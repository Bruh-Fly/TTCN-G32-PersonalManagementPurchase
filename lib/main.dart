import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:money_checker/app_routes.dart';
import 'package:money_checker/l10n/app_localizations.dart';
import 'package:money_checker/screens/main_shell.dart';
import 'package:money_checker/screens/onboarding_screen.dart';
import 'package:money_checker/screens/pin_lock_screen.dart';
import 'package:money_checker/services/category_service.dart';
import 'package:money_checker/services/display_settings_service.dart';
import 'package:money_checker/services/hive_service.dart';
import 'package:money_checker/services/locale_service.dart';
import 'package:money_checker/services/theme_service.dart';
import 'package:money_checker/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Colors.transparent,
    ),
  );

  await HiveService.init();
  await CategoryService.initialize();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([
        ThemeService.listenable,
        LocaleService.listenable,
        DisplaySettingsService.listenable,
      ]),
      builder: (context, _) {
        final iconSize = DisplaySettingsService.iconSize;
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          onGenerateTitle: (ctx) =>
              AppLocalizations.of(ctx)?.appTitle ?? 'Sổ thu chi',
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: LocaleService.locale,
          theme: AppTheme.light(iconSize: iconSize),
          darkTheme: AppTheme.dark(iconSize: iconSize),
          themeMode: ThemeService.themeMode,
          builder: (ctx, child) {
            final mq = MediaQuery.of(ctx);
            final systemScale = mq.textScaler.scale(1.0);
            final effectiveScale = DisplaySettingsService.effectiveTextScale(
              systemScale,
            );
            return MediaQuery(
              data: mq.copyWith(textScaler: TextScaler.linear(effectiveScale)),
              child: child ?? const SizedBox.shrink(),
            );
          },
          onGenerateRoute: AppRoutes.onGenerateRoute,
          home: const PinLockGate(child: OnboardingGate(child: MainShell())),
        );
      },
    );
  }
}
