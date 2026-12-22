import 'package:flutter/widgets.dart';
import 'package:news_app/core/models/articles_model.dart';
import 'package:news_app/core/network/get_articles.dart';

class ArticlesProvider extends ChangeNotifier {
  List<ArticlesModel>? articles;
  String? errorMsg;
  bool isLoading = true;

  Future<void> getArticles(String sourceID) async {
    reset();
    final response = await getAllArtickes(sourceID);
    response.fold(
      (error) {
        errorMsg = error;
        isLoading = false;
      },
      (data) {
        articles = data;
        isLoading = false;
      },
    );
    notifyListeners();
  }

  void reset() {
    articles = null;
    errorMsg = null;
    isLoading = true;
  }
}
