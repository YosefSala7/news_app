import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:news_app/core/gen/assets.gen.dart';
import 'package:news_app/core/l10n/app_localizations.dart';
import 'package:news_app/core/provider/articles_provider.dart';
import 'package:news_app/core/provider/settings_provider.dart';
import 'package:news_app/core/provider/sources_provider.dart';
import 'package:news_app/core/routes/app_routes.dart';
import 'package:news_app/core/theme/app_colors.dart';
import 'package:news_app/features/home/data/models/category_model.dart';
import 'package:news_app/features/home/presenter/widgets/category_card.dart';
import 'package:news_app/features/home/presenter/widgets/category_page.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  CategoryModel? category;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final textTheme = Theme.of(context).textTheme;
    final settingsProvider = Provider.of<SettingsProvider>(context);
    return Builder(
      builder: (innerContext) {
        final sourcesProvider = Provider.of<SourcesProvider>(innerContext);
        final articleProvider = Provider.of<ArticlesProvider>(innerContext);
        return Scaffold(
          drawer: Drawer(
            width: width * 0.7,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
            backgroundColor: AppColors.darkBackground,
            child: Column(
              children: [
                Container(
                  height: height * 0.23,
                  width: .infinity,
                  decoration: BoxDecoration(color: AppColors.lightBackground),
                  child: Center(
                    child: Text(
                      AppLocalizations.of(context)!.appBarTitle,
                      style: textTheme.headlineSmall?.copyWith(
                        fontWeight: .bold,
                        color: AppColors.lightPrimaryText,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    spacing: 24,
                    children: [
                      Bounceable(
                        onTap: () {
                          setState(() {
                            category = null;
                          });
                          sourcesProvider.reset();
                          articleProvider.reset();
                          Navigator.pop(context);
                        },
                        child: Row(
                          spacing: 8,
                          children: [
                            Assets.icons.homeIcn.image(width: 24),
                            Text(
                              AppLocalizations.of(context)!.goToHome,
                              style: textTheme.titleMedium?.copyWith(
                                color: AppColors.darkPrimaryText,
                                fontWeight: .bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Divider(thickness: 1, height: 1, color: AppColors.white),
                      Column(
                        spacing: 8,
                        children: [
                          Row(
                            spacing: 8,
                            children: [
                              Assets.icons.rollerPaintBrushIcon.image(
                                width: 24,
                              ),
                              Text(
                                AppLocalizations.of(context)!.theme,
                                style: textTheme.titleMedium?.copyWith(
                                  color: AppColors.darkPrimaryText,
                                  fontWeight: .bold,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            width: .infinity,
                            height: height * 0.075,
                            decoration: BoxDecoration(
                              border: Border.all(color: AppColors.white),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton(
                                value: settingsProvider.themeMode,
                                isExpanded: true,
                                dropdownColor: AppColors.darkBackground,
                                menuWidth: width * 0.4,

                                padding: EdgeInsets.all(16),
                                borderRadius: BorderRadius.circular(20),
                                icon: Assets.icons.downArrow.image(width: 10),
                                style: textTheme.titleMedium?.copyWith(
                                  color: AppColors.darkPrimaryText,
                                ),
                                items: [
                                  DropdownMenuItem(
                                    value: ThemeMode.dark,
                                    child: Text(AppLocalizations.of(context)!.dark),
                                  ),
                                  DropdownMenuItem(
                                    value: ThemeMode.light,
                                    child: Text(AppLocalizations.of(context)!.light),
                                  ),
                                ],
                                onChanged: (value) {
                                  settingsProvider.setTheme(value!);
                                  Navigator.pop(context);
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                      Divider(thickness: 1, height: 1, color: AppColors.white),
                      Column(
                        spacing: 8,
                        children: [
                          Row(
                            spacing: 8,
                            children: [
                              Assets.icons.globealIcn.image(width: 24),
                              Text(
                                AppLocalizations.of(context)!.language,
                                style: textTheme.titleMedium?.copyWith(
                                  color: AppColors.darkPrimaryText,
                                  fontWeight: .bold,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            width: .infinity,
                            height: height * 0.075,
                            decoration: BoxDecoration(
                              border: Border.all(color: AppColors.white),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton(
                                value: settingsProvider.language,
                                isExpanded: true,
                                dropdownColor: AppColors.darkBackground,
                                menuWidth: width * 0.4,

                                padding: EdgeInsets.all(16),
                                borderRadius: BorderRadius.circular(20),
                                icon: Assets.icons.downArrow.image(width: 10),
                                style: textTheme.titleMedium?.copyWith(
                                  color: AppColors.darkPrimaryText,
                                ),
                                items: [
                                  DropdownMenuItem(
                                    value: "en",
                                    child: Text(AppLocalizations.of(context)!.english),
                                  ),
                                  DropdownMenuItem(
                                    value: "ar",
                                    child: Text(AppLocalizations.of(context)!.arabic),
                                  ),
                                ],
                                onChanged: (value) {
                                  settingsProvider.setLanguage(
                                    value.toString(),
                                  );
                                  if (category != null) {
                                    sourcesProvider.getSources(category!.name.toLowerCase());
                                  }
                                  Navigator.pop(context);
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          appBar: AppBar(
            title: Text(
              category == null
                  ? AppLocalizations.of(context)!.appBarTitle
                  : category!.getLocalizedName(context),
              style: Theme.of(context).textTheme.titleMedium,
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Bounceable(
                  onTap: () {
                    Navigator.pushNamed(context, AppRoutes.searchScreen);
                    articleProvider.searchReset();
                  },
                  child: Assets.icons.searchIcn.svg(
                    width: 24,
                    color: AppColors.icon(context),
                  ),
                ),
              ),
            ],
            centerTitle: true,
          ),
          body: SafeArea(
            child: category == null
                ? SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: .start,
                        spacing: 16,
                        children: [
                          Text(
                            AppLocalizations.of(context)!.goodMorning,
                            style: textTheme.headlineSmall,
                          ),
                          ...categories.map((element) {
                            return CategoryCard(
                              category: element,
                              index: categories.indexOf(element),
                              onSlide: () {
                                setState(() {
                                  category = element;
                                });
                                sourcesProvider.getSources(category!.name.toLowerCase()).then((
                                  value,
                                ) {
                                  articleProvider.getArticles(
                                    sourcesProvider.sources![0].id,
                                  );
                                });
                              },
                            );
                          }),
                        ],
                      ),
                    ),
                  )
                : Column(
                    spacing: 16,
                    children: [
                      Expanded(child: CategoryPage(categoryName: category!.name)),
                    ],
                  ),
          ),
        );
      },
    );
  }
}
