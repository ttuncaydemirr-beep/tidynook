// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'Tidy Nook';

  @override
  String get daily => 'صندوق اليوم';

  @override
  String get dailyReady => 'صندوق اليوم بانتظارك';

  @override
  String get dailyDone => 'تم · صندوق جديد غداً';

  @override
  String get open => 'افتح';

  @override
  String streak(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n يوماً متتالياً',
      many: '$n يوماً متتالياً',
      few: '$n أيام متتالية',
      two: 'يومان متتاليان',
      one: 'يوم واحد',
      zero: '$n أيام متتالية',
    );
    return '$_temp0';
  }

  @override
  String get dailyWin => 'اكتمل صندوق اليوم!';

  @override
  String nextReward(String item, int a, int b) {
    return 'المكافأة التالية: $item · $a/$b';
  }

  @override
  String newFriend(String item) {
    return 'جديد في بيتك: $item';
  }

  @override
  String get allRewards => 'جمعت كل المكافآت';

  @override
  String dailyTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'مجموع الصناديق اليومية: $n',
      many: 'مجموع الصناديق اليومية: $n',
      few: 'مجموع الصناديق اليومية: $n',
      two: 'مجموع الصناديق اليومية: 2',
      one: 'مجموع الصناديق اليومية: 1',
      zero: 'لا صناديق يومية',
    );
    return '$_temp0';
  }

  @override
  String get level => 'المرحلة';

  @override
  String get hint => 'تلميح';

  @override
  String get next => 'المرحلة التالية';

  @override
  String get sound => 'الصوت';

  @override
  String get home => 'البيت';

  @override
  String get seeHouse => 'شاهد البيت';

  @override
  String get tut => 'اسحب كل غرض إلى مكانه';

  @override
  String get note => 'بلا وقت محدد · بلا خسارة';

  @override
  String get sub => 'فُتح صندوق آخر';

  @override
  String get newItem => 'جديد لبيتك';

  @override
  String get hEye => 'بيتك الجديد';

  @override
  String hTitle(int d, int n) {
    return 'الصناديق المفتوحة: $d من $n';
  }

  @override
  String get hAll => 'البيت جاهز، أهلاً بك!';

  @override
  String cont(int n) {
    return 'تابع · المرحلة $n';
  }

  @override
  String get again => 'العب من البداية';

  @override
  String get support => 'الدعم';

  @override
  String get settings => 'الإعدادات';

  @override
  String get language => 'اللغة';

  @override
  String get soundLbl => 'المؤثرات الصوتية';

  @override
  String get reset => 'إعادة ضبط التقدم';

  @override
  String get resetBtn => 'إعادة الضبط';

  @override
  String get resetQ => 'ستبدأ كل المراحل وبيتك من جديد. هل أنت متأكد؟';

  @override
  String get cancel => 'إلغاء';

  @override
  String get copy => 'نسخ';

  @override
  String get copied => 'تم النسخ';

  @override
  String get close => 'إغلاق';

  @override
  String get tapOpen => 'اضغط للفتح';

  @override
  String get style => 'اختر النمط';

  @override
  String styleN(int n) {
    return 'النمط $n';
  }

  @override
  String get houseTip => 'اضغط على الأثاث لتغيير لونه';

  @override
  String roomDone(String room) {
    return 'اكتمل ترتيب $room!';
  }

  @override
  String get ver => 'الإصدار 1.3.0';

  @override
  String get levelName0 => 'علبة البيض';

  @override
  String get levelName1 => 'المقلمة';

  @override
  String get levelName2 => 'درج الجوارب';

  @override
  String get levelName3 => 'درج أدوات المائدة';

  @override
  String get levelName4 => 'رف الكتب';

  @override
  String get levelName5 => 'حقيبة المكياج';

  @override
  String get levelName6 => 'رف التوابل';

  @override
  String get levelName7 => 'باب الثلاجة';

  @override
  String get levelName8 => 'صندوق العدة';

  @override
  String get levelName9 => 'حقيبة السفر';

  @override
  String get levelName10 => 'خزانة الحمام';

  @override
  String get levelName11 => 'رف المناشف';

  @override
  String get levelName12 => 'صندوق الألعاب';

  @override
  String get levelName13 => 'رف الأحذية';

  @override
  String get levelName14 => 'الحقيبة المدرسية';

  @override
  String get levelName15 => 'علبة المجوهرات';

  @override
  String get levelName16 => 'علبة الألوان';

  @override
  String get levelName17 => 'خزانة الملابس';

  @override
  String get levelName18 => 'صندوق الخياطة';

  @override
  String get levelName19 => 'سلة الصوف';

  @override
  String get levelName20 => 'علبة الأزرار';

  @override
  String get levelName21 => 'صندوق الأسطوانات';

  @override
  String get levelName22 => 'علبة الشاي';

  @override
  String get levelName23 => 'منظّم المكتب';

  @override
  String get levelName24 => 'سلة النزهة';

  @override
  String get levelName25 => 'صينية الشواء';

  @override
  String get levelName26 => 'حقيبة الشاطئ';

  @override
  String get levelName27 => 'صندوق البذور';

  @override
  String get levelName28 => 'طاولة الزراعة';

  @override
  String get levelName29 => 'صندوق الفاكهة';

  @override
  String get decorName0 => 'نبتة في أصيص';

  @override
  String get decorName1 => 'مصباح أرضي';

  @override
  String get decorName2 => 'سجادة';

  @override
  String get decorName3 => 'ساعة حائط';

  @override
  String get decorName4 => 'لوحة';

  @override
  String get decorName5 => 'سرير';

  @override
  String get decorName6 => 'مصباح معلق';

  @override
  String get decorName7 => 'طاولة المطبخ';

  @override
  String get decorName8 => 'كرسي بذراعين';

  @override
  String get decorName9 => 'نافذة بستائر';

  @override
  String get decorName10 => 'حوض استحمام';

  @override
  String get decorName11 => 'مرآة';

  @override
  String get decorName12 => 'خيمة لعب';

  @override
  String get decorName13 => 'مقعد بوف';

  @override
  String get decorName14 => 'سرير أطفال';

  @override
  String get decorName15 => 'مرآة طويلة';

  @override
  String get decorName16 => 'زينة النجوم';

  @override
  String get decorName17 => 'علاقة ملابس';

  @override
  String get decorName18 => 'طاولة خياطة';

  @override
  String get decorName19 => 'كرسي هزاز';

  @override
  String get decorName20 => 'حامل لوحات';

  @override
  String get decorName21 => 'مشغّل أسطوانات';

  @override
  String get decorName22 => 'مقعد بين باج';

  @override
  String get decorName23 => 'مكتبة كتب';

  @override
  String get decorName24 => 'طاولة حديقة';

  @override
  String get decorName25 => 'أضواء زينة';

  @override
  String get decorName26 => 'أرجوحة شبكية';

  @override
  String get decorName27 => 'حوض زهور مرتفع';

  @override
  String get decorName28 => 'بيت العصافير';

  @override
  String get decorName29 => 'شجرة تفاح';

  @override
  String get roomName0 => 'المطبخ';

  @override
  String get roomName1 => 'غرفة المكتب';

  @override
  String get roomName2 => 'غرفة النوم';

  @override
  String get roomName3 => 'الحمام';

  @override
  String get roomName4 => 'غرفة الأطفال';

  @override
  String get roomName5 => 'غرفة الملابس';

  @override
  String get roomName6 => 'مشغل العلّية';

  @override
  String get roomName7 => 'ركن القراءة';

  @override
  String get roomName8 => 'الفناء';

  @override
  String get roomName9 => 'الحديقة';

  @override
  String get winTitle0 => 'نظيف تماماً!';

  @override
  String get winTitle1 => 'رائع جداً!';

  @override
  String get winTitle2 => 'كل شيء في مكانه!';

  @override
  String get petName0 => 'قطة';

  @override
  String get petName1 => 'حوض سمك';

  @override
  String get petName2 => 'حديقة زهور';

  @override
  String get petName3 => 'أرنب';

  @override
  String get petName4 => 'طائر مغرّد';

  @override
  String get petName5 => 'جرو';

  @override
  String get dailyTheme0 => 'صندوق المفاجآت';

  @override
  String get dailyTheme1 => 'صندوق الكنز';

  @override
  String get dailyTheme2 => 'صندوق الأشياء الصغيرة';

  @override
  String get dailyTheme3 => 'الدرج المتنوع';

  @override
  String get dailyTheme4 => 'صندوق الهوايات';

  @override
  String get bonusTitle => 'صناديق إضافية';

  @override
  String get bonusLocked => 'أنهِ 12 مرحلة لتفتح الصناديق الإضافية';

  @override
  String bonusBoxN(int n) {
    return 'الصندوق الإضافي $n';
  }

  @override
  String bonusProgress(int a, int b) {
    return '$a/$b للحصول على نمط جديد';
  }

  @override
  String get bonusPlay => 'العب';

  @override
  String newStyleFor(String item) {
    return 'نمط جديد: $item!';
  }

  @override
  String get mysteryTip => 'صندوق غامض: تظهر الأشكال فقط';

  @override
  String get surpriseTitle => 'صندوق المفاجآت';

  @override
  String get surpriseText =>
      'شاهد إعلاناً قصيراً لتفتح النمط الثالث لهذه القطعة.';

  @override
  String get surpriseGot => 'تم فتح النمط الثالث!';

  @override
  String get watchAd => 'شاهد الإعلان';

  @override
  String get noThanks => 'لا، شكراً';

  @override
  String get adNotReady => 'لا يوجد إعلان متاح الآن. حاول لاحقاً.';

  @override
  String get streakSaveTitle => 'حافظ على سلسلتك';

  @override
  String streakSaveText(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          'فاتك يوم. شاهد إعلاناً قصيراً لتحافظ على سلسلتك التي بلغت $n يوم.',
      many:
          'فاتك يوم. شاهد إعلاناً قصيراً لتحافظ على سلسلتك التي بلغت $n يوماً.',
      few: 'فاتك يوم. شاهد إعلاناً قصيراً لتحافظ على سلسلتك التي بلغت $n أيام.',
      two: 'فاتك يوم. شاهد إعلاناً قصيراً لتحافظ على سلسلتك التي بلغت يومين.',
      one:
          'فاتك يوم. شاهد إعلاناً قصيراً لتحافظ على سلسلتك التي بلغت يوماً واحداً.',
      zero: 'فاتك يوم. شاهد إعلاناً قصيراً لتحافظ على سلسلتك.',
    );
    return '$_temp0';
  }

  @override
  String get streakSaved => 'تم إنقاذ سلسلتك!';

  @override
  String get shop => 'المتجر';

  @override
  String get removeAds => 'إزالة الإعلانات';

  @override
  String get removeAdsText =>
      'عملية شراء لمرة واحدة. بلا إعلانات بين المراحل وتلميحات غير محدودة.';

  @override
  String get supporterPack => 'حزمة الداعم';

  @override
  String get supporterText =>
      'بلا إعلانات، وتلميحات غير محدودة، ونمط ثالث لكل قطعة، وجرو لبيتك.';

  @override
  String get restorePurchases => 'استعادة المشتريات';

  @override
  String get purchaseThanks => 'شكراً لدعمك!';

  @override
  String get purchasePending => 'عملية الشراء قيد الانتظار.';

  @override
  String get purchaseFailed => 'لم تكتمل عملية الشراء.';

  @override
  String get purchasesRestored => 'تمت استعادة المشتريات.';

  @override
  String get owned => 'تم الشراء';

  @override
  String get buy => 'شراء';

  @override
  String buyFor(String price) {
    return 'اشترِ بـ $price';
  }

  @override
  String get privacyChoices => 'خيارات الخصوصية';

  @override
  String get vibration => 'الاهتزاز';

  @override
  String get reminder => 'تذكير يومي';

  @override
  String get reminderText => 'ذكّرني بصندوق اليوم عند الساعة 7 مساءً';

  @override
  String get reminderAsk => 'هل تريد تذكيراً عندما يجهز صندوق يومي جديد؟';

  @override
  String get reminderYes => 'ذكّرني';

  @override
  String get notifTitle => 'صندوق اليوم جاهز';

  @override
  String get notifBody => 'صندوق جديد ينتظر أن ترتبه.';

  @override
  String hintsLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n تلميح مجاني متبقٍ اليوم',
      many: '$n تلميحاً مجانياً متبقياً اليوم',
      few: '$n تلميحات مجانية متبقية اليوم',
      two: 'تلميحان مجانيان متبقيان اليوم',
      one: 'تلميح مجاني واحد متبقٍ اليوم',
      zero: 'لا تلميحات مجانية متبقية اليوم',
    );
    return '$_temp0';
  }

  @override
  String get hintAdText =>
      'انتهت التلميحات المجانية اليوم. هل تشاهد إعلاناً قصيراً للحصول على تلميح آخر؟';

  @override
  String get hintsUnlimited => 'تلميحات غير محدودة';

  @override
  String get adLabel => 'إعلان';

  @override
  String get levelName30 => 'سلة الغسيل';

  @override
  String get levelName31 => 'طقم الكي';

  @override
  String get levelName32 => 'كيس الملاقط';

  @override
  String get levelName33 => 'سلة التنظيف';

  @override
  String get levelName34 => 'خزانة الشراشف';

  @override
  String get levelName35 => 'علبة الشموع';

  @override
  String get levelName36 => 'ليلة الألعاب';

  @override
  String get levelName37 => 'رف الفوانيس';

  @override
  String get levelName38 => 'طقم مغذّي الطيور';

  @override
  String get levelName39 => 'صندوق مراقبة النجوم';

  @override
  String get levelName40 => 'صينية الشتلات';

  @override
  String get levelName41 => 'صندوق الأعشاب';

  @override
  String get levelName42 => 'سلة الفطر';

  @override
  String get levelName43 => 'صندوق الزهور';

  @override
  String get levelName44 => 'سلة الحصاد';

  @override
  String get decorName30 => 'غسالة';

  @override
  String get decorName31 => 'طاولة الكي';

  @override
  String get decorName32 => 'حامل نشر الغسيل';

  @override
  String get decorName33 => 'رف التنظيف';

  @override
  String get decorName34 => 'حبل الغسيل';

  @override
  String get decorName35 => 'فانوس معلّق';

  @override
  String get decorName36 => 'طقم بيسترو';

  @override
  String get decorName37 => 'نخلة في أصيص';

  @override
  String get decorName38 => 'مغذّي الطيور';

  @override
  String get decorName39 => 'تلسكوب';

  @override
  String get decorName40 => 'رف الشتلات';

  @override
  String get decorName41 => 'أصيص الأعشاب';

  @override
  String get decorName42 => 'عربة يد';

  @override
  String get decorName43 => 'دلاء الزهور';

  @override
  String get decorName44 => 'سرخس معلّق';

  @override
  String get roomName10 => 'غرفة الغسيل';

  @override
  String get roomName11 => 'الشرفة';

  @override
  String get roomName12 => 'الدفيئة';

  @override
  String get winterLevelName0 => 'سلة القفازات';

  @override
  String get winterLevelName1 => 'صندوق الزينة';

  @override
  String get winterLevelName2 => 'علبة البسكويت';

  @override
  String get winterLevelName3 => 'صينية الكاكاو';

  @override
  String get winterLevelName4 => 'صندوق لفّ الهدايا';

  @override
  String get winterLevelName5 => 'سلة أكواز الصنوبر';

  @override
  String get winterLevelName6 => 'رف كرات الثلج';

  @override
  String get chestDecorName0 => 'قزم الحديقة';

  @override
  String get chestDecorName1 => 'حوض استحمام الطيور';

  @override
  String get chestDecorName2 => 'صندوق زهور النافذة';

  @override
  String get chestDecorName3 => 'عمود فانوس';

  @override
  String get chapter3 => 'الفصل 3';

  @override
  String get drawerTip => 'الدرج: املأ الخارج أولاً فيُفتح وحده';

  @override
  String drawerLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'بقي $n للفتح',
      many: 'بقي $n للفتح',
      few: 'بقيت $n للفتح',
      two: 'بقي اثنان للفتح',
      one: 'بقي واحد للفتح',
    );
    return '$_temp0';
  }

  @override
  String get tasksTitle => 'مهام اليوم';

  @override
  String get tasksSubtitle => 'ثلاث مهام صغيرة لليوم';

  @override
  String tasksProgress(int a, int b) {
    return 'أُنجز اليوم $a/$b';
  }

  @override
  String get taskLabelDone => 'تم';

  @override
  String taskTextBoxes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'أنهِ $n صندوق',
      many: 'أنهِ $n صندوقاً',
      few: 'أنهِ $n صناديق',
      two: 'أنهِ صندوقين',
      one: 'أنهِ صندوقاً واحداً',
    );
    return '$_temp0';
  }

  @override
  String get taskTextNewLevel => 'أنهِ مرحلة جديدة';

  @override
  String get taskTextDaily => 'أنهِ صندوق اليوم';

  @override
  String get taskTextBonus => 'أنهِ صندوقاً إضافياً';

  @override
  String get taskTextStyle => 'غيّر نمط قطعة في بيتك';

  @override
  String get taskTextHint => 'استخدم تلميحاً';

  @override
  String get taskTextMystery => 'أنهِ صندوقاً غامضاً';

  @override
  String get taskTextReplay => 'العب مرحلة أنهيتها مرة أخرى';

  @override
  String get taskTextDrawer => 'أنهِ صندوقاً فيه درج';

  @override
  String get taskTextWinter => 'أنهِ صندوقاً شتوياً';

  @override
  String taskProgress(int a, int b) {
    return '$a/$b';
  }

  @override
  String get taskReward => '+تلميح واحد';

  @override
  String get taskDone => 'اكتملت المهمة! +تلميح واحد';

  @override
  String get tasksAllDone => 'اكتملت كل المهام. نراك غداً!';

  @override
  String get taskDoubleTitle => 'ضاعف تلميحك';

  @override
  String get taskDoubleText =>
      'شاهد إعلاناً قصيراً لتحصل على تلميح إضافي لهذه المهمة.';

  @override
  String get taskDoubled => 'تمت مضاعفة التلميح!';

  @override
  String get chestTitle => 'صندوق المهام';

  @override
  String chestProgress(int a, int b) {
    return 'الأيام $a/$b';
  }

  @override
  String get chestHint => 'أنهِ المهام الثلاث في يوم واحد لتملأ خطوة واحدة.';

  @override
  String get chestReady => 'صندوق مهامك ممتلئ!';

  @override
  String get chestOpen => 'افتح';

  @override
  String chestGotDecor(String item) {
    return 'ديكور جديد: $item!';
  }

  @override
  String chestGotHints(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n تلميح لك!',
      many: '$n تلميحاً لك!',
      few: '$n تلميحات لك!',
      two: 'تلميحان لك!',
      one: 'تلميح واحد لك!',
    );
    return '$_temp0';
  }

  @override
  String get winterTitle => 'صناديق الشتاء';

  @override
  String get winterCardText => '7 صناديق شتوية';

  @override
  String get winterUntil => 'متاح حتى 15 يناير';

  @override
  String get winterReward => 'أنهِ الصناديق السبعة لينضمّ رجل ثلج إلى حديقتك';

  @override
  String get winterTip => 'صندوق شتوي: هدية صغيرة بمناسبة الموسم';

  @override
  String winterProgress(int a, int b) {
    return 'اكتمل $a/$b';
  }

  @override
  String winterDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'بقي $n يوم',
      many: 'بقي $n يوماً',
      few: 'بقيت $n أيام',
      two: 'بقي يومان',
      one: 'بقي يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String get winterAllDone => 'اكتملت كل صناديق الشتاء!';

  @override
  String get winterBack => 'نعود في الشتاء القادم';

  @override
  String get snowmanName => 'رجل ثلج';

  @override
  String get snowmanGot => 'رجل ثلج لحديقتك!';

  @override
  String get taskClaim => 'استلم';

  @override
  String get taskClaimed => 'أُضيف التلميح';

  @override
  String get taskFinished => 'اكتملت المهمة!';

  @override
  String get taskDoubleOffer => 'تلميح إضافي مقابل إعلان';

  @override
  String get chestThanks => 'رائع!';

  @override
  String get privacy => 'سياسة الخصوصية';

  @override
  String get privacyText =>
      'تاريخ السريان: 15 نوفمبر 2026\nالمطوّر: Demir Games Studio (مطوّر فردي، تركيا)\n\nلا توجد في Tidy Nook حسابات، ولا نطلب منك اسمك ولا بريدك الإلكتروني ولا بيانات اتصالك. تحفظ اللعبة تقدّمك على جهازك. أما الإعلانات والمشتريات وإحصاءات الاستخدام الاختيارية فتعمل عبر خدمات Google، كما نشرح أدناه.\n\nالإعلانات\n\nتعرض اللعبة الإعلانات عبر Google AdMob: إعلان قصير بملء الشاشة بين حين وآخر عندما تغادر صندوقاً أكملته (وليس أثناء المرحلة أبداً ولا في المراحل الأولى)، وإعلانات اختيارية تقرّر أنت مشاهدتها مقابل مكافأة (صندوق مفاجآت أو إنقاذ سلسلتك أو تلميح إضافي). لعرض الإعلانات وقياسها قد يستخدم AdMob معرّف الإعلانات في جهازك، وموقعك التقريبي (يُستنتج من عنوان IP)، ومعلومات الجهاز والتطبيق، وطريقة تفاعلك مع الإعلانات. لا نتلقى هذه البيانات ولا يمكننا التعرّف عليك منها.\n\nعندما يشترط القانون ذلك (مثل المنطقة الاقتصادية الأوروبية والمملكة المتحدة) نطلب موافقتك عند بدء التطبيق عبر نموذج الموافقة من Google (UMP). يمكنك تغيير اختيارك في أي وقت من الإعدادات > خيارات الخصوصية (يظهر هذا الصف فقط حيث يكون مطلوباً). ويمكنك أيضاً إعادة ضبط معرّف الإعلانات أو حذفه من إعدادات أندرويد. وعملية الشراء لمرة واحدة \"إزالة الإعلانات\" تزيل الإعلانات بين المراحل وتجعل التلميحات غير محدودة.\n\nالمشتريات\n\nتتم المشتريات بالكامل عبر Google Play. لا نرى بيانات بطاقتك أو دفعك ولا نخزّنها أبداً. يعرف التطبيق فقط هل المشتريات مفعّلة، ليتمكن من فتحها على جهازك. ويعيدها لك خيار \"استعادة المشتريات\" في الإعدادات بعد إعادة التثبيت.\n\nإحصاءات الاستخدام وتقارير التعطل\n\nلإصلاح الأخطاء وتحسين المراحل قد ترسل اللعبة أحداث استخدام مجهولة (مثل بدء مرحلة أو إنهائها) وتقارير تعطل إلى Google Firebase (Analytics وCrashlytics). وقد تتضمن معرّفاً عشوائياً لنسخة التطبيق، وطراز جهازك، وإصدار أندرويد، والتفاصيل التقنية للتعطل. ولا تتضمن اسمك ولا بريدك الإلكتروني.\n\nالإشعارات\n\nالتذكير اليومي الاختياري يُجدول على جهازك. لا يستخدم خادماً ولا يُرسل إلينا أي شيء عنه. يمكنك إيقافه من الإعدادات > تذكير يومي أو من إعدادات أندرويد.\n\nالإنترنت\n\nتعمل اللعبة دون إنترنت. ولا تتصل بالإنترنت إلا لتحميل الإعلانات والتحقق من المشتريات وإرسال الإحصاءات الموصوفة أعلاه.\n\nما يبقى على جهازك\n\nيُحفظ تقدّمك في اللعبة على جهازك: المراحل المكتملة، والصناديق الإضافية، وأنماط الأثاث التي اخترتها وفتحتها، وسلسلة صندوق اليوم، ومشترياتك، وإعدادات اللغة والصوت والاهتزاز والتذكير. لا نتلقى شيئاً من ذلك.\n\n• يمكنك حذف كل شيء من الإعدادات > إعادة ضبط التقدم.\n• يُحذف كل شيء عند إلغاء تثبيت التطبيق.\n• إذا كان النسخ الاحتياطي من Google مفعّلاً على هاتفك، فقد ينسخ Android هذه البيانات إلى حسابك في Google. تدير Google هذا النسخ الاحتياطي ولا يمكننا الوصول إليه.\n\nالمشاركة\n\nلا نبيع بياناتك. الجهات المعنية هي فقط خدمات Google التي يستخدمها التطبيق: AdMob (الإعلانات) وGoogle Play (المشتريات والموافقة) وFirebase (الإحصاءات وتقارير التعطل). وتسري سياسات الخصوصية الخاصة بها على البيانات التي تعالجها.\n\nالأطفال\n\nصُممت Tidy Nook لجمهور عام ولا تستهدف الأطفال دون 13 عاماً. ولا نجمع عن علم معلومات شخصية من الأطفال.\n\nالتغييرات\n\nإذا تغيّرت هذه السياسة، تُنشر النسخة الجديدة مع تاريخ سريان جديد.\n\nالتواصل\n\nللأسئلة: destek@demirgamesstudio.com';

  @override
  String get winterDecorName0 => 'إكليل الصنوبر';

  @override
  String get winterDecorName1 => 'إكليل الهولي';

  @override
  String get winterDecorName2 => 'أضواء السقف الدافئة';

  @override
  String get winterDecorName3 => 'مزلقة خشبية';

  @override
  String get winterDecorName4 => 'فانوس نجمة ورقي';

  @override
  String get winterGiftName => 'شجرة تنوب صغيرة';

  @override
  String get winterGiftTitle => 'هدية شتوية لك!';

  @override
  String get winterGiftText =>
      'شكراً لأنك لعبت الصناديق الشتوية. تقف الآن شجرة تنوب صغيرة بجانب دفيئتك، وهي لك للأبد.';

  @override
  String get winterGiftGot => 'شجرة تنوب صغيرة لحديقتك!';

  @override
  String get styleWinter => 'النمط الشتوي';

  @override
  String get winterPackName => 'حزمة الشتاء الدافئة';

  @override
  String get winterPackBlurb => 'اجعل بيتك دافئاً للشتاء. تبقى لك طوال العام.';

  @override
  String get winterPackFeature1 => '5 زينات شتوية لبيتك';

  @override
  String get winterPackFeature2 => 'نمط شتوي لـ6 قطع أثاث';

  @override
  String get winterPackFeature3 => 'عملية شراء لمرة واحدة وتبقى للأبد';

  @override
  String get winterPackNote => 'تبقى الإعلانات والتلميحات كما هي.';

  @override
  String get winterPackShopText => '5 زينات شتوية ونمط شتوي لـ6 قطع.';

  @override
  String get winterPackPill => 'حزمة الشتاء';

  @override
  String get winterPackSnowmanLine => 'اجعله أكثر دفئاً مع حزمة الشتاء الدافئة';

  @override
  String get winterPackThanks => 'بيتك جاهز للشتاء!';

  @override
  String get winterPackPreviewTitle => 'ما بداخلها';
}
