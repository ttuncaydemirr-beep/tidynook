# Tidy Nook: durum (22 Aralık 2026)

## 1.3.4 (10): kişiselleştirilmemiş reklam — kapalı testte, Google incelemesinde (22 Aralık)
- CEO kararı (22 Aralık): avukat yanıtına kadar, izin formu çıkmayan ülkelerde (Türkiye dahil) reklam kişiselleştirilmez
  (`lib/monet/ad_personalization.dart`). Dal `claude/npa`, CEO "birleştir" dedi. Dal CI yeşil:
  https://github.com/ttuncaydemirr-beep/tidynook/actions/runs/50917856426 ; bağımsız denetim uygun. Telefonda denenmeli.
- 22 Aralık 09:58: CEO kapalı teste yüklemeyi onayladı; yükleme tamamlandı (Alpha, 1.3.4 (10)); 10:24'te Google incelemesindeydi. Üretim hâlâ 1.3.3 (9).
- Sürüm notu: `store/release-notes-1.3.4.txt`. Sırada: telefonda deneme, CEO üretim onayı, sonra Play (ilk aşama en fazla %20) ve `v1.3.4` etiketi.

## Yayında / testte
- Play: `com.tidynook.game` **ÜRETİMDE (herkese açık)**: **1.3.3 (9)** (Tuncay bildirimi, 18 Aralık). Üretim erişimi onaylandı.
  Tuncay cihazda denedi: reklamdan dönüş, ödüllü ipucu, satın alımları geri yükleme geçti.
  Testçi olmayan hesapla mağazadan temiz kurulum: sorun yok (Tuncay, 19 Aralık).
