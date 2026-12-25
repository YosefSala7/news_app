import 'package:flutter/material.dart';
import 'package:news_app/core/gen/assets.gen.dart';
import 'package:news_app/core/l10n/app_localizations.dart';

class CategoryModel {
  String name;
  String lightImg;
  String darkImg;
  final String categoryKey;

  CategoryModel({
    required this.darkImg,
    required this.lightImg,
    required this.name,
    required this.categoryKey,
  });

  String getLocalizedName(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    switch (categoryKey) {
      case 'categoryGeneral':
        return l10n!.categoryGeneral;
      case 'categoryBusiness':
        return l10n!.categoryBusiness;
      case 'categorySports':
        return l10n!.categorySports;
      case 'categoryTechnology':
        return l10n!.categoryTechnology;
      case 'categoryEntertainment':
        return l10n!.categoryEntertainment;
      case 'categoryHealth':
        return l10n!.categoryHealth;
      case 'categoryScience':
        return l10n!.categoryScience;
      default:
        return name;
    }
  }
}

List<CategoryModel> categories = [
  CategoryModel(
    darkImg: Assets.images.generalDark.path,
    lightImg: Assets.images.generalLight.path,
    name: "General",
    categoryKey: 'categoryGeneral',
  ),
  CategoryModel(
    darkImg: Assets.images.busniessDark.path,
    lightImg: Assets.images.busniessLight.path,
    name: "Business",
    categoryKey: 'categoryBusiness',
  ),
  CategoryModel(
    darkImg: Assets.images.sportDark.path,
    lightImg: Assets.images.sportLight.path,
    name: "Sports",
    categoryKey: 'categorySports',
  ),
  CategoryModel(
    darkImg: Assets.images.technologyDark.path,
    lightImg: Assets.images.technologyLight.path,
    name: "Technology",
    categoryKey: 'categoryTechnology',
  ),
  CategoryModel(
    darkImg: Assets.images.entertainmentDark.path,
    lightImg: Assets.images.entertainmentLight.path,
    name: "Entertainment",
    categoryKey: 'categoryEntertainment',
  ),
  CategoryModel(
    darkImg: Assets.images.helthDark.path,
    lightImg: Assets.images.helthLight.path,
    name: "Health",
    categoryKey: 'categoryHealth',
  ),
  CategoryModel(
    darkImg: Assets.images.scienceDark.path,
    lightImg: Assets.images.scienceLight.path,
    name: "Science",
    categoryKey: 'categoryScience',
  ),
];
