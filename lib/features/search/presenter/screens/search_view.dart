import 'package:flutter/material.dart';
import 'package:news_app/core/l10n/app_localizations.dart';
import 'package:news_app/core/provider/articles_provider.dart';
import 'package:news_app/features/home/presenter/widgets/error_widget.dart';
import 'package:news_app/features/home/presenter/widgets/loading_articles.dart';
import 'package:news_app/features/home/presenter/widgets/news_card.dart';
import 'package:news_app/features/search/presenter/widgets/search_text_field.dart';
import 'package:provider/provider.dart';

class SearchView extends StatelessWidget {
  new({super.key});

  final TextEditingController searchController = TextEditingController();

  final articlesScrollController = ScrollController();

  @override
  @override
  Widget build(BuildContext context) {
    final articlesProvider = Provider.of<ArticlesProvider>(context);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: SearchTextField(
                hintText: AppLocalizations.of(context)!.searchHint,
                controller: searchController,
                onChanged: (value) async {
                  await Future.delayed(Duration(seconds: 2), () {
                    if (searchController.text.trim() != "") {
                      articlesProvider.searchArticles(searchController.text);
                    } else {
                      articlesProvider.searchReset();
                    }
                  });
                },
              ),
            ),
            Expanded(
              child: Column(
                children: [
                  if (articlesProvider.isLoading) LoadingArticles(),

                  if (articlesProvider.errorMsg != null)
                    ErrorAnimationWidget(title: articlesProvider.errorMsg!),

                  if (articlesProvider.searchedArticles != null &&
                      articlesProvider.searchedArticles!.isNotEmpty)
                    Expanded(
                      child: Scrollbar(
                        interactive: true,
                        thickness: 4,
                        radius: Radius.circular(50),
                        thumbVisibility: true,
                        trackVisibility: true,
                        controller: articlesScrollController,
                        child: ListView.separated(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          controller: articlesScrollController,
                          separatorBuilder: (context, index) {
                            return SizedBox(height: 16);
                          },
                          itemCount: articlesProvider.searchedArticles!.length,
                          itemBuilder: (context, index) {
                            final articles = articlesProvider.searchedArticles ?? [];
                            return NewsCard(article: articles[index]);
                          },
                        ),
                      ),
                    ),

                  if (articlesProvider.searchedArticles != null &&
                      articlesProvider.searchedArticles!.isEmpty)
                    ErrorAnimationWidget(
                      title: AppLocalizations.of(context)!.noArticlesFoundForSearch,
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}