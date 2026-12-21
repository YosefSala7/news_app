import 'package:flutter/widgets.dart';
import 'package:news_app/core/models/source_model.dart';
import 'package:news_app/core/network/get_sources.dart';

class SourcesProvider extends ChangeNotifier {
  List<SourceModel> sources = [];
  String? errorMsg;
  bool isLoading = true;

  Future<void> getSources(String category, String language) async {
    isLoading = true;
    final response = await getAllSources(category, language);
    response.fold(
      (error) {
        errorMsg = error;
        isLoading = false;
      },
      (data) {
        sources = data;
        isLoading = false;
      },
    );
    notifyListeners();
  }
}
