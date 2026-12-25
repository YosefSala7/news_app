// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get categoryGeneral => 'General';

  @override
  String get categoryBusiness => 'Business';

  @override
  String get categorySports => 'Sports';

  @override
  String get categoryTechnology => 'Technology';

  @override
  String get categoryEntertainment => 'Entertainment';

  @override
  String get categoryHealth => 'Health';

  @override
  String get categoryScience => 'Science';

  @override
  String get appBarTitle => 'Home';

  @override
  String get goToHome => 'Go To Home';

  @override
  String get theme => 'Theme';

  @override
  String get language => 'Language';

  @override
  String get english => 'English';

  @override
  String get arabic => 'Arabic';

  @override
  String get dark => 'Dark';

  @override
  String get light => 'Light';

  @override
  String get goodMorning => 'Good Morning\nHere is Some News For You';

  @override
  String get viewAll => 'View All';

  @override
  String get noSourcesForLanguage => 'There Is No Sources For This Language';

  @override
  String get noArticlesFromSource => 'There Is No Articles From This Source';

  @override
  String get noArticlesFoundForSearch => 'No articles found for your search';

  @override
  String get byLabel => 'By: ';

  @override
  String get unknown => 'Unknown';

  @override
  String get viewFullArticle => 'View Full Article';

  @override
  String get searchHint => 'Search';

  @override
  String daysAgo(int count) {
    return '$count days ago';
  }

  @override
  String hoursAgo(int count) {
    return '$count hours ago';
  }

  @override
  String minutesAgo(int count) {
    return '$count minutes ago';
  }
}
