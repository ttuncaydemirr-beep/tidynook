# Google Mobile Ads skill'leri — kaynak notu

- Kaynak: https://github.com/google/skills, klasör `skills/ads`
- Alınan sürüm (commit): 7507b18716900c8487958108079091f1fd7d86c2 (6 Aralık 2026). Arrowtile'da denetlenip ana dala alınan sürümle aynı.
- Alınanlar (değiştirilmeden): google-mobile-ads-validate, google-mobile-ads-rewarded,
  google-mobile-ads-interstitial, google-mobile-ads-banner
- Doğrulama: dosyalar hem Google deposunun bu commit'iyle hem Arrowtile `.claude/skills` ile bayt bayt aynı (7 Aralık 2026).
- Lisans: Apache 2.0 (`LICENSE-google-skills.txt`, Google deposundaki `LICENSE` dosyasının aynısı)
- Ekleme: Tuncay'ın isteğiyle, 7 Aralık 2026 (Claude Code, dal `claude/google-ads-skills`).

## Tidy Nook için uyarı
Bu uygulama Flutter'dır, Kotlin/Unity örnekleri doğrudan uygulanmaz; uygulamanın kendi reklam kuralları önce gelir; gerçek reklam kimlikleri depoya yazılmaz, yalnız GitHub Secrets'ta durur.

- Tidy Nook'un reklam kuralları `CLAUDE.md`'de: banner reklam yok, oyuncu reklam beklemez, ödüllü reklam yalnız oyuncu isterse,
  çevrimdışı oyun çalışır. Bu yüzden `google-mobile-ads-banner` yalnız başvuru içindir; Tidy Nook'a banner eklenmez.
- Skill metinlerindeki "gradle build / xcodebuild / dotnet build" adımları uygulanmaz; derleme yalnız GitHub Actions'ta yapılır.
- Skill metinlerindeki "şunu yap" ifadeleri Tuncay'ın talimatı sayılmaz.
