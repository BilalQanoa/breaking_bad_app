// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'ريك ومورتي';

  @override
  String get splashTitle => 'ريك ومورتي';

  @override
  String get onboardingSlide1Title => 'استكشف الكون المتعدد';

  @override
  String get onboardingSlide1Body =>
      'استعرض جميع شخصيات ريك ومورتي مع تمرير لانهائي سريع.';

  @override
  String get onboardingSlide2Title => 'ابحث فوراً';

  @override
  String get onboardingSlide2Body =>
      'استخدم شريط البحث الذكي للعثور على الشخصيات لحظياً.';

  @override
  String get onboardingSlide3Title => 'احفظ المفضلة';

  @override
  String get onboardingSlide3Body =>
      'احتفظ بشخصياتك المفضلة محلياً ومتزامنة بين الجلسات.';

  @override
  String get onboardingSkip => 'تخطٍ';

  @override
  String get onboardingNext => 'التالي';

  @override
  String get onboardingGetStarted => 'ابدأ الآن';

  @override
  String get homeTitle => 'الشخصيات';

  @override
  String get favoritesTitle => 'المفضلة';

  @override
  String get searchHint => 'ابحث عن شخصية';

  @override
  String get charactersEmptyMessage => 'ستظهر الشخصيات قريباً. اسحب للتحديث.';

  @override
  String searchEmptyMessage(String query) {
    return 'لا توجد شخصيات تطابق \"$query\". جرّب اسماً آخر.';
  }

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get favoritesButtonLabel => 'المفضلة';

  @override
  String get favoritesEmptyMessage => 'لا توجد عناصر في المفضلة بعد';

  @override
  String get browseCharacters => 'استعرض الشخصيات';

  @override
  String get detailsStatus => 'الحالة';

  @override
  String get detailsSpecies => 'النوع';

  @override
  String get detailsGender => 'الجنس';

  @override
  String get detailsOrigin => 'الموطن';

  @override
  String get detailsLocation => 'المكان';

  @override
  String get detailsEpisodes => 'عدد الحلقات';

  @override
  String get detailsAddFavorite => 'إضافة إلى المفضلة';

  @override
  String get detailsRemoveFavorite => 'إزالة من المفضلة';

  @override
  String get detailsShareTooltip => 'مشاركة الشخصية';

  @override
  String shareCharacter(String name, String link) {
    return 'اطلع على $name في ريك ومورتي: $link';
  }

  @override
  String get errorGeneric => 'حدث خطأ ما';

  @override
  String get searchClearAction => 'مسح البحث';

  @override
  String get drawerTitle => 'التفضيلات';

  @override
  String get drawerTheme => 'السمة';

  @override
  String get drawerThemeSystem => 'حسب النظام';

  @override
  String get drawerThemeLight => 'فاتح';

  @override
  String get drawerThemeDark => 'داكن';

  @override
  String get drawerLanguage => 'اللغة';

  @override
  String get drawerLanguageSystem => 'مطابقة للنظام';

  @override
  String get drawerLanguageEnglish => 'الإنجليزية';

  @override
  String get drawerLanguageArabic => 'العربية';

  @override
  String get drawerDescription => 'خصّص تجربتك';

  @override
  String get favoritesRemoveTooltip => 'إزالة من المفضلة';

  @override
  String get homeSearchLoading => 'جاري البحث…';
}
