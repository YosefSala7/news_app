import 'package:flutter/material.dart';
import 'package:news_app/core/provider/settings_provider.dart';
import 'package:news_app/core/theme/app_colors.dart';
import 'package:provider/provider.dart';
import 'package:skeletonizer/skeletonizer.dart';

class LoadingArticles extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final textTheme = Theme.of(context).textTheme;
    final settingsProvider = Provider.of<SettingsProvider>(context);

    return Expanded(
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        separatorBuilder: (context, index) {
          return SizedBox(height: 16);
        },
        itemCount: 4,
        itemBuilder: (context, index) {
          return Container(
            height: height * 0.42,
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.getText(context)),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Skeletonizer.zone(
              effect: settingsProvider.isDark()
                  ? ShimmerEffect.dark()
                  : ShimmerEffect(),
              enableSwitchAnimation: true,
              enabled: true,
              child: Column(
                spacing: 10,
                children: [
                  Bone(
                    width: .infinity,
                    height: height * 0.27,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  Bone.multiText(
                    style: textTheme.bodyLarge?.copyWith(fontWeight: .w700),
                    lines: 2,
                  ),
                  Spacer(),
                  Row(
                    spacing: 16,
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Bone.text(
                        words: 2,
                        style: textTheme.bodySmall?.copyWith(
                          letterSpacing: 0,
                          fontWeight: .w500,
                        ),
                      ),
                      Bone.text(
                        words: 1,
                        style: textTheme.bodySmall?.copyWith(
                          letterSpacing: 0,
                          fontWeight: .w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
