import 'package:flutter/material.dart';
import 'package:news_app/core/theme/app_colors.dart';
import 'package:skeletonizer/skeletonizer.dart';

class LoadingTabBar extends StatelessWidget {
  final int itemCount;

  const LoadingTabBar({super.key, this.itemCount = 5});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer.zone(
      containersColor: AppColors.disabled(context),
      enabled: true,
      enableSwitchAnimation: true,
      effect: ShimmerEffect.dark(),
      child: DefaultTabController(
        length: 4,
        child: TabBar(
          tabAlignment: .start,
          isScrollable: true,
          dividerHeight: 0,
          tabs: [
            Padding(
              padding: const EdgeInsets.only(bottom:  8),
              child: Bone.text(words: 2),
            ),
            Bone.text(words: 1),
            Bone.text(words: 3),
            Bone.text(words: 1),
          ],
        ),
      ),
    );
  }
}
