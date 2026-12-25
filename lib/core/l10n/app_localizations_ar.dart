// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get categoryGeneral => 'عام';

  @override
  String get categoryBusiness => 'الأعمال';

  @override
  String get categorySports => 'رياضة';

  @override
  String get categoryTechnology => 'تقنية';

  @override
  String get categoryEntertainment => 'ترفيه';

  @override
  String get categoryHealth => 'صحة';

  @override
  String get categoryScience => 'علوم';

  @override
  String get appBarTitle => 'الرئيسية';

  @override
  String get goToHome => 'العودة إلى الرئيسية';

  @override
  String get theme => 'المظهر';

  @override
  String get language => 'اللغة';

  @override
  String get english => 'English';

  @override
  String get arabic => 'العربية';

  @override
  String get dark => 'الوضع الليلي';

  @override
  String get light => 'الوضع النهاري';

  @override
  String get goodMorning => 'صباح الخير\nإليك بعض الأخبار';

  @override
  String get viewAll => 'عرض الكل';

  @override
  String get noSourcesForLanguage => 'لا توجد مصادر لهذه اللغة';

  @override
  String get noArticlesFromSource => 'لا توجد مقالات من هذا المصدر';

  @override
  String get noArticlesFoundForSearch => 'لا توجد مقالات مطابقة لبحثك';

  @override
  String get byLabel => 'بواسطة: ';

  @override
  String get unknown => 'غير معروف';

  @override
  String get viewFullArticle => 'عرض المقالة الكاملة';

  @override
  String get searchHint => 'بحث';

  @override
  String daysAgo(int count) {
    return 'منذ $count يوم';
  }

  @override
  String hoursAgo(int count) {
    return 'منذ $count ساعة';
  }

  @override
  String minutesAgo(int count) {
    return 'منذ $count دقيقة';
  }
}
