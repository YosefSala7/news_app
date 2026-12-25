import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import 'package:news_app/core/models/articles_model.dart';
import 'package:news_app/core/network/api_constants.dart';
import 'package:news_app/core/network/api_endpoints.dart';

Future<Either<String, List<ArticlesModel>>> getAllArticles(
  String sourceID,
) async {
  try {
    Map<String, dynamic> params = {
      "apiKey": ApiConstants.apiKEY,
      "sources": sourceID,
    };
    final response = await http.get(
      Uri.https(ApiConstants.domain, ApiEndpoints.article, params),
    );
    final data = jsonDecode(response.body);
    List<ArticlesModel> articles = [];
    for (var article in data["articles"]) {
      articles.add(ArticlesModel.fromJson(article));
    }
    return right(articles);
  } catch (e) {
    return left(e.toString());
  }
}

Future<Either<String, List<ArticlesModel>>> getSearchArticles(
  String query,
) async {
  try {
    Map<String, dynamic> params = {"apiKey": ApiConstants.apiKEY, "q": query};
    final response = await http.get(
      Uri.https(ApiConstants.domain, ApiEndpoints.article, params),
    );
    final data = jsonDecode(response.body);
    List<ArticlesModel> articles = [];
    for (var article in data["articles"]) {
      articles.add(ArticlesModel.fromJson(article));
    }
    return right(articles);
  } catch (e) {
    return left(e.toString());
  }
}
