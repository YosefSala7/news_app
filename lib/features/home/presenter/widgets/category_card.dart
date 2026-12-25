import 'package:action_slider/action_slider.dart';
import 'package:flutter/material.dart';
import 'package:news_app/core/gen/assets.gen.dart';
import 'package:news_app/core/l10n/app_localizations.dart';
import 'package:news_app/core/provider/settings_provider.dart';
import 'package:news_app/core/theme/app_colors.dart';
import 'package:news_app/features/home/data/models/category_model.dart';
import 'package:provider/provider.dart';

class CategoryCard extends StatelessWidget {
  new({
    super.key,
    required this.category,
    required this.index,
    required this.onSlide,
  });
  CategoryModel category;
  int index;
  void Function() onSlide;
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final textTheme = Theme.of(context).textTheme;
    final settingsProvider = Provider.of<SettingsProvider>(context);
    return Directionality(
      textDirection: index % 2 == 0 ? .rtl : .ltr,
      child: Stack(
        alignment: .centerStart,
        children: [
          settingsProvider.isDark()
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Image.asset(
                    category.darkImg,
                    cacheWidth: width.round(),
                  ),
                )
              : ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Image.asset(
                    category.lightImg,
                    cacheWidth: width.round(),
                  ),
                ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              spacing: 44,
              children: [
                Text(
                  category.getLocalizedName(context),
                  style: textTheme.headlineMedium?.copyWith(
                    color: settingsProvider.isDark()
                        ? AppColors.lightPrimaryText
                        : AppColors.darkPrimaryText,
                    fontWeight: .w500,
                  ),
                ),
                ActionSlider.standard(
                  rolling: true,
                  toggleColor: AppColors.getBackground(context),
                  icon: index % 2 == 0
                      ? Assets.icons.arrowLeftIcn.image(
                          width: 24,
                          color: AppColors.primaryText(context),
                        )
                      : Assets.icons.arrowRightIcn.image(
                          width: 24,
                          color: AppColors.primaryText(context),
                        ),
                  loadingAnimationCurve: Curves.bounceIn,
                  borderWidth: 0,
                  height: 60,
                  backgroundColor: AppColors.getBackground(context)
                      .withValues(alpha: 0.5),
                  width: width * 0.48,
                  direction: index % 2 == 0 ? .rtl : .ltr,
                  child: Padding(
                    padding: EdgeInsetsDirectional.only(start: 30),
                    child: Align(
                      alignment: AlignmentGeometry.centerEnd,
                      child: Text(
                        AppLocalizations.of(context)!.viewAll,
                        style: textTheme.titleLarge?.copyWith(
                          color: AppColors.primaryText(context),
                          fontWeight: .w500,
                        ),
                      ),
                    ),
                  ),
                  action: (controller) async {
                    onSlide();
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