- 1.3.3 (9): reklam içerik sınırı T → **G** (Miyo'nun Families reddinden sonra önlem; AdMob panelinde de G + hassas kategori
  engelleri Tuncay tarafından yapıldı). `c29e7ff` "[play]" (17 Aralık, Codex/ChatGPT dalı `codex/admob-rating-g`, PR #2).
  CI: https://github.com/ttuncaydemirr-beep/tidynook/actions/runs/50068882179 . `v1.3.3` etiketi Claude tarafından atıldı (19 Aralık, `c29e7ff`): https://github.com/ttuncaydemirr-beep/tidynook/releases/tag/v1.3.3 . Etiketleri artık Claude atar (Tuncay kararı 19 Aralık): git/API engelli, bulut tarayıcıda GitHub'a giriş açık, sürüm sayfasından atılır.
  Not: G sınırı tek başına Families uyumu değildir; oyun 13+ ve Families programında değil. G reklam talebini daraltır (gelir
  düşebilir); ilk hafta verisiyle T'ye dönüş ayrıca değerlendirilecek (CEO kararı).
- Katılım bağlantısı: https://play.google.com/apps/testing/com.tidynook.game (testçi e-postaları listede olmalı).
- 3 Aralık: ekip yönetimi ücretli test grubundaki son yeri Tidy Nook'a verdi; kontroller yapıldı
  (bonus kutular parayla satılmıyor, sürpriz kutu reklamla ve rastgele değil; hedef yaş 13+ Play Console'da teyit edildi).
- Ürünler (Play'de etkin): `remove_ads` 59,99 TL, `supporter_pack` 119,99 TL, `winter_pack` 49,99 TL. Satın alma seçeneği kimliği `buy`.
- AdMob: uygulama `ca-app-pub-3269207938446570~1262405262`, geçiş `…/1070833575`, ödüllü `…/8216881763`.

## 1.3.0 (6): Kış Paketi — kapalı testte
Plan: `docs/V1_3_PLAN.md` (Contract A, B ve C 1.3 dolu).
- A (süsler, kış stili, hediye çam, sahiplik, şema 5) + B (4 dilde metinler, `store/release-notes-1.3.0.txt`,
  `store/listing-1.3.0.json`, `store/products-1.3.0.md`) + C (arayüz ve satın alma) `main`'de.
- C, `claude/awesome-galileo-5odyzr` dalından `main`'e alındı: `f7dd907` "[play]" (3 Aralık). QA bitti, engelleyici hata yok.
- Play: versionCode 6 alpha kanalına yüklendi, 4 dilde sürüm notlarıyla (3 Aralık 13:49 UTC, `PLAY UPLOAD OK`).
- `winter_pack` Play Console'da etkin (174 ülke, seçenek `buy`, 49,99 TL; tr/de/ar çevirileri var; ürün simgesi şimdilik uygulama simgesi).
- Mağaza iletişim e-postası destek@demirgamesstudio.com (3 Aralık).
- `v1.3.0` etiketi Tuncay tarafından GitHub'dan elle atıldı (`f7dd907`): https://github.com/ttuncaydemirr-beep/tidynook/releases/tag/v1.3.0
  Not: bu ortamlardan etiket gönderimi engelli (Code 403, sohbet bağlantı kesiliyor); sonraki sürümlerde de etiketi Tuncay elle atacak.
- Kış etkinliği 1 Aralık–15 Ocak. Testçiler 1.3.0'ı alınca kış paketi satın alma akışını gerçek cihazda denemeli.
- İnceleme onaylanınca: telefonda `winter_pack` satın alma + "Satın alımları geri yükle" denemesi (lisans testi, ücretsiz).
- 1.3'ten sonra: odak kuralı gereği yeni özellik yok, sadece hata düzeltme; üretim başvurusu 12 testçi × 14 gün sonra.
- Banner reklam konusu 5 Aralık Cumartesi 17:00'de yeniden değerlendirilecek (şimdilik kural: banner yok).

## 1.3.2 (8): Ayarlara "Puan ver" — kapalı testte (14 Aralık)
- Sebep: Testers Community test raporu (14 Aralık; çökme/hata yok) üç öneri getirdi. Tuncay kararı (14 Aralık):
  "Puan ver" satırı şimdi (odak kuralına tek seferlik istisna), yeni oyuncu rehberi üretimden sonra,
  "telefon temasına uy" zaten var (ThemeMode.system), yapılacak iş yok. Başvuru bu sürümden sonra.
- İçerik: Ayarlarda Destek ile Gizlilik arasında `rateGame` satırı (4 dil) → `InAppReview.openStoreListing()`
  (kota yok; web/testte hiçbir şey yapmaz). 6. bölümden sonraki otomatik puanlama penceresi aynı. Sürüm yazısı 1.3.2.
  Yeni testler (monet_services, widget). Sürüm notu: `store/release-notes-1.3.2.txt`.
- Kontrol: dal CI yeşil (https://github.com/ttuncaydemirr-beep/tidynook/actions/runs/49167127019), tr/ar web önizleme
  (ayarlar), bağımsız denetim (Sonnet): engel yok. Telefonda deneme yapılmadı.
- `main` @ `79f668c` "[play]": https://github.com/ttuncaydemirr-beep/tidynook/actions/runs/49168825825 →
  play-log "versionCode 8 … PLAY UPLOAD OK", 4 dilde notlar, alpha.
- `v1.3.2` etiketi Tuncay tarafından atıldı (14 Aralık). Etiket `00e6096`e bağlandı (yükleme `79f668c`; arada sadece bu DURUM dosyası değişti, kod aynı): https://github.com/ttuncaydemirr-beep/tidynook/releases/tag/v1.3.2
- Yayın e-postası: gerekmiyor.

## Üretim başvurusu (TAMAM — onaylandı, 18 Aralık'ta üretimde)
- Kullanılan cevap taslağı: `docs/URETIM-BASVURUSU.md` (14 Aralık). Testers Community'nin hazır form cevapları gerçeğe uymuyor (yapılmamış değişiklikler, anket, ailenin hiç geçmemesi);
  kullanılmayacak. Cevapları Claude gerçeğe göre yazacak; Tuncay Play Console → Kontrol paneli → "Üretim erişimine başvur"dan girer.
- 14 gün sayacı: 14 Aralık'ta 10. gün (Tuncay) → başlangıç ~5 Aralık, 14. gün 18 Aralık, en erken başvuru 19 Aralık.
  Cevaplar o zaman hazırlanacak (Tuncay kararı). Testçi sayısı henüz kayıtlı değil; 12'nin altına düşmemeli.

## 1.3.1 (7): küçük düzeltme — kapalı testte (13 Aralık)
- Tuncay'ın 10 Aralık'taki tek seferlik izniyle onay/birleştir beklemeden yapıldı. 12 Aralık'taki GitHub 403 engeli 13 Aralık'ta kalktı.
- İçerik: Play'in "restored" bildirdiği ürün (geç gelen geri yükleme cevabı dahil) yeni satın alma sayılmaz → tekrar "Teşekkürler"
  ve sahte satın alma kaydı yok; zaten sahip olunan pakette `restored`. Yeni birim testi. İpucu testlerinde tarih sabitlendi.
  Ayarlardaki sürüm yazısı 4 dilde 1.3.1 (QA'da 1.3.0 kaldığı yakalandı — her sürümde ARB `ver` da güncellenmeli).
  Reklam dosyalarında sadece açıklamalar düzeltildi. Sürüm notu: `store/release-notes-1.3.1.txt`.
- Kontrol: dal CI yeşil (https://github.com/ttuncaydemirr-beep/tidynook/actions/runs/49040833585), tr/ar web önizleme
  (ana ekran + ayarlar), yayın öncesi kontrol (Teknik: ödeme kütüphanesi 0.5.5, targetSdk 36, 16 KB doğrulandı, 199 test geçti),
  bağımsız denetim: engel yok. Telefonda deneme yapılmadı (testçiler alacak).
- `main` @ `595dad8` "[play]": https://github.com/ttuncaydemirr-beep/tidynook/actions/runs/49041734493 →
  play-log "versionCode 7 … PLAY UPLOAD OK", 4 dilde notlar, alpha.
- `v1.3.1` etiketi Tuncay tarafından atıldı (13 Aralık, `595dad8`): https://github.com/ttuncaydemirr-beep/tidynook/releases/tag/v1.3.1
- 10 Aralık: kapalı test geri bildirim e-postası destek@demirgamesstudio.com eklendi; Tuncay'ın kendi hesabı için yeni bir
  Google Grubu kapalı teste eklendi (testers-community grubunun yanında).
- Yayın e-postası: gerekmiyor (ilk yayın değil; 5 güncellemede bir kuralı).

## Reklam denetimi (7 Aralık)
- Google'ın resmî reklam skill'leri `.claude/skills/` altına eklendi ve `main`'e alındı (Tuncay onayı, 7 Aralık). Kaynak notu: `.claude/skills/KAYNAK-google-skills.md`.
- `google-mobile-ads-validate` ile denetim: `docs/REKLAM-DENETIMI-1.3.0.md`. Engelleyici hata yok. Bu denetim Yayın Öncesi Kontrol'ün reklam maddesi yerine geçer.
- Gerçek reklam kimliklerinin depoda olması: **bilinen, planlı; başvurudan sonra** (aşağıdaki listede).
- Geçiş reklamında Tidy Nook'un kendi kuralı geçerli; skill'deki öneri yüzünden değişiklik yok (Tuncay kararı, 7 Aralık).

## Not: AdMob mağaza bağlantısı (19 Aralık 2026, Zarfla sohbetinden, Tuncay isteği)
- AdMob'da Tidy Nook mağazaya bağlı değildi ("Sınırlı reklam sunumu — mağaza ekleyin"); yani üretimden beri reklam geliri büyük ölçüde kısıtlıydı.
- 19 Aralık'ta Tuncay onayıyla bulut tarayıcıdan bağlandı: AdMob uygulaması `ca-app-pub-3269207938446570~1262405262` ↔ Google Play `com.tidynook.game`, uygulama doğrulandı.
- **21 Aralık: AdMob onayı geldi — "Hazır / Reklam sunma etkin"** (bulut tarayıcıyla kontrol edildi). Reklam kısıtı kalktı; 18–20 Aralık reklam rakamları kısıtlı dönemdir.
- (Eski) Durum: AdMob incelemesi sürüyordu ("Hazırlanıyor"), genelde 2–3 gün; o zamana kadar reklam sunumu sınırlı. Sonuç Tuncay'ın e-postasına gelir. app-ads.txt stüdyo sitesinde zaten yayında (aynı yayıncı kimliği).
- Bu sohbetin yapacağı: 21–24 Aralık reklam yapılandırma kontrolünde AdMob onay durumunu "Hazır" olarak teyit et; reklam ölçümünü (gün 1 = 18 Aralık) bu kısıtı hesaba katarak yorumla.

## Üretim sonrası 15 günlük plan (gün 1 = 18 Aralık; GM Yardımcısı önerisi GM-311, GM onayı)
- 18–20 Aralık: başlangıç ölçümü (Play Console/AdMob rakamlarını Tuncay paylaşır; veri azsa "bilinmiyor"), mağaza sayfası teyidi,
  testçi olmayan hesapla temiz kurulum.
- 21–24 Aralık: yeni oyuncu rehberi (ayrı dal) + reklam yapılandırma kontrolü (ayrı dal). 24 Aralık: ilk hafta değerlendirmesi.
- 25–28 Aralık: birleştirme ve kapalı test (alpha) QA. 29 Aralık–1 Ocak: çıkış kararı (yayın zorunlu değil; aday ya da engel kaydı).
- Yayın, birleştirme ve hesap ayarları CEO onayıyla. Yeni çocuk analitiği eklenmez.

## Ölçüm: 21 Aralık (gün 4) — Claude, bulut tarayıcıdan
- Play Console (son 28 gün): cihaz edinme 12, aylık etkin cihaz 23, Play satın alma geliri yok.
- AdMob (son 7 gün): istek 390, eşleşme oranı %90,77, gösterim 2, tahmini kazanç ₺0,17 (Aralık toplamı ₺0,19).
- Yorum: G sınırı reklam bulmayı engellemiyor (eşleşme ~%91). Asıl darboğaz gösterim: 390 isteğe karşılık 2 gösterim, yani
  reklamlar yükleniyor ama oyuncu az ve reklamın çıktığı ana (3 kutuda bir, ilk 3 bölüm hariç; ödüllü isteğe bağlı) az ulaşılıyor.
  Öneri: G kalsın; gelir için önce oyuncu sayısı ve oyunda kalma (yeni oyuncu rehberi, mağaza sayfası) gerekiyor.

## Üretim onayından sonraki ilk güncellemede yapılacaklar
- Yeni oyuncu rehberi (test raporu önerisi, Tuncay kararı 14 Aralık): ilk bölümlerde adım adım, atlanabilir.
- Android vitals → bellek (P90) kontrolü: Tuncay Play Console'da bakar, Claude adımları söyler (R8 ve DEX 13 Aralık'ta temiz).
- Reklam kimliklerini GitHub Secrets'a taşı (stüdyo kararı, 7 Aralık): `ADMOB_APP_ID`, `ADMOB_INTERSTITIAL_ID`, `ADMOB_REWARDED_ID`.
  Derleme bunları Secrets'tan alır; `lib/monet/ads_config.dart`, `android/app/src/main/res/values/ads.xml` ve bu dosyadaki
  ("Yayında / testte" → AdMob satırı) ile `docs/REKLAM-DENETIMI-1.3.0.md` içindeki gerçek kimlikler silinir; eski açıklama satırları düzeltilir. Ayrıntı: `docs/REKLAM-DENETIMI-1.3.0.md`.

## Altyapı
- Derleme sadece GitHub Actions'ta (Flutter 3.47.9, kimse yerelde derleyemez). `pubspec.lock` sabit, CI `--enforce-lockfile` kullanır.
- Başarısız CI günlükleri: `https://github.com/ttuncaydemirr-beep/tidynook/releases/download/ci-logs-<dal>/<analyze|test|build-aab|pub-get>.txt`
- Dal derlemeleri: `build-<dal>` sürümü (web.zip, app-release.aab); `main` → `latest-build`.
- İmza: depodaki şifreli `android/signing/upload.enc` + `SIGNING_PASSPHRASE` gizli değeri.
- Play'e otomatik yükleme: `main`'e mesajında `[play]` olan commit → imzalı AAB kapalı teste + sürüm notları + incelemeye.
  `[play-check]` sadece bağlantıyı dener. Günlük: https://github.com/ttuncaydemirr-beep/tidynook/releases/download/play-log/play.txt
  Hizmet hesabı: `play-yukleme@demir-games-play.iam.gserviceaccount.com` (gizli değer `PLAY_SERVICE_ACCOUNT_JSON`).
- Web önizlemesi yerel QA: web.zip'i indir, `flutter_bootstrap.js` içinde `_flutter.loader.load({` →
  `_flutter.loader.load({config:{canvasKitBaseUrl:'/canvaskit/'},`, python http.server, Playwright (swiftshader).
  `?winter=1` kış etkinliğini açar (sadece web).

## Açık konular
- Bir testçinin gelen kutusu dolu, mailler gitmiyor (kişisel e-posta bu açık depodan kaldırıldı, 19 Aralık; geçmişte duruyor, geçmiş temizliği CEO onayı ister).
- Bazı widget testleri tarih bağımlıydı; 1 Aralık'ta bonus kartı testleri sabit tarihe bağlandı. Yeni testlerde `appNow`'u sabitleyin.
- Eski dallar (`v11-a/b/c/d/m`, `v12-a/b/c`, `destek-eposta`, `release-1.0.0-webview`) tamamen `main`'de, silinmeyi bekliyor (Tuncay onayı gerekli).
  `v13-a`, `v13-b`, `v13-eposta`, `claude/awesome-galileo-5odyzr`, `claude/charming-goodall-iitrl5` de artık `main`'de / bu dalda; onlar da silinebilir.
  `v1.3.0` etiketine dokunulmayacak. Eski `build-*` ve `ci-logs-*` sürümleri de temizlenebilir. `v13-sohbet-131` dalı da `main`'de, silinebilir.
