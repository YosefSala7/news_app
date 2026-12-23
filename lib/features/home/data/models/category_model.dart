import 'package:news_app/core/gen/assets.gen.dart';

class CategoryModel {
  String name;
  String lightImg;
  String darkImg;
  CategoryModel({
    required this.darkImg,
    required this.lightImg,
    required this.name,
  });
}

List<CategoryModel> categories = [
  CategoryModel(
    darkImg: Assets.images.generalDark.path,
    lightImg: Assets.images.generalLight.path,
    name: "General",
  ),
  CategoryModel(
    darkImg: Assets.images.busniessDark.path,
    lightImg: Assets.images.busniessLight.path,
    name: "Business", 
  ),
  CategoryModel(
    darkImg: Assets.images.sportDark.path,
    lightImg: Assets.images.sportLight.path,
    name: "Sports",
  ),
  CategoryModel(
    darkImg: Assets.images.technologyDark.path,
    lightImg: Assets.images.technologyLight.path,
    name: "Technology",
  ),
  CategoryModel(
    darkImg: Assets.images.entertainmentDark.path,
    lightImg: Assets.images.entertainmentLight.path,
    name: "Entertainment",
  ),
  CategoryModel(
    darkImg: Assets.images.helthDark.path,
    lightImg: Assets.images.helthLight.path,
    name: "Health",
  ),
  CategoryModel(
    darkImg: Assets.images.scienceDark.path,
    lightImg: Assets.images.scienceLight.path,
    name: "Science",
  ),
];
