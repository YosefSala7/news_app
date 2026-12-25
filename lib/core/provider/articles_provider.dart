import 'package:flutter/widgets.dart';
import 'package:news_app/core/models/articles_model.dart';
import 'package:news_app/core/network/get_articles.dart';

class ArticlesProvider extends ChangeNotifier {
  List<ArticlesModel>? articles;
  List<ArticlesModel>? searchedArticles;
  String? errorMsg;
  bool isLoading = false;

  Future<void> getArticles(String sourceID) async {
    reset();
    isLoading = true;
    final response = await getAllArticles(sourceID);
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

  Future<void> searchArticles(String q) async {
    reset();
    isLoading = true;
    final response = await getSearchArticles(q);
    response.fold(
      (error) {
        errorMsg = error;
        isLoading = false;
      },
      (data) {
        searchedArticles = data;
        isLoading = false;
      },
    );
    notifyListeners();
  }

  void reset() {
    articles = null;
    errorMsg = null;
    isLoading = false;
    notifyListeners();
  }
  void searchReset() {
    searchedArticles = null;
    errorMsg = null;
    isLoading = false;
    notifyListeners();
  }

}
