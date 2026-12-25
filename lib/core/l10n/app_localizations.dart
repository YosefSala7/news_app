import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// Category name for general news
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get categoryGeneral;

  /// Category name for business news
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get categoryBusiness;

  /// Category name for sports news
  ///
  /// In en, this message translates to:
  /// **'Sports'**
  String get categorySports;

  /// Category name for technology news
  ///
  /// In en, this message translates to:
  /// **'Technology'**
  String get categoryTechnology;

  /// Category name for entertainment news
  ///
  /// In en, this message translates to:
  /// **'Entertainment'**
  String get categoryEntertainment;

  /// Category name for health news
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get categoryHealth;

  /// Category name for science news
  ///
  /// In en, this message translates to:
  /// **'Science'**
  String get categoryScience;

  /// Title displayed in the app bar when no category is selected
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get appBarTitle;

  /// Drawer item label for navigating to home
  ///
  /// In en, this message translates to:
  /// **'Go To Home'**
  String get goToHome;

  /// Drawer item label for theme settings
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// Drawer item label for language settings
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// Language selection option for English
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// Language selection option for Arabic
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get arabic;

  /// Theme mode option for dark mode
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get dark;

  /// Theme mode option for light mode
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get light;

  /// Welcome message shown on the home screen
  ///
  /// In en, this message translates to:
  /// **'Good Morning\nHere is Some News For You'**
  String get goodMorning;

  /// Button label to view all articles in a category
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get viewAll;

  /// Error message shown when there are no sources for the selected language
  ///
  /// In en, this message translates to:
  /// **'There Is No Sources For This Language'**
  String get noSourcesForLanguage;

  /// Error message shown when there are no articles from a selected source
  ///
  /// In en, this message translates to:
  /// **'There Is No Articles From This Source'**
  String get noArticlesFromSource;

  /// Error message shown when no articles match the search query
  ///
  /// In en, this message translates to:
  /// **'No articles found for your search'**
  String get noArticlesFoundForSearch;

  /// Label prefix for article author display
  ///
  /// In en, this message translates to:
  /// **'By: '**
  String get byLabel;

  /// Default value when author is unknown
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknown;

  /// Button label to view the full article
  ///
  /// In en, this message translates to:
  /// **'View Full Article'**
  String get viewFullArticle;

  /// Hint text for the search field
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchHint;

  /// No description provided for @daysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} days ago'**
  String daysAgo(int count);

  /// No description provided for @hoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} hours ago'**
  String hoursAgo(int count);

  /// No description provided for @minutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} minutes ago'**
  String minutesAgo(int count);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
