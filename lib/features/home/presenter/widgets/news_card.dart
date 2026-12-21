import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:news_app/core/gen/assets.gen.dart';
import 'package:news_app/core/provider/settings_provider.dart';
import 'package:news_app/core/theme/app_colors.dart';
import 'package:provider/provider.dart';

class NewsCard extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final textTheme = Theme.of(context).textTheme;
    final settingsProvider = Provider.of<SettingsProvider>(context);
    
    return Bounceable(
      onTap: () {
        showModalBottomSheet(
          isDismissible: true,
          enableDrag: true,
          constraints: BoxConstraints(maxHeight: height * 0.56),
          context: context,
          backgroundColor: Colors.transparent,
          shape: RoundedRectangleBorder(),
          builder: (context) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: settingsProvider.isDark()
                          ? AppColors.lightBackground
                          : AppColors.darkBackground,
                    ),
                    width: .infinity,
                    height: height * 0.515,
                    child: Column(
                      spacing: 10,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Assets.images.rectangle2.image(),
                        ),
                        Text(
                          maxLines: 5,
                          overflow: .ellipsis,
                          "A 40-year-old man has fallen approximately 200 feet to his death while canyoneering with three others at Zion National Park in Utah, authorities confirmed.The incident occurred on Saturday when the… [+1529 chars] ",
                          style: textTheme.bodyMedium?.copyWith(
                            letterSpacing: 0,
                            fontWeight: .w500,
                            color: settingsProvider.isDark()
                                ? AppColors.lightPrimaryText
                                : AppColors.darkPrimaryText,
                          ),
                        ),
                        Bounceable(
                          onTap: () {},
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            decoration: BoxDecoration(
                              color: AppColors.background(context),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              'View Full Article',
                              style: textTheme.bodyLarge?.copyWith(
                                color: AppColors.getText(context),
                                fontWeight: .bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
      child: Container(
        height: height * 0.42,
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.getText(context)),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          spacing: 10,
          children: [
            SizedBox(
              width: .infinity,
              height: height * 0.27,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Assets.images.rectangle2.image(),
              ),
            ),
            Text(
              maxLines: 2,
              overflow: .ellipsis,
              "40-year-old man falls 200 feet to his death while canyoneering at national park",
              style: textTheme.bodyLarge?.copyWith(fontWeight: .w700),
            ),
            Row(
              spacing: 16,
              mainAxisAlignment: .spaceBetween,
              children: [
                Expanded(
                  flex: 3,
                  child: Text(
                    maxLines: 2,
                    overflow: .ellipsis,
                    "By : DANIEL NIEMANN Associated Press, MIKE CORDER Associated Press",
                    style: textTheme.bodySmall?.copyWith(
                      letterSpacing: 0,
                      fontWeight: .w500,
                    ),
                  ),
                ),
                Text(
                  maxLines: 2,
                  overflow: .ellipsis,
                  "15 minutes ago",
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
  }
}
