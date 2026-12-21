import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import 'package:news_app/core/models/source_model.dart';
import 'package:news_app/core/network/api_constants.dart';
import 'package:news_app/core/network/api_endpoints.dart';

Future<Either<String, List<SourceModel>>> getAllSources(
  String categoryID,
  String language,
) async {
  try {
    Map<String,dynamic> params   = {
      "apiKey": ApiConstants.apiKEY,
      "category": categoryID.toLowerCase(),
      "language": language,
    };
    final response = await http.get(
      Uri.https(ApiConstants.domain, ApiEndpoints.sources, params),
    );
    final data = jsonDecode(response.body);
    List<SourceModel> sources = [];
    for (var source in data["sources"]) {
      sources.add(SourceModel.fromJson(source));
    }
    return right(sources);
  } catch (e) {
    return left(e.toString());
  }
}
