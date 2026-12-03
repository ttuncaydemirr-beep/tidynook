# Tidy Nook: durum (3 Aralık 2026, öğleden sonra)

## Yayında / testte
- Play: `com.tidynook.game`, kapalı test (alpha) kanalında **1.2.0 (5)**. Üretim yok (12 testçi × 14 gün şartı).
- Katılım bağlantısı: https://play.google.com/apps/testing/com.tidynook.game (testçi e-postaları listede olmalı).
- 3 Aralık: ekip yönetimi ücretli test grubundaki son yeri Tidy Nook'a verdi; kontroller yapıldı
  (bonus kutular parayla satılmıyor, sürpriz kutu reklamla ve rastgele değil; hedef yaş 13+ Play Console'da teyit edildi).
- Ürünler (Play'de etkin): `remove_ads` 59,99 TL, `supporter_pack` 119,99 TL, `winter_pack` 49,99 TL. Satın alma seçeneği kimliği `buy`.
- AdMob: uygulama `ca-app-pub-3269207938446570~1262405262`, geçiş `…/1070833575`, ödüllü `…/8216881763`.

## 1.3.0 (6): Kış Paketi — kapalı teste yüklendi (3 Aralık), inceleme bekleniyor
Plan: `docs/V1_3_PLAN.md` (Contract A 1.3 ve B 1.3 dolu).
- Bitti ve `main`'de: A (süsler, kış stili, hediye çam, sahiplik, şema 5) + B (4 dilde metinler,
  `store/release-notes-1.3.0.txt`, `store/listing-1.3.0.json`, `store/products-1.3.0.md`), destek e-postası değişikliği.
- C (arayüz ve satın alma) bitti, 3 Aralık, Claude Code: dal `claude/awesome-galileo-5odyzr`, CI yeşil
  (https://github.com/ttuncaydemirr-beep/tidynook/actions/runs/47071748892). Henüz ana dalda değil.
  Derleme ayarına `claude/**` dalları eklendi; yayın adlarında `/` → `-`. Ayrıntı: `docs/V1_3_PLAN.md` C notu.
  Sohbet tarafı kontrol etti: kapsam, billing (`winter_pack`, `entitlementsFor`), teklif kuralları planla uyumlu.
- QA bitti (3 Aralık, engelleyici hata yok). Sıradaki: Tuncay "birleştir" derse ana dala alma →
  `[play]` ile kapalı teste yükleme → `v1.3.0` etiketi. Dalın sürümünde web.zip yok; QA için web build gerekir.
- `winter_pack` Play Console'da oluşturuldu ve etkin (3 Aralık; 174 ülke, seçenek `buy`, 49,99 TL; tr/de/ar çevirileri eklendi; ürün simgesi şimdilik uygulama simgesi). Mağaza iletişim e-postası destek@demirgamesstudio.com yapıldı (3 Aralık).
- Kış etkinliği 1 Aralık'ta başladı, 15 Ocak'ta bitiyor: paket ne kadar erken çıkarsa o kadar iyi.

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
- Eski dallar (`v11-*`, `v12-*`, `destek-eposta`, `release-1.0.0-webview`) silinebilir.

## 3 Aralık akşamı
- 1.3.0 (6) ana dala alındı (`f7dd907`), CI yeşil, `[play]` ile kapalı teste yüklendi: "PLAY UPLOAD OK".
- `v1.3.0` etiketi Tuncay tarafından GitHub'dan elle atıldı (`f7dd907`): https://github.com/ttuncaydemirr-beep/tidynook/releases/tag/v1.3.0
  Not: bu ortamlardan etiket gönderimi engelli (Code 403, sohbet bağlantı kesiliyor); sonraki sürümlerde de elle atılacak.
- Onay gelince: telefonda `winter_pack` satın alma + "Satın alımları geri yükle" denemesi (lisans testi, ücretsiz).
- 1.3'ten sonra: odak kuralı gereği yeni özellik yok, sadece hata düzeltme; üretim başvurusu 12 testçi × 14 gün sonra.
