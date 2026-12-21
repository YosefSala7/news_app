import 'package:flutter/material.dart';
import 'package:news_app/core/gen/assets.gen.dart';
import 'package:news_app/core/provider/settings_provider.dart';
import 'package:news_app/core/routes/app_routes.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatelessWidget {
  const new({super.key});
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.heightOf(context);
    final settingsProvider = Provider.of<SettingsProvider>(context);
    _navigate(context);
    return Scaffold(
      body: Center(
        child: settingsProvider.isDark()
            ? Assets.images.newsLogoDark.image(height: height * 0.4)
            : Assets.images.newsLogoLight.image(height: height * 0.4),
      ),
    );
  }

  void _navigate(BuildContext context) async {
    await Future.delayed(Duration(seconds: 3), () {
      Navigator.pushNamedAndRemoveUntil(
        context,
        AppRoutes.homeScreen,
        (route) => false,
      );
    });
  }
}