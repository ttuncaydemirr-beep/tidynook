# Tidy Nook: durum (3 Aralık 2026, akşam)

## Yayında / testte
- Play: `com.tidynook.game`, kapalı test (alpha) kanalında **1.3.0 (6)**. Üretim yok (12 testçi × 14 gün şartı).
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

## Reklam denetimi (7 Aralık)
- Google'ın resmî reklam skill'leri `.claude/skills/` altına eklendi (dal `claude/google-ads-skills`, ana dala alınmadı). Kaynak notu: `.claude/skills/KAYNAK-google-skills.md`.
- `google-mobile-ads-validate` ile denetim: `docs/REKLAM-DENETIMI-1.3.0.md`. Engelleyici hata yok. Bu denetim Yayın Öncesi Kontrol'ün reklam maddesi yerine geçer.
- Açık iş (Tuncay onayı bekliyor): gerçek reklam kimliklerini depodan çıkarıp GitHub Secrets'a taşımak.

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
- meryem.castamo@gmail.com: gelen kutusu dolu, mailler gitmiyor.
- Bazı widget testleri tarih bağımlıydı; 1 Aralık'ta bonus kartı testleri sabit tarihe bağlandı. Yeni testlerde `appNow`'u sabitleyin.
- Eski dallar (`v11-a/b/c/d/m`, `v12-a/b/c`, `destek-eposta`, `release-1.0.0-webview`) tamamen `main`'de, silinmeyi bekliyor (Tuncay onayı gerekli).
  `v13-a`, `v13-b`, `v13-eposta`, `claude/awesome-galileo-5odyzr`, `claude/charming-goodall-iitrl5` de artık `main`'de / bu dalda; onlar da silinebilir.
  `v1.3.0` etiketine dokunulmayacak. Eski `build-*` ve `ci-logs-*` sürümleri de temizlenebilir.
