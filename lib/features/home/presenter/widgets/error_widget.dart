import 'package:flutter/material.dart';
import 'package:news_app/core/gen/assets.gen.dart';
import 'package:news_app/core/theme/app_colors.dart';

class ErrorAnimationWidget extends StatelessWidget {
  new({super.key, required this.title});
  String title;
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: .center,
        children: [
          Assets.lotties.emptyDataLottie.lottie(),
          Text(
            title,
            style: textTheme.titleSmall?.copyWith(
              color: AppColors.secondaryText(context),
            ),
          ),
        ],
      ),
    );
  }
}
