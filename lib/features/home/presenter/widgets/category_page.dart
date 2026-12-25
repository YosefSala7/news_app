import 'package:flutter/material.dart';
import 'package:news_app/core/l10n/app_localizations.dart';
import 'package:news_app/core/provider/articles_provider.dart';
import 'package:news_app/core/provider/sources_provider.dart';
import 'package:news_app/features/home/presenter/widgets/error_widget.dart';
import 'package:news_app/features/home/presenter/widgets/loading_articles.dart';
import 'package:news_app/features/home/presenter/widgets/loading_tab_bar.dart';
import 'package:news_app/features/home/presenter/widgets/news_card.dart';
import 'package:news_app/features/home/presenter/widgets/tab_item.dart';
import 'package:provider/provider.dart';

class CategoryPage extends StatefulWidget {
  new({super.key, required this.categoryName});
  String categoryName;
  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    final sourcesProvider = context.watch<SourcesProvider>();
    final articlesProvider = context.watch<ArticlesProvider>();
    final articlesScrollContriller = ScrollController();

    return Column(
      spacing: 16,
      children: [
        if (sourcesProvider.isLoading) LoadingTabBar(),
        if (sourcesProvider.errorMsg != null) Text(sourcesProvider.errorMsg!),
        if (sourcesProvider.sources != null &&
            sourcesProvider.sources!.isNotEmpty)
          DefaultTabController(
            length: sourcesProvider.sources!.length,
            child: TabBar(
              padding: EdgeInsets.zero,
              tabAlignment: .start,
              isScrollable: true,
              dividerHeight: 0,
              onTap: (value) {
                setState(() {
                  selectedIndex = value;
                });
                articlesProvider.getArticles(
                  sourcesProvider.sources![selectedIndex].id,
                );
              },
              tabs: sourcesProvider.sources!.map((e) {
                return TabItem(
                  isSelected:
                      sourcesProvider.sources!.indexOf(e) == selectedIndex,
                  title: e.name,
                );
              }).toList(),
            ),
          ),
        sourcesProvider.sources != null && sourcesProvider.sources!.isEmpty
            ? ErrorAnimationWidget(
                title: AppLocalizations.of(context)!.noSourcesForLanguage,
              )
            : Expanded(
                child: Column(
                  children: [
                    if (articlesProvider.isLoading) LoadingArticles(),

                    if (articlesProvider.errorMsg != null)
                      ErrorAnimationWidget(title: articlesProvider.errorMsg!),
                    if (articlesProvider.articles != null &&
                        articlesProvider.articles!.isNotEmpty)
                      Expanded(
                        child: Scrollbar(
                          interactive: true,
                          thickness: 4,
                          radius: Radius.circular(50),
                          thumbVisibility: true,
                          trackVisibility: true,
                          controller: articlesScrollContriller,
                          child: ListView.separated(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16.0,
                            ),
                            controller: articlesScrollContriller,
                            separatorBuilder: (context, index) {
                              return SizedBox(height: 16);
                            },
                            itemCount: articlesProvider.articles!.length,
                            itemBuilder: (context, index) {
                              return NewsCard(
                                article: articlesProvider.articles![index],
                              );
                            },
                          ),
                        ),
                      ),
                    if (articlesProvider.articles != null &&
                        articlesProvider.articles!.isEmpty)
                      ErrorAnimationWidget(
                        title: AppLocalizations.of(context)!
                            .noArticlesFromSource,
                      ),
                  ],
                ),
              ),
      ],
    );
  }
}
