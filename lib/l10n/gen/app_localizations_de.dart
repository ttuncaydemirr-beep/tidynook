// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Tidy Nook';

  @override
  String get daily => 'Tagesbox';

  @override
  String get dailyReady => 'Deine heutige Box wartet';

  @override
  String get dailyDone => 'Erledigt · Morgen gibt es eine neue';

  @override
  String get open => 'Öffnen';

  @override
  String streak(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Tage in Folge',
      one: '1 Tag in Folge',
    );
    return '$_temp0';
  }

  @override
  String get dailyWin => 'Tagesbox geschafft!';

  @override
  String nextReward(String item, int a, int b) {
    return 'Nächste Belohnung: $item · $a/$b';
  }

  @override
  String newFriend(String item) {
    return 'Neu in deinem Zuhause: $item';
  }

  @override
  String get allRewards => 'Du hast alle Belohnungen gesammelt';

  @override
  String dailyTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Insgesamt $n Tagesboxen',
      one: 'Insgesamt 1 Tagesbox',
    );
    return '$_temp0';
  }

  @override
  String get level => 'Level';

  @override
  String get hint => 'Tipp';

  @override
  String get next => 'Nächstes Level';

  @override
  String get sound => 'Ton';

  @override
  String get home => 'Zuhause';

  @override
  String get seeHouse => 'Zum Haus';

  @override
  String get tut => 'Zieh jedes Teil an seinen Platz';

  @override
  String get note => 'Kein Zeitlimit · Kein Verlieren';

  @override
  String get sub => 'Wieder ein Karton ausgepackt';

  @override
  String get newItem => 'Neu für dein Zuhause';

  @override
  String get hEye => 'Dein neues Zuhause';

  @override
  String hTitle(int d, int n) {
    return '$d/$n Kartons ausgepackt';
  }

  @override
  String get hAll => 'Fertig eingerichtet. Willkommen!';

  @override
  String cont(int n) {
    return 'Weiter · Level $n';
  }

  @override
  String get again => 'Nochmal spielen';

  @override
  String get support => 'Support';

  @override
  String get settings => 'Einstellungen';

  @override
  String get language => 'Sprache';

  @override
  String get soundLbl => 'Soundeffekte';

  @override
  String get reset => 'Fortschritt zurücksetzen';

  @override
  String get resetBtn => 'Zurücksetzen';

  @override
  String get resetQ =>
      'Alle Level und dein Zuhause beginnen von vorn. Bist du sicher?';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get copy => 'Kopieren';

  @override
  String get copied => 'Kopiert';

  @override
  String get close => 'Schließen';

  @override
  String get tapOpen => 'Zum Öffnen tippen';

  @override
  String get style => 'Wähle einen Stil';

  @override
  String styleN(int n) {
    return 'Stil $n';
  }

  @override
  String get houseTip => 'Tippe auf Möbel, um die Farbe zu ändern';

  @override
  String roomDone(String room) {
    return '$room fertig!';
  }

  @override
  String get ver => 'Version 1.3.0';

  @override
  String get levelName0 => 'Eierkarton';

  @override
  String get levelName1 => 'Federmäppchen';

  @override
  String get levelName2 => 'Sockenschublade';

  @override
  String get levelName3 => 'Besteckschublade';

  @override
  String get levelName4 => 'Bücherregal';

  @override
  String get levelName5 => 'Schminktasche';

  @override
  String get levelName6 => 'Gewürzregal';

  @override
  String get levelName7 => 'Kühlschranktür';

  @override
  String get levelName8 => 'Werkzeugkasten';

  @override
  String get levelName9 => 'Urlaubskoffer';

  @override
  String get levelName10 => 'Badezimmerschrank';

  @override
  String get levelName11 => 'Handtuchregal';

  @override
  String get levelName12 => 'Spielzeugkiste';

  @override
  String get levelName13 => 'Schuhregal';

  @override
  String get levelName14 => 'Schulranzen';

  @override
  String get levelName15 => 'Schmuckkästchen';

  @override
  String get levelName16 => 'Malkasten';

  @override
  String get levelName17 => 'Kleiderschrank';

  @override
  String get levelName18 => 'Nähkästchen';

  @override
  String get levelName19 => 'Wollkorb';

  @override
  String get levelName20 => 'Knopfdose';

  @override
  String get levelName21 => 'Schallplattenkiste';

  @override
  String get levelName22 => 'Teedose';

  @override
  String get levelName23 => 'Schreibtisch-Organizer';

  @override
  String get levelName24 => 'Picknickkorb';

  @override
  String get levelName25 => 'Grillschale';

  @override
  String get levelName26 => 'Strandtasche';

  @override
  String get levelName27 => 'Samenkiste';

  @override
  String get levelName28 => 'Pflanztisch';

  @override
  String get levelName29 => 'Obstkiste';

  @override
  String get decorName0 => 'Topfpflanze';

  @override
  String get decorName1 => 'Stehlampe';

  @override
  String get decorName2 => 'Teppich';

  @override
  String get decorName3 => 'Wanduhr';

  @override
  String get decorName4 => 'Gemälde';

  @override
  String get decorName5 => 'Bett';

  @override
  String get decorName6 => 'Hängelampe';

  @override
  String get decorName7 => 'Küchentisch';

  @override
  String get decorName8 => 'Sessel';

  @override
  String get decorName9 => 'Fenster mit Vorhang';

  @override
  String get decorName10 => 'Badewanne';

  @override
  String get decorName11 => 'Spiegel';

  @override
  String get decorName12 => 'Spielzelt';

  @override
  String get decorName13 => 'Pouf';

  @override
  String get decorName14 => 'Kinderbett';

  @override
  String get decorName15 => 'Standspiegel';

  @override
  String get decorName16 => 'Sternengirlande';

  @override
  String get decorName17 => 'Kleiderständer';

  @override
  String get decorName18 => 'Nähtisch';

  @override
  String get decorName19 => 'Schaukelstuhl';

  @override
  String get decorName20 => 'Staffelei';

  @override
  String get decorName21 => 'Plattenspieler';

  @override
  String get decorName22 => 'Sitzsack';

  @override
  String get decorName23 => 'Bücherschrank';

  @override
  String get decorName24 => 'Gartentisch';

  @override
  String get decorName25 => 'Lichterkette';

  @override
  String get decorName26 => 'Hängematte';

  @override
  String get decorName27 => 'Hochbeet';

  @override
  String get decorName28 => 'Vogelhaus';

  @override
  String get decorName29 => 'Apfelbaum';

  @override
  String get roomName0 => 'Küche';

  @override
  String get roomName1 => 'Arbeitszimmer';

  @override
  String get roomName2 => 'Schlafzimmer';

  @override
  String get roomName3 => 'Badezimmer';

  @override
  String get roomName4 => 'Kinderzimmer';

  @override
  String get roomName5 => 'Ankleidezimmer';

  @override
  String get roomName6 => 'Dachatelier';

  @override
  String get roomName7 => 'Leseecke';

  @override
  String get roomName8 => 'Terrasse';

  @override
  String get roomName9 => 'Garten';

  @override
  String get winTitle0 => 'Blitzblank!';

  @override
  String get winTitle1 => 'Schön ordentlich!';

  @override
  String get winTitle2 => 'Alles an seinem Platz!';

  @override
  String get petName0 => 'Katze';

  @override
  String get petName1 => 'Goldfischglas';

  @override
  String get petName2 => 'Blumengarten';

  @override
  String get petName3 => 'Häschen';

  @override
  String get petName4 => 'Singvogel';

  @override
  String get petName5 => 'Welpe';

  @override
  String get dailyTheme0 => 'Überraschungsbox';

  @override
  String get dailyTheme1 => 'Schatztruhe';

  @override
  String get dailyTheme2 => 'Krimskramskiste';

  @override
  String get dailyTheme3 => 'Kramschublade';

  @override
  String get dailyTheme4 => 'Bastelkiste';

  @override
  String get bonusTitle => 'Bonusboxen';

  @override
  String get bonusLocked =>
      'Schließe 12 Level ab, um Bonusboxen freizuschalten';

  @override
  String bonusBoxN(int n) {
    return 'Bonusbox $n';
  }

  @override
  String bonusProgress(int a, int b) {
    return '$a/$b bis zum neuen Stil';
  }

  @override
  String get bonusPlay => 'Spielen';

  @override
  String newStyleFor(String item) {
    return 'Neuer Stil: $item!';
  }

  @override
  String get mysteryTip => 'Geheimbox: Nur die Umrisse sind zu sehen';

  @override
  String get surpriseTitle => 'Überraschungsbox';

  @override
  String get surpriseText =>
      'Sieh dir eine kurze Werbung an und schalte einen dritten Stil für dieses Stück frei.';

  @override
  String get surpriseGot => 'Dritter Stil freigeschaltet!';

  @override
  String get watchAd => 'Werbung ansehen';

  @override
  String get noThanks => 'Nein danke';

  @override
  String get adNotReady =>
      'Gerade ist keine Werbung verfügbar. Versuch es später noch einmal.';

  @override
  String get streakSaveTitle => 'Serie retten';

  @override
  String streakSaveText(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          'Du hast einen Tag verpasst. Sieh dir eine kurze Werbung an, um deine $n-Tage-Serie zu behalten.',
      one:
          'Du hast einen Tag verpasst. Sieh dir eine kurze Werbung an, um deine Serie von 1 Tag zu behalten.',
    );
    return '$_temp0';
  }

  @override
  String get streakSaved => 'Serie gerettet!';

  @override
  String get shop => 'Shop';

  @override
  String get removeAds => 'Werbung entfernen';

  @override
  String get removeAdsText =>
      'Einmaliger Kauf. Keine Werbung zwischen den Leveln und unbegrenzte Tipps.';

  @override
  String get supporterPack => 'Unterstützer-Paket';

  @override
  String get supporterText =>
      'Keine Werbung, unbegrenzte Tipps, ein dritter Stil für jedes Stück und ein Welpe für dein Zuhause.';

  @override
  String get restorePurchases => 'Käufe wiederherstellen';

  @override
  String get purchaseThanks => 'Danke für deine Unterstützung!';

  @override
  String get purchasePending => 'Dein Kauf ist noch in Bearbeitung.';

  @override
  String get purchaseFailed => 'Der Kauf ist nicht zustande gekommen.';

  @override
  String get purchasesRestored => 'Käufe wiederhergestellt.';

  @override
  String get owned => 'Gekauft';

  @override
  String get buy => 'Kaufen';

  @override
  String buyFor(String price) {
    return 'Für $price kaufen';
  }

  @override
  String get privacyChoices => 'Datenschutzoptionen';

  @override
  String get vibration => 'Vibration';

  @override
  String get reminder => 'Tägliche Erinnerung';

  @override
  String get reminderText => 'Erinnere mich um 19 Uhr an die Tagesbox';

  @override
  String get reminderAsk =>
      'Möchtest du eine Erinnerung, wenn eine neue Tagesbox bereit ist?';

  @override
  String get reminderYes => 'Erinnere mich';

  @override
  String get notifTitle => 'Deine Tagesbox ist bereit';

  @override
  String get notifBody => 'Eine neue Box wartet darauf, aufgeräumt zu werden.';

  @override
  String hintsLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Noch $n kostenlose Tipps heute',
      one: 'Noch 1 kostenloser Tipp heute',
      zero: 'Heute keine kostenlosen Tipps mehr',
    );
    return '$_temp0';
  }

  @override
  String get hintAdText =>
      'Heute gibt es keine kostenlosen Tipps mehr. Möchtest du für einen weiteren Tipp eine kurze Werbung ansehen?';

  @override
  String get hintsUnlimited => 'Unbegrenzte Tipps';

  @override
  String get adLabel => 'Werbung';

  @override
  String get levelName30 => 'Wäschekorb';

  @override
  String get levelName31 => 'Bügelset';

  @override
  String get levelName32 => 'Klammerbeutel';

  @override
  String get levelName33 => 'Putzkorb';

  @override
  String get levelName34 => 'Wäscheschrank';

  @override
  String get levelName35 => 'Kerzenbox';

  @override
  String get levelName36 => 'Spieleabend';

  @override
  String get levelName37 => 'Laternenregal';

  @override
  String get levelName38 => 'Vogelfutter-Set';

  @override
  String get levelName39 => 'Sterngucker-Box';

  @override
  String get levelName40 => 'Anzuchtschale';

  @override
  String get levelName41 => 'Kräuterkiste';

  @override
  String get levelName42 => 'Pilzkorb';

  @override
  String get levelName43 => 'Blumenkiste';

  @override
  String get levelName44 => 'Erntekorb';

  @override
  String get decorName30 => 'Waschmaschine';

  @override
  String get decorName31 => 'Bügelbrett';

  @override
  String get decorName32 => 'Wäscheständer';

  @override
  String get decorName33 => 'Putzregal';

  @override
  String get decorName34 => 'Wäscheleine';

  @override
  String get decorName35 => 'Hängelaterne';

  @override
  String get decorName36 => 'Bistro-Set';

  @override
  String get decorName37 => 'Zimmerpalme';

  @override
  String get decorName38 => 'Futterhäuschen';

  @override
  String get decorName39 => 'Teleskop';

  @override
  String get decorName40 => 'Anzuchtregal';

  @override
  String get decorName41 => 'Kräutertopf';

  @override
  String get decorName42 => 'Schubkarre';

  @override
  String get decorName43 => 'Blumeneimer';

  @override
  String get decorName44 => 'Hängefarn';

  @override
  String get roomName10 => 'Waschküche';

  @override
  String get roomName11 => 'Balkon';

  @override
  String get roomName12 => 'Gewächshaus';

  @override
  String get winterLevelName0 => 'Handschuhkorb';

  @override
  String get winterLevelName1 => 'Baumschmuck-Box';

  @override
  String get winterLevelName2 => 'Plätzchendose';

  @override
  String get winterLevelName3 => 'Kakaotablett';

  @override
  String get winterLevelName4 => 'Geschenkpapier-Box';

  @override
  String get winterLevelName5 => 'Zapfenkorb';

  @override
  String get winterLevelName6 => 'Schneekugel-Regal';

  @override
  String get chestDecorName0 => 'Gartenzwerg';

  @override
  String get chestDecorName1 => 'Vogeltränke';

  @override
  String get chestDecorName2 => 'Blumenkasten';

  @override
  String get chestDecorName3 => 'Laternenpfahl';

  @override
  String get chapter3 => 'Kapitel 3';

  @override
  String get drawerTip => 'Schublade: erst außen füllen, dann geht sie auf';

  @override
  String drawerLeft(int n) {
    return 'Noch $n bis zum Öffnen';
  }

  @override
  String get tasksTitle => 'Tagesaufgaben';

  @override
  String get tasksSubtitle => 'Drei kleine Dinge für heute';

  @override
  String tasksProgress(int a, int b) {
    return 'Heute $a/$b geschafft';
  }

  @override
  String get taskLabelDone => 'Erledigt';

  @override
  String taskTextBoxes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Schließe $n Boxen ab',
      one: 'Schließe 1 Box ab',
    );
    return '$_temp0';
  }

  @override
  String get taskTextNewLevel => 'Schließe ein neues Level ab';

  @override
  String get taskTextDaily => 'Schließe die Tagesbox ab';

  @override
  String get taskTextBonus => 'Schließe eine Bonusbox ab';

  @override
  String get taskTextStyle => 'Ändere einen Stil in deinem Zuhause';

  @override
  String get taskTextHint => 'Nutze einen Tipp';

  @override
  String get taskTextMystery => 'Schließe eine Geheimbox ab';

  @override
  String get taskTextReplay => 'Spiele ein geschafftes Level noch einmal';

  @override
  String get taskTextDrawer => 'Schließe eine Box mit Schublade ab';

  @override
  String get taskTextWinter => 'Schließe eine Winterbox ab';

  @override
  String taskProgress(int a, int b) {
    return '$a/$b';
  }

  @override
  String get taskReward => '+1 Tipp';

  @override
  String get taskDone => 'Aufgabe geschafft! +1 Tipp';

  @override
  String get tasksAllDone => 'Alle Aufgaben erledigt. Bis morgen!';

  @override
  String get taskDoubleTitle => 'Verdopple deinen Tipp';

  @override
  String get taskDoubleText =>
      'Sieh dir eine kurze Werbung an und erhalte einen weiteren Tipp für diese Aufgabe.';

  @override
  String get taskDoubled => 'Tipp verdoppelt!';

  @override
  String get chestTitle => 'Aufgabentruhe';

  @override
  String chestProgress(int a, int b) {
    return '$a/$b Tage';
  }

  @override
  String get chestHint =>
      'Schließe an einem Tag alle drei Aufgaben ab, um eine Stufe zu füllen.';

  @override
  String get chestReady => 'Deine Aufgabentruhe ist voll!';

  @override
  String get chestOpen => 'Öffnen';

  @override
  String chestGotDecor(String item) {
    return 'Neue Deko: $item!';
  }

  @override
  String chestGotHints(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Tipps für dich!',
      one: '1 Tipp für dich!',
    );
    return '$_temp0';
  }

  @override
  String get winterTitle => 'Winterboxen';

  @override
  String get winterCardText => '7 Winterboxen';

  @override
  String get winterUntil => 'Bis zum 15. Januar verfügbar';

  @override
  String get winterReward =>
      'Schließe alle 7 ab und bekomme einen Schneemann für deinen Garten';

  @override
  String get winterTip => 'Winterbox: ein kleines Geschenk zur Jahreszeit';

  @override
  String winterProgress(int a, int b) {
    return '$a/$b geschafft';
  }

  @override
  String winterDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Noch $n Tage',
      one: 'Noch 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get winterAllDone => 'Alle Winterboxen geschafft!';

  @override
  String get winterBack => 'Im nächsten Winter wieder da';

  @override
  String get snowmanName => 'Schneemann';

  @override
  String get snowmanGot => 'Ein Schneemann für deinen Garten!';

  @override
  String get taskClaim => 'Abholen';

  @override
  String get taskClaimed => 'Tipp erhalten';

  @override
  String get taskFinished => 'Aufgabe geschafft!';

  @override
  String get taskDoubleOffer => '+1 Tipp für Werbung';

  @override
  String get chestThanks => 'Wie schön!';

  @override
  String get privacy => 'Datenschutzerklärung';

  @override
  String get privacyText =>
      'Gültig ab: 15. November 2026\nEntwickler: Demir Games Studio (Einzelentwickler, Türkei)\n\nTidy Nook hat keine Konten und fragt nie nach deinem Namen, deiner E-Mail-Adresse oder Kontaktdaten. Das Spiel speichert deinen Fortschritt auf deinem eigenen Gerät. Werbung, Käufe und optionale Nutzungsstatistiken laufen über Google-Dienste, siehe unten.\n\nWerbung\n\nDas Spiel zeigt Werbung über Google AdMob: ab und zu eine kurze Vollbild-Anzeige, wenn du eine fertige Box verlässt (nie während eines Levels und nicht in den ersten Leveln), sowie optionale Anzeigen, die du für eine Belohnung selbst wählst (Überraschungsbox, Serie retten oder ein weiterer Tipp). Um Anzeigen auszuspielen und zu messen, kann AdMob die Werbe-ID deines Geräts, den ungefähren Standort (aus deiner IP-Adresse abgeleitet), Geräte- und App-Informationen und deine Interaktion mit Anzeigen verwenden. Wir erhalten diese Daten nicht und können dich daraus nicht identifizieren.\n\nWo das Gesetz es verlangt (zum Beispiel im EWR und im Vereinigten Königreich), fragen wir beim Start der App mit dem Einwilligungsformular von Google (UMP) nach deiner Einwilligung. Du kannst deine Wahl jederzeit unter Einstellungen > Datenschutzoptionen ändern (diese Zeile erscheint nur dort, wo sie nötig ist). Außerdem kannst du deine Werbe-ID in den Android-Einstellungen zurücksetzen oder löschen. Der einmalige Kauf \"Werbung entfernen\" entfernt die Werbung zwischen den Leveln und macht die Tipps unbegrenzt.\n\nKäufe\n\nKäufe werden vollständig über Google Play abgewickelt. Deine Karten- oder Zahlungsdaten sehen oder speichern wir nie. Die App erfährt nur, ob ein Kauf aktiv ist, damit sie ihn auf deinem Gerät freischalten kann. \"Käufe wiederherstellen\" in den Einstellungen holt ihn nach einer Neuinstallation zurück.\n\nNutzungsstatistiken und Absturzberichte\n\nUm Fehler zu beheben und Level zu verbessern, kann das Spiel anonyme Nutzungsereignisse (zum Beispiel, dass ein Level begonnen oder beendet wurde) und Absturzberichte an Google Firebase (Analytics und Crashlytics) senden. Sie können eine zufällige App-Instanz-ID, dein Gerätemodell, deine Android-Version und die technischen Details eines Absturzes enthalten. Dein Name und deine E-Mail-Adresse gehören nicht dazu.\n\nBenachrichtigungen\n\nDie optionale tägliche Erinnerung wird auf deinem Gerät geplant. Sie nutzt keinen Server, und nichts davon wird an uns gesendet. Du kannst sie unter Einstellungen > Tägliche Erinnerung oder in den Android-Einstellungen ausschalten.\n\nInternet\n\nDas Spiel funktioniert offline. Es verbindet sich nur mit dem Internet, um Werbung zu laden, Käufe zu prüfen und die oben beschriebenen Statistiken zu senden.\n\nWas auf deinem Gerät bleibt\n\nDein Spielfortschritt wird auf deinem eigenen Gerät gespeichert: abgeschlossene Level, Bonusboxen, gewählte und freigeschaltete Möbelstile, deine Tagesbox-Serie, deine Käufe sowie Sprach-, Ton-, Vibrations- und Erinnerungseinstellungen. Wir erhalten das nicht.\n\n• Unter Einstellungen > Fortschritt zurücksetzen kannst du alles löschen.\n• Beim Deinstallieren der App wird alles gelöscht.\n• Ist die Google-Sicherung auf deinem Telefon aktiv, kann Android diese Daten in deinem Google-Konto sichern. Diese Sicherung verwaltet Google; wir haben keinen Zugriff darauf.\n\nWeitergabe\n\nWir verkaufen deine Daten nicht. Beteiligt sind nur Google-Dienste, die die App nutzt: AdMob (Werbung), Google Play (Käufe und Einwilligung) und Firebase (Statistiken und Absturzberichte). Für die Daten, die sie verarbeiten, gelten ihre eigenen Datenschutzerklärungen.\n\nKinder\n\nTidy Nook ist für ein allgemeines Publikum gemacht und richtet sich nicht an Kinder unter 13 Jahren. Wir erheben wissentlich keine personenbezogenen Daten von Kindern.\n\nÄnderungen\n\nÄndert sich diese Erklärung, wird die neue Fassung mit neuem Gültigkeitsdatum veröffentlicht.\n\nKontakt\n\nFragen an: destek@demirgamesstudio.com';

  @override
  String get winterDecorName0 => 'Tannengirlande';

  @override
  String get winterDecorName1 => 'Stechpalmenkranz';

  @override
  String get winterDecorName2 => 'Warme Dachlichter';

  @override
  String get winterDecorName3 => 'Holzschlitten';

  @override
  String get winterDecorName4 => 'Papiersternlaterne';

  @override
  String get winterGiftName => 'Kleiner Tannenbaum';

  @override
  String get winterGiftTitle => 'Ein Wintergeschenk für dich!';

  @override
  String get winterGiftText =>
      'Danke fürs Spielen der Winterboxen. Neben deinem Gewächshaus steht jetzt ein kleiner Tannenbaum, der dir für immer gehört.';

  @override
  String get winterGiftGot => 'Ein kleiner Tannenbaum für deinen Garten!';

  @override
  String get styleWinter => 'Winterstil';

  @override
  String get winterPackName => 'Gemütliches Winter-Paket';

  @override
  String get winterPackBlurb =>
      'Mach dein Haus gemütlich für den Winter. Für immer deins, das ganze Jahr.';

  @override
  String get winterPackFeature1 => '5 Winterdekos für dein Haus';

  @override
  String get winterPackFeature2 => 'Ein Winterstil für 6 Möbelstücke';

  @override
  String get winterPackFeature3 => 'Einmaliger Kauf, für immer behalten';

  @override
  String get winterPackNote => 'Werbung und Tipps bleiben, wie sie sind.';

  @override
  String get winterPackShopText =>
      '5 Winterdekos und ein Winterstil für 6 Stücke.';

  @override
  String get winterPackPill => 'Winter-Paket';

  @override
  String get winterPackSnowmanLine =>
      'Mach es noch gemütlicher mit dem Gemütlichen Winter-Paket';

  @override
  String get winterPackThanks => 'Dein Haus ist bereit für den Winter!';

  @override
  String get winterPackPreviewTitle => 'Das steckt drin';
}
