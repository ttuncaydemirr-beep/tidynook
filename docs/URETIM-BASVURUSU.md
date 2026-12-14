# Tidy Nook: üretim erişimi başvuru cevapları (taslak, 14 Aralık 2026)

Play Console → Kontrol paneli → "Üretim erişimine başvur". Cevaplar İngilizce (Google incelemecileri için).
Hepsi gerçek kayıtlara dayanır (docs/00-DURUM.md). Testers Community'nin hazır cevapları KULLANILMAZ.
Tuncay kontrol etsin: 3. sorudaki aile/arkadaş cümlesi gerçeği yansıtıyor mu (değilse sil).
Başvurmadan önce: testçi sayısı ≥ 12 ve 14 gün dolu mu kontrol et; 1.3.2 (8) incelemeden geçmiş olmalı.

## 1. How did you recruit users for your closed test?
Two groups. First, my family, friends and people close to me, whom I asked personally to install the game
and play it regularly. Second, because I am a solo developer and my own circle is small, I also used a paid
testing service (Testers Community), whose testers played the game on many different devices and Android
versions and sent me a written feedback report.

## 2. How easy was it to recruit testers for your app?
Seçim: Neither easy nor difficult (orta). Not: aile/yakın çevre yetmedi, ücretli grup eklendi.

## 3. Describe the engagement you received from testers during your closed test
The paid testing service tested the game on a range of devices and SDK versions, went through all of its
functions and reported no crashes or functional bugs, with three improvement suggestions. Family and friends
played the levels, the daily box and the winter event and told me their impressions directly. During the test
I shipped two updates (1.3.1 and 1.3.2), so testers also received and played new versions.

## 4. Provide a summary of the feedback that you received from testers. Include how you collected the feedback.
Feedback came from a written test report from the testing service, from messages from family and friends,
and through the feedback e-mail shown on the closed-test page (destek@demirgamesstudio.com). The report found
no crashes or bugs and suggested three things: a "rate the app" option in Settings, a guided walkthrough for
new players, and following the phone's light/dark theme. The game already follows the system theme
automatically, so that point needed no change.

## 5. Who is the intended audience for your app?
Adults and teens (13+) who like calm, casual puzzle games: people who want a short, relaxing game with no
timers, no fail state and no pressure. The game is available in Turkish, English, German and Arabic.

## 6. Describe how your app provides value to the users.
Tidy Nook is a cozy organizing puzzle: players put everyday items back in their place in drawers, shelves and
boxes, and decorate a small house as they progress. There are no timers, no lives and no locked levels, it
works offline, and every level can be finished at the player's own pace. It is meant as a short, calming break.

## 7. How many installs do you expect your app to have in your first year?
Seçim: 0 – 10K (gerçekçi; yeni, reklam bütçesi olmayan tek kişilik geliştirici).

## 8. What changes did you make to your app based on what you learned during your closed test?
- 1.3.2: added a "Rate Tidy Nook" option in Settings (in all four languages), as suggested in the testers' report.
- 1.3.1: fixed a purchase issue: restoring a purchase, or opening a pack the player already owned, wrongly
  showed a "Thank you for your purchase" message. Now it is treated as a restore.
- Planned next: a short, skippable walkthrough for new players, also suggested by testers.

## 9. How did you decide that your app is ready for production?
The testing service reported no crashes or functional bugs across many devices, the issues we found during the
test were fixed and shipped to testers, and every build passes our automated tests and a pre-release checklist
(ads, purchases, privacy policy, store listing in four languages). The core game, the purchases and restoring
purchases all work as intended.

## 10. What did you do differently this time?
(Bu alan genelde ilk başvuruda çıkmaz. Çıkarsa:) This is our first production application for this app.
