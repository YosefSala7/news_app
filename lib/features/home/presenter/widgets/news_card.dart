import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:news_app/core/l10n/app_localizations.dart';
import 'package:news_app/core/models/articles_model.dart';
import 'package:news_app/core/provider/settings_provider.dart';
import 'package:news_app/core/theme/app_colors.dart';
import 'package:news_app/features/home/presenter/widgets/web_view_page.dart';
import 'package:provider/provider.dart';
import 'package:skeletonizer/skeletonizer.dart';

class NewsCard extends StatelessWidget {
  new({super.key, required this.article});
  ArticlesModel article;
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
                          child:
                              (article.urlToImage == null ||
                                  article.urlToImage!.trim().isEmpty)
                              ? Container(
                                  width: double.infinity,
                                  height: 200,
                                  color: Theme.of(context)
                                      .colorScheme
                                      .surfaceContainerHighest,
                                  child: Icon(
                                    Icons.image_not_supported_outlined,
                                    size: 40,
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurfaceVariant,
                                  ),
                                )
                              : CachedNetworkImage(
                                  imageUrl: article.urlToImage!,
                                  width: double.infinity,
                                  height: 200,
                                  fit: BoxFit.cover,
                                  placeholder: (context, url) =>
                                      Skeletonizer.zone(
                                        effect: settingsProvider.isDark()
                                            ? ShimmerEffect.dark()
                                            : ShimmerEffect(),
                                        child: Bone(
                                          width: double.infinity,
                                          height: 200,
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                      ),
                                  errorWidget: (context, url, error) =>
                                      Container(
                                        width: double.infinity,
                                        height: 200,
                                        color: Theme.of(context)
                                            .colorScheme
                                            .surfaceContainerHighest,
                                        child: Icon(
                                          Icons.broken_image_outlined,
                                          size: 40,
                                          color: Theme.of(context)
                                              .colorScheme
                                              .onSurfaceVariant,
                                        ),
                                      ),
                                ),
                        ),
                        Text(
                          maxLines: 5,
                          overflow: .ellipsis,
                          article.content ?? "",
                          style: textTheme.bodyMedium?.copyWith(
                            letterSpacing: 0,
                            fontWeight: .w500,
                            color: settingsProvider.isDark()
                                ? AppColors.lightPrimaryText
                                : AppColors.darkPrimaryText,
                          ),
                        ),
                        Spacer(),
                        Bounceable(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    WebviewPage(url: article.url ?? ""),
                              ),
                            );
                          },
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            decoration: BoxDecoration(
                              color: AppColors.background(context),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              AppLocalizations.of(context)!.viewFullArticle,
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
          crossAxisAlignment: .start,
          children: [
            SizedBox(
              width: .infinity,
              height: height * 0.27,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child:
                    (article.urlToImage == null ||
                        article.urlToImage!.trim().isEmpty)
                    ? Container(
                        width: double.infinity,
                        height: 200,
                        color: Theme.of(context)
                            .colorScheme
                            .surfaceContainerHighest,
                        child: Icon(
                          Icons.image_not_supported_outlined,
                          size: 40,
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      )
                    : CachedNetworkImage(
                        imageUrl: article.urlToImage!,
                        width: double.infinity,
                        height: 200,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Skeletonizer.zone(
                          child: Bone(
                            width: double.infinity,
                            height: 200,
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        errorWidget: (context, url, error) => Container(
                          width: double.infinity,
                          height: 200,
                          color: Theme.of(context)
                              .colorScheme
                              .surfaceContainerHighest,
                          child: Icon(
                            Icons.broken_image_outlined,
                            size: 40,
                            color: Theme.of(context)
                                .colorScheme
                                .onSurfaceVariant,
                          ),
                        ),
                      ),
              ),
            ),
            SizedBox(height: 10),
            Text(
              maxLines: 2,
              overflow: .ellipsis,
              article.title ?? "",
              style: textTheme.bodyLarge?.copyWith(fontWeight: .w700),
            ),
            Spacer(),
            Row(
              spacing: 16,
              mainAxisAlignment: .spaceBetween,
              children: [
                Expanded(
                  flex: 3,
                  child: Text(
                    maxLines: 2,
                    overflow: .ellipsis,
                    "${AppLocalizations.of(context)!.byLabel}${article.author ?? AppLocalizations.of(context)!.unknown}",
                    style: textTheme.bodySmall?.copyWith(
                      letterSpacing: 0,
                      fontWeight: .w500,
                    ),
                  ),
                ),
                Text(
                  maxLines: 2,
                  overflow: .ellipsis,
                  dateToString(article.publishedAt,context),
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

String dateToString(DateTime? date,BuildContext context) {
  if (date != null) {
    final diff = DateTime.now().difference(date);
    if (diff.inDays > 0) return AppLocalizations.of(context)!.daysAgo(diff.inDays);
    if (diff.inHours > 0) return AppLocalizations.of(context)!.hoursAgo(diff.inHours);
    if (diff.inMinutes > 0) return AppLocalizations.of(context)!.minutesAgo(diff.inMinutes);
    return 'now';
  }
  return "";
}
