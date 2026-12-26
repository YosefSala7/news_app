import 'package:flutter/material.dart';
import 'package:news_app/core/l10n/app_localizations.dart';
import 'package:news_app/core/provider/articles_provider.dart';
import 'package:news_app/core/provider/settings_provider.dart';
import 'package:news_app/core/provider/sources_provider.dart';
import 'package:news_app/core/routes/app_routes.dart';
import 'package:news_app/core/routes/gen_routes.dart';
import 'package:news_app/core/services/loading_services.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:news_app/core/theme/app_theme.dart';
import 'package:provider/provider.dart';

void main() {
  configLoading();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => SourcesProvider()),
        ChangeNotifierProvider(create: (context) => ArticlesProvider()),
        ChangeNotifierProvider(
          create: (context) => SettingsProvider()
            ..getLanguage()
            ..getTheme(),
        ),
      ],

      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final settingsProvider = Provider.of<SettingsProvider>(context);
    return MaterialApp(
      builder: EasyLoading.init(builder: BotToastInit()),
      navigatorObservers: [BotToastNavigatorObserver()],
      initialRoute: AppRoutes.splashScreen,
      onGenerateRoute: onGenerateRoute,
      debugShowCheckedModeBanner: false,
      locale: Locale(settingsProvider.language),
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: settingsProvider.themeMode,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
    );
  }
}
