// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'Tidy Nook';

  @override
  String get daily => 'Günün kutusu';

  @override
  String get dailyReady => 'Bugünün kutusu seni bekliyor';

  @override
  String get dailyDone => 'Tamamlandı · Yarın yeni kutu';

  @override
  String get open => 'Aç';

  @override
  String streak(int n) {
    return '$n gün üst üste';
  }

  @override
  String get dailyWin => 'Günün kutusu tamam!';

  @override
  String nextReward(String item, int a, int b) {
    return 'Sonraki ödül: $item · $a/$b';
  }

  @override
  String newFriend(String item) {
    return 'Evine yeni geldi: $item';
  }

  @override
  String get allRewards => 'Tüm ödülleri topladın';

  @override
  String dailyTotal(int n) {
    return 'Toplam $n günlük kutu';
  }

  @override
  String get level => 'Bölüm';

  @override
  String get hint => 'İpucu';

  @override
  String get next => 'Sonraki bölüm';

  @override
  String get sound => 'Ses';

  @override
  String get home => 'Ev';

  @override
  String get seeHouse => 'Evi gör';

  @override
  String get tut => 'Eşyaları sürükleyip yerlerine bırak';

  @override
  String get note => 'Süre sınırı yok · Kaybetmek yok';

  @override
  String get sub => 'Bir kutu daha açıldı';

  @override
  String get newItem => 'Evine yeni eşya';

  @override
  String get hEye => 'Yeni evin';

  @override
  String hTitle(int d, int n) {
    return '$d/$n kutu açıldı';
  }

  @override
  String get hAll => 'Ev hazır, hoş geldin!';

  @override
  String cont(int n) {
    return 'Devam et · Bölüm $n';
  }

  @override
  String get again => 'Baştan oyna';

  @override
  String get support => 'Destek';

  @override
  String get settings => 'Ayarlar';

  @override
  String get language => 'Dil';

  @override
  String get soundLbl => 'Ses efektleri';

  @override
  String get reset => 'İlerlemeyi sıfırla';

  @override
  String get resetBtn => 'Sıfırla';

  @override
  String get resetQ => 'Tüm bölümler ve evin baştan başlayacak. Emin misin?';

  @override
  String get cancel => 'Vazgeç';

  @override
  String get copy => 'Kopyala';

  @override
  String get copied => 'Kopyalandı';

  @override
  String get close => 'Kapat';

  @override
  String get tapOpen => 'Açmak için dokun';

  @override
  String get style => 'Stilini seç';

  @override
  String styleN(int n) {
    return 'Stil $n';
  }

  @override
  String get houseTip => 'Rengini değiştirmek için eşyaya dokun';

  @override
  String roomDone(String room) {
    return '$room tamamlandı!';
  }

  @override
  String get ver => 'Sürüm 1.3.0';

  @override
  String get levelName0 => 'Yumurta Kutusu';

  @override
  String get levelName1 => 'Kalem Kutusu';

  @override
  String get levelName2 => 'Çorap Çekmecesi';

  @override
  String get levelName3 => 'Çatal Bıçak Çekmecesi';

  @override
  String get levelName4 => 'Kitap Rafı';

  @override
  String get levelName5 => 'Makyaj Çantası';

  @override
  String get levelName6 => 'Baharat Rafı';

  @override
  String get levelName7 => 'Buzdolabı Kapağı';

  @override
  String get levelName8 => 'Alet Çantası';

  @override
  String get levelName9 => 'Tatil Valizi';

  @override
  String get levelName10 => 'Banyo Dolabı';

  @override
  String get levelName11 => 'Havlu Rafı';

  @override
  String get levelName12 => 'Oyuncak Kutusu';

  @override
  String get levelName13 => 'Ayakkabılık';

  @override
  String get levelName14 => 'Okul Çantası';

  @override
  String get levelName15 => 'Takı Kutusu';

  @override
  String get levelName16 => 'Boya Seti';

  @override
  String get levelName17 => 'Gardırop';

  @override
  String get levelName18 => 'Dikiş Kutusu';

  @override
  String get levelName19 => 'Yün Sepeti';

  @override
  String get levelName20 => 'Düğme Kutusu';

  @override
  String get levelName21 => 'Plak Sandığı';

  @override
  String get levelName22 => 'Çay Kutusu';

  @override
  String get levelName23 => 'Masa Düzenleyici';

  @override
  String get levelName24 => 'Piknik Sepeti';

  @override
  String get levelName25 => 'Izgara Tepsisi';

  @override
  String get levelName26 => 'Plaj Çantası';

  @override
  String get levelName27 => 'Tohum Kutusu';

  @override
  String get levelName28 => 'Saksı Tezgâhı';

  @override
  String get levelName29 => 'Meyve Kasası';

  @override
  String get decorName0 => 'Saksı çiçeği';

  @override
  String get decorName1 => 'Lambader';

  @override
  String get decorName2 => 'Halı';

  @override
  String get decorName3 => 'Duvar saati';

  @override
  String get decorName4 => 'Tablo';

  @override
  String get decorName5 => 'Yatak';

  @override
  String get decorName6 => 'Sarkıt lamba';

  @override
  String get decorName7 => 'Mutfak masası';

  @override
  String get decorName8 => 'Koltuk';

  @override
  String get decorName9 => 'Perdeli pencere';

  @override
  String get decorName10 => 'Küvet';

  @override
  String get decorName11 => 'Ayna';

  @override
  String get decorName12 => 'Oyun çadırı';

  @override
  String get decorName13 => 'Puf';

  @override
  String get decorName14 => 'Çocuk yatağı';

  @override
  String get decorName15 => 'Boy aynası';

  @override
  String get decorName16 => 'Yıldız süsü';

  @override
  String get decorName17 => 'Askılık';

  @override
  String get decorName18 => 'Dikiş masası';

  @override
  String get decorName19 => 'Sallanan sandalye';

  @override
  String get decorName20 => 'Şövale';

  @override
  String get decorName21 => 'Pikap';

  @override
  String get decorName22 => 'Armut koltuk';

  @override
  String get decorName23 => 'Kitaplık';

  @override
  String get decorName24 => 'Bahçe masası';

  @override
  String get decorName25 => 'Süs ışıkları';

  @override
  String get decorName26 => 'Hamak';

  @override
  String get decorName27 => 'Çiçek tarhı';

  @override
  String get decorName28 => 'Kuş evi';

  @override
  String get decorName29 => 'Elma ağacı';

  @override
  String get roomName0 => 'Mutfak';

  @override
  String get roomName1 => 'Çalışma Odası';

  @override
  String get roomName2 => 'Yatak Odası';

  @override
  String get roomName3 => 'Banyo';

  @override
  String get roomName4 => 'Çocuk Odası';

  @override
  String get roomName5 => 'Giyinme Odası';

  @override
  String get roomName6 => 'Çatı Atölyesi';

  @override
  String get roomName7 => 'Okuma Köşesi';

  @override
  String get roomName8 => 'Teras';

  @override
  String get roomName9 => 'Bahçe';

  @override
  String get winTitle0 => 'Tertemiz!';

  @override
  String get winTitle1 => 'Harika oldu!';

  @override
  String get winTitle2 => 'Yerli yerinde!';

  @override
  String get petName0 => 'Kedi';

  @override
  String get petName1 => 'Akvaryum';

  @override
  String get petName2 => 'Çiçek bahçesi';

  @override
  String get petName3 => 'Tavşan';

  @override
  String get petName4 => 'Ötücü kuş';

  @override
  String get petName5 => 'Yavru köpek';

  @override
  String get dailyTheme0 => 'Sürpriz Kutu';

  @override
  String get dailyTheme1 => 'Hazine Sandığı';

  @override
  String get dailyTheme2 => 'Ufak Tefek Kutusu';

  @override
  String get dailyTheme3 => 'Karışık Çekmece';

  @override
  String get dailyTheme4 => 'Hobi Kutusu';

  @override
  String get bonusTitle => 'Bonus kutular';

  @override
  String get bonusLocked => 'Bonus kutuların kilidi için 12 bölümü bitir';

  @override
  String bonusBoxN(int n) {
    return 'Bonus kutu $n';
  }

  @override
  String bonusProgress(int a, int b) {
    return 'Yeni stile $a/$b';
  }

  @override
  String get bonusPlay => 'Oyna';

  @override
  String newStyleFor(String item) {
    return '$item için yeni stil!';
  }

  @override
  String get mysteryTip => 'Gizemli kutu: yalnızca şekiller görünür';

  @override
  String get surpriseTitle => 'Sürpriz kutu';

  @override
  String get surpriseText =>
      'Bu eşya için üçüncü stilin kilidini açmak üzere kısa bir reklam izle.';

  @override
  String get surpriseGot => 'Üçüncü stil açıldı!';

  @override
  String get watchAd => 'Reklam izle';

  @override
  String get noThanks => 'Hayır, teşekkürler';

  @override
  String get adNotReady =>
      'Şu an gösterilecek reklam yok. Lütfen biraz sonra tekrar dene.';

  @override
  String get streakSaveTitle => 'Serini koru';

  @override
  String streakSaveText(int n) {
    return 'Bir gün kaçırdın. $n günlük serini korumak için kısa bir reklam izle.';
  }

  @override
  String get streakSaved => 'Serin kurtarıldı!';

  @override
  String get shop => 'Mağaza';

  @override
  String get removeAds => 'Reklamları kaldır';

  @override
  String get removeAdsText =>
      'Tek seferlik satın alma. Bölümler arasında reklam yok, ipuçları sınırsız.';

  @override
  String get supporterPack => 'Destekçi Paketi';

  @override
  String get supporterText =>
      'Reklam yok, sınırsız ipucu, her eşya için üçüncü stil ve evin için bir yavru köpek.';

  @override
  String get restorePurchases => 'Satın alımları geri yükle';

  @override
  String get purchaseThanks => 'Desteğin için teşekkürler!';

  @override
  String get purchasePending => 'Satın alma işlemin beklemede.';

  @override
  String get purchaseFailed => 'Satın alma tamamlanamadı.';

  @override
  String get purchasesRestored => 'Satın alımlar geri yüklendi.';

  @override
  String get owned => 'Satın alındı';

  @override
  String get buy => 'Satın al';

  @override
  String buyFor(String price) {
    return '$price karşılığında al';
  }

  @override
  String get privacyChoices => 'Gizlilik tercihleri';

  @override
  String get vibration => 'Titreşim';

  @override
  String get reminder => 'Günlük hatırlatma';

  @override
  String get reminderText => 'Günün kutusunu bana akşam 7\'de hatırlat';

  @override
  String get reminderAsk => 'Yeni günlük kutu hazır olduğunda hatırlatalım mı?';

  @override
  String get reminderYes => 'Hatırlat';

  @override
  String get notifTitle => 'Günün kutusu hazır';

  @override
  String get notifBody => 'Düzenlenmeyi bekleyen yeni bir kutu var.';

  @override
  String hintsLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Bugün $n ücretsiz ipucu kaldı',
      zero: 'Bugün ücretsiz ipucu kalmadı',
    );
    return '$_temp0';
  }

  @override
  String get hintAdText =>
      'Bugünlük ücretsiz ipucu kalmadı. Bir ipucu daha için kısa bir reklam izlemek ister misin?';

  @override
  String get hintsUnlimited => 'Sınırsız ipucu';

  @override
  String get adLabel => 'Reklam';

  @override
  String get levelName30 => 'Çamaşır Sepeti';

  @override
  String get levelName31 => 'Ütü Seti';

  @override
  String get levelName32 => 'Mandal Çantası';

  @override
  String get levelName33 => 'Temizlik Sepeti';

  @override
  String get levelName34 => 'Çarşaf Dolabı';

  @override
  String get levelName35 => 'Mum Kutusu';

  @override
  String get levelName36 => 'Oyun Gecesi';

  @override
  String get levelName37 => 'Fener Rafı';

  @override
  String get levelName38 => 'Kuş Yemliği Seti';

  @override
  String get levelName39 => 'Yıldız Gözlem Kutusu';

  @override
  String get levelName40 => 'Fide Tepsisi';

  @override
  String get levelName41 => 'Otlar Kutusu';

  @override
  String get levelName42 => 'Mantar Sepeti';

  @override
  String get levelName43 => 'Çiçek Kasası';

  @override
  String get levelName44 => 'Hasat Sepeti';

  @override
  String get decorName30 => 'Çamaşır makinesi';

  @override
  String get decorName31 => 'Ütü masası';

  @override
  String get decorName32 => 'Çamaşır askısı';

  @override
  String get decorName33 => 'Temizlik rafı';

  @override
  String get decorName34 => 'Çamaşır ipi';

  @override
  String get decorName35 => 'Asma fener';

  @override
  String get decorName36 => 'Bistro takımı';

  @override
  String get decorName37 => 'Saksı palmiyesi';

  @override
  String get decorName38 => 'Kuş yemliği';

  @override
  String get decorName39 => 'Teleskop';

  @override
  String get decorName40 => 'Fide rafı';

  @override
  String get decorName41 => 'Otlar saksısı';

  @override
  String get decorName42 => 'El arabası';

  @override
  String get decorName43 => 'Çiçek kovaları';

  @override
  String get decorName44 => 'Asma eğrelti otu';

  @override
  String get roomName10 => 'Çamaşır Odası';

  @override
  String get roomName11 => 'Balkon';

  @override
  String get roomName12 => 'Sera';

  @override
  String get winterLevelName0 => 'Eldiven Sepeti';

  @override
  String get winterLevelName1 => 'Süs Kutusu';

  @override
  String get winterLevelName2 => 'Kurabiye Kutusu';

  @override
  String get winterLevelName3 => 'Sıcak Çikolata Tepsisi';

  @override
  String get winterLevelName4 => 'Hediye Paketi Kutusu';

  @override
  String get winterLevelName5 => 'Kozalak Sepeti';

  @override
  String get winterLevelName6 => 'Kar Küresi Rafı';

  @override
  String get chestDecorName0 => 'Bahçe cücesi';

  @override
  String get chestDecorName1 => 'Kuş banyosu';

  @override
  String get chestDecorName2 => 'Pencere çiçekliği';

  @override
  String get chestDecorName3 => 'Fener direği';

  @override
  String get chapter3 => 'Bölüm 3';

  @override
  String get drawerTip => 'Çekmece: önce dışı doldur, sonra açılır';

  @override
  String drawerLeft(int n) {
    return 'Açılmasına $n kaldı';
  }

  @override
  String get tasksTitle => 'Günlük görevler';

  @override
  String get tasksSubtitle => 'Bugün için üç küçük görev';

  @override
  String tasksProgress(int a, int b) {
    return 'Bugün $a/$b tamam';
  }

  @override
  String get taskLabelDone => 'Tamam';

  @override
  String taskTextBoxes(int n) {
    return '$n kutu bitir';
  }

  @override
  String get taskTextNewLevel => 'Yeni bir bölüm bitir';

  @override
  String get taskTextDaily => 'Günün kutusunu bitir';

  @override
  String get taskTextBonus => 'Bir bonus kutu bitir';

  @override
  String get taskTextStyle => 'Evindeki bir eşyanın stilini değiştir';

  @override
  String get taskTextHint => 'Bir ipucu kullan';

  @override
  String get taskTextMystery => 'Bir gizemli kutuyu bitir';

  @override
  String get taskTextReplay => 'Bitirdiğin bir bölümü yeniden oyna';

  @override
  String get taskTextDrawer => 'Çekmeceli bir kutuyu bitir';

  @override
  String get taskTextWinter => 'Bir kış kutusunu bitir';

  @override
  String taskProgress(int a, int b) {
    return '$a/$b';
  }

  @override
  String get taskReward => '+1 ipucu';

  @override
  String get taskDone => 'Görev tamam! +1 ipucu';

  @override
  String get tasksAllDone => 'Tüm görevler tamam. Yarın görüşürüz!';

  @override
  String get taskDoubleTitle => 'İpucunu ikiye katla';

  @override
  String get taskDoubleText =>
      'Bu görev için bir ipucu daha kazanmak üzere kısa bir reklam izle.';

  @override
  String get taskDoubled => 'İpucu ikiye katlandı!';

  @override
  String get chestTitle => 'Görev sandığı';

  @override
  String chestProgress(int a, int b) {
    return '$a/$b gün';
  }

  @override
  String get chestHint =>
      'Bir günde üç görevi de bitir, sandığın bir adımı dolsun.';

  @override
  String get chestReady => 'Görev sandığın doldu!';

  @override
  String get chestOpen => 'Aç';

  @override
  String chestGotDecor(String item) {
    return 'Yeni süs: $item!';
  }

  @override
  String chestGotHints(int n) {
    return '$n ipucu senin!';
  }

  @override
  String get winterTitle => 'Kış kutuları';

  @override
  String get winterCardText => '7 kış kutusu';

  @override
  String get winterUntil => '15 Ocak\'a kadar';

  @override
  String get winterReward => '7\'sini de bitir, bahçene bir kardan adam gelsin';

  @override
  String get winterTip => 'Kış kutusu: mevsime küçük bir hediye';

  @override
  String winterProgress(int a, int b) {
    return '$a/$b tamam';
  }

  @override
  String winterDaysLeft(int n) {
    return '$n gün kaldı';
  }

  @override
  String get winterAllDone => 'Tüm kış kutuları tamam!';

  @override
  String get winterBack => 'Gelecek kış yine burada';

  @override
  String get snowmanName => 'Kardan adam';

  @override
  String get snowmanGot => 'Bahçen için bir kardan adam!';

  @override
  String get taskClaim => 'Al';

  @override
  String get taskClaimed => 'İpucu eklendi';

  @override
  String get taskFinished => 'Görev tamam!';

  @override
  String get taskDoubleOffer => 'Reklamla +1 ipucu';

  @override
  String get chestThanks => 'Harika!';

  @override
  String get privacy => 'Gizlilik politikası';

  @override
  String get privacyText =>
      'Yürürlük tarihi: 15 Kasım 2026\nGeliştirici: Demir Games Studio (bireysel geliştirici, Türkiye)\n\nTidy Nook\'ta hesap yoktur; senden ad, e-posta adresi ya da iletişim bilgisi istemez. Oyun ilerlemeni kendi cihazında saklar. Reklamlar, satın almalar ve isteğe bağlı kullanım istatistikleri Google hizmetleriyle çalışır; aşağıda açıkladık.\n\nReklamlar\n\nOyun, reklamları Google AdMob ile gösterir: bitirdiğin bir kutudan çıkarken ara sıra kısa bir tam ekran reklam (bölüm sırasında asla, ilk bölümlerde de hayır) ve ödül için izlemeyi sen seçtiğin isteğe bağlı reklamlar (sürpriz kutu, seriyi koruma ya da bir ipucu daha). AdMob, reklamları göstermek ve ölçmek için cihazının reklam kimliğini, yaklaşık konumunu (IP adresinden çıkarılır), cihaz ve uygulama bilgilerini ve reklamlarla etkileşimini kullanabilir. Bu verileri biz almayız ve bunlardan seni tanıyamayız.\n\nYasaların gerektirdiği yerlerde (örneğin AEA ve Birleşik Krallık) uygulama açılırken Google\'ın onay formuyla (UMP) iznini isteriz. Seçimini istediğin zaman Ayarlar > Gizlilik tercihleri bölümünden değiştirebilirsin (bu satır yalnızca gerekli olan bölgelerde görünür). Reklam kimliğini Android ayarlarından sıfırlayabilir ya da silebilirsin. Tek seferlik \"Reklamları kaldır\" satın alımı bölümler arasındaki reklamları kaldırır ve ipuçlarını sınırsız yapar.\n\nSatın almalar\n\nSatın almaları tamamen Google Play yürütür. Kart ya da ödeme bilgilerini biz hiçbir zaman görmeyiz ve saklamayız. Uygulama yalnızca bir satın alımın etkin olup olmadığını öğrenir, böylece cihazında açabilir. Ayarlar\'daki \"Satın alımları geri yükle\" yeniden kurulumdan sonra onu geri getirir.\n\nKullanım istatistikleri ve çökme raporları\n\nHataları gidermek ve bölümleri geliştirmek için oyun, anonim kullanım olaylarını (örneğin bir bölümün başlaması ya da bitmesi) ve çökme raporlarını Google Firebase\'e (Analytics ve Crashlytics) gönderebilir. Bunlar rastgele bir uygulama örnek kimliğini, cihaz modelini, Android sürümünü ve çökmenin teknik ayrıntılarını içerebilir. Adını ya da e-posta adresini içermez.\n\nBildirimler\n\nİsteğe bağlı günlük hatırlatma cihazında zamanlanır. Sunucu kullanmaz ve bununla ilgili hiçbir şey bize gönderilmez. Ayarlar > Günlük hatırlatma bölümünden ya da Android ayarlarından kapatabilirsin.\n\nİnternet\n\nOyun internetsiz de çalışır. İnternete yalnızca reklamları yüklemek, satın almaları denetlemek ve yukarıda anlatılan istatistikleri göndermek için bağlanır.\n\nCihazında kalan bilgiler\n\nOyun ilerlemen kendi cihazında saklanır: bitirdiğin bölümler, bonus kutular, seçtiğin ve açtığın eşya stilleri, günün kutusu serin, satın alımların ve dil, ses, titreşim ve hatırlatma ayarların. Bunlar bize gelmez.\n\n• Ayarlar > İlerlemeyi sıfırla ile hepsini silebilirsin.\n• Uygulamayı kaldırdığında hepsi silinir.\n• Telefonunda Google yedeklemesi açıksa Android bu bilgileri Google hesabına yedekleyebilir. Bu yedeklemeyi Google yönetir; bizim erişimimiz yoktur.\n\nPaylaşım\n\nVerilerini satmayız. Yalnızca uygulamanın kullandığı Google hizmetleri devrededir: AdMob (reklamlar), Google Play (satın almalar ve onay) ve Firebase (istatistikler ve çökme raporları). İşledikleri veriler için kendi gizlilik politikaları geçerlidir.\n\nÇocuklar\n\nTidy Nook genel bir kitle için yapılmıştır ve 13 yaşın altındaki çocuklara yönelik değildir. Çocuklardan bilerek kişisel bilgi toplamayız.\n\nDeğişiklikler\n\nBu politika değişirse güncel hâli yeni yürürlük tarihiyle yayımlanır.\n\nİletişim\n\nSorular için: destek@demirgamesstudio.com';

  @override
  String get winterDecorName0 => 'Çam girlandı';

  @override
  String get winterDecorName1 => 'Kış çelengi';

  @override
  String get winterDecorName2 => 'Sıcak çatı ışıkları';

  @override
  String get winterDecorName3 => 'Ahşap kızak';

  @override
  String get winterDecorName4 => 'Kağıt yıldız feneri';

  @override
  String get winterGiftName => 'Minik köknar ağacı';

  @override
  String get winterGiftTitle => 'Sana bir kış hediyesi!';

  @override
  String get winterGiftText =>
      'Kış kutularını oynadığın için teşekkürler. Seranın yanında artık minik bir köknar ağacı duruyor, hep senin.';

  @override
  String get winterGiftGot => 'Bahçen için minik bir köknar ağacı!';

  @override
  String get styleWinter => 'Kış stili';

  @override
  String get winterPackName => 'Sıcacık Kış Paketi';

  @override
  String get winterPackBlurb =>
      'Evini kış için sıcacık yap. Senin kalır, yıl boyu.';

  @override
  String get winterPackFeature1 => 'Evin için 5 kış süsü';

  @override
  String get winterPackFeature2 => '6 eşya için kış stili';

  @override
  String get winterPackFeature3 => 'Tek seferlik satın alım, sonsuza dek senin';

  @override
  String get winterPackNote => 'Reklamlar ve ipuçları olduğu gibi kalır.';

  @override
  String get winterPackShopText => '5 kış süsü ve 6 eşya için kış stili.';

  @override
  String get winterPackPill => 'Kış Paketi';

  @override
  String get winterPackSnowmanLine =>
      'Sıcacık Kış Paketi ile evini daha da sıcacık yap';

  @override
  String get winterPackThanks => 'Evin kışa hazır!';

  @override
  String get winterPackPreviewTitle => 'İçinde neler var';
}
