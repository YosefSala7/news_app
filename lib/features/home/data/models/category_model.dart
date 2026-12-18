import 'package:flutter/material.dart';
import 'package:news_app/core/gen/assets.gen.dart';

class CategoryModel {
  String name;
  Image lightImg;
  Image darkImg;
  CategoryModel({
    required this.darkImg,
    required this.lightImg,
    required this.name,
  });
}

List<CategoryModel> categories = [
  CategoryModel(
    darkImg: Assets.images.generalDark.image(),
    lightImg: Assets.images.generalLight.image(),
    name: "General",
  ),
  CategoryModel(
    darkImg: Assets.images.busniessDark.image(),
    lightImg: Assets.images.busniessLight.image(),
    name: "Business",
  ),
  CategoryModel(
    darkImg: Assets.images.sportDark.image(),
    lightImg: Assets.images.sportLight.image(),
    name: "Sports",
  ),
  CategoryModel(
    darkImg: Assets.images.technologyDark.image(),
    lightImg: Assets.images.technologyLight.image(),
    name: "Technology",
  ),
  CategoryModel(
    darkImg: Assets.images.entertainmentDark.image(),
    lightImg: Assets.images.entertainmentLight.image(),
    name: "Entertainment",
  ),
  CategoryModel(
    darkImg: Assets.images.helthDark.image(),
    lightImg: Assets.images.helthLight.image(),
    name: "Health",
  ),
  CategoryModel(
    darkImg: Assets.images.scienceDark.image(),
    lightImg: Assets.images.scienceLight.image(),
    name: "Science",
  ),
];
