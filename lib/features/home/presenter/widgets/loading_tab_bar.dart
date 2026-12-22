import 'package:flutter/material.dart';
import 'package:news_app/core/provider/settings_provider.dart';
import 'package:news_app/core/theme/app_colors.dart';
import 'package:provider/provider.dart';
import 'package:skeletonizer/skeletonizer.dart';

class LoadingTabBar extends StatelessWidget {
  final int itemCount;

  const LoadingTabBar({super.key, this.itemCount = 5});

  @override
  Widget build(BuildContext context) {
    final settingsProvider = Provider.of<SettingsProvider>(context);
    final textTheme = Theme.of(context).textTheme;

    return Skeletonizer.zone(
      containersColor: AppColors.disabled(context),
      enabled: true,
      enableSwitchAnimation: true,
      effect: settingsProvider.isDark()
          ? ShimmerEffect.dark()
          : ShimmerEffect(),
      child: DefaultTabController(
        length: 4,
        child: TabBar(
          tabAlignment: .start,
          isScrollable: true,
          dividerHeight: 0,
          tabs: [
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Bone.text(words: 2),
            ),
            Bone.text(words: 1, style: textTheme.titleSmall),
            Bone.text(words: 3, style: textTheme.titleSmall),
            Bone.text(words: 1, style: textTheme.titleSmall),
          ],
        ),
      ),
    );
  }
}