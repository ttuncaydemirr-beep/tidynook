# Reklam denetimi — Tidy Nook 1.3.0 (6)

- Tarih: 7 Aralık 2026. Yapan: Claude Code, `google-mobile-ads-validate` skill'i (google/skills 7507b18, sürüm 1.1.2).
- Denetlenen kod: `main` @ `cdcb9b2` (1.3.0+6, `google_mobile_ads` 9.2.0, yalnız Android).
- Bu denetim, üretim başvurusundan önceki Yayın Öncesi Kontrol'ün **reklam maddesi** yerine geçer (Tuncay kararı, 7 Aralık 2026).
- Not: skill Kotlin/iOS/Unity için yazılmış; maddeler Flutter karşılıklarına uyarlanarak uygulandı.

## Skill'in beş maddesi

| Madde | Sonuç | Bulgu | Sonraki adım |
| :--- | :---: | :--- | :--- |
| Uygulama kimliği (App ID) test değil, biçim doğru | Geçti | Yayın derlemesi: `android/app/src/main/res/values/ads.xml` gerçek kimlik (`ca-app-pub-3269207938446570~1262405262`). Hata ayıklama derlemesi: `src/debug/.../ads.xml` Google'ın Android test kimliği. İkisi derleme türüyle ayrılmış, biçim doğru. | Yok. |
| Reklam birimleri test değil, biçim doğru | Uyarı | Yayın derlemesi gerçek birimleri kullanıyor (geçiş `…/1070833575`, ödüllü `…/8216881763`). Google test birimleri de kaynakta duruyor, yalnız hata ayıklama derlemesinde kullanılıyor (`kReleaseMode`). Skill bu durumu kuraldan ötürü "uyarı" sayar. | Bilinçli tasarım (kendi reklamına tıklamamak için); değişiklik gerekmez. |
| Google SKAdNetwork kimlikleri | Uygulanmaz | iOS sürümü yok. | — |
| Aracılık (mediation) bağdaştırıcı uyumu | Uygulanmaz | Aracılık bağdaştırıcısı yok. | — |
| Reklam ön yükleme (preload API) | Uygulanmaz | GMA'nın yeni ön yükleme API'si kullanılmıyor. Kendi yöntemi: biçim başına bir reklam, artan bekleme ile yeniden deneme (`lib/monet/ads.dart`). | — |

## Tidy Nook kuralına göre ek bulgular

1. **Gerçek reklam kimlikleri depoda yazılı (kurala aykırı) — bilinen, planlı; başvurudan sonra.** Yeni kural: "gerçek reklam kimlikleri depoya yazılmaz, yalnız GitHub Secrets'ta durur."
   Depo herkese açık. Gerçek kimlikler şu dosyalarda: `lib/monet/ads_config.dart`, `android/app/src/main/res/values/ads.xml`, `docs/00-DURUM.md`.
   Risk düşük: bu kimlikler şifre değildir, yayımlanan her uygulama paketinin içinde zaten okunabilir. Ama kurala aykırı.
   Karar (Tuncay, 7 Aralık): stüdyo kararı gereği üretim onayından sonraki ilk güncellemede yapılacak. Plan: Arrowtile'daki gibi `ADMOB_APP_ID`, `ADMOB_INTERSTITIAL_ID`, `ADMOB_REWARDED_ID`
   GitHub Secrets'a; derleme bunları `--dart-define` ve Gradle ile alır; depodaki gerçek kimlikler silinir.
   Eski commit'lerde kalırlar; geçmişi yeniden yazmak önerilmez (kimlikler zaten herkese açık uygulamada).
2. **Eski açıklama satırları yanlış** (aynı işte düzelir). `ads_config.dart` ve `ads.xml` başındaki notlar hâlâ "henüz test kimliği" diyor; gerçek kimlik var. Düzeltme 1 ile birlikte düzelir.
3. **Geçiş reklamı:** skill "doğal geçiş noktalarında göster" diyor; Tidy Nook'un kendi kuralı geçerli, değişiklik yok (Tuncay kararı, 7 Aralık).
4. **Ürün kuralları uyumlu.** Banner birimi yok; ödüllü reklam yalnız oyuncu isteyince; reklam içerik sınırı "T" (13+ ile uyumlu); onay (UMP) gelmeden reklam istenmiyor.

## Sonuç
Engelleyici hata yok. Skill maddeleri: 1 geçti, 1 uyarı (bilinçli), 3 uygulanmaz.
Planlı iş: gerçek kimlikleri GitHub Secrets'a taşımak — bilinen, planlı; başvurudan sonra (üretim onayından sonraki ilk güncelleme).
Üretim başvurusu için reklam maddesi: **UYGUN**.
