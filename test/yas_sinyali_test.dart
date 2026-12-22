// Ortak yaş sinyali parçası (packages/dgs_yas_sinyali). Uygulamada henüz çağrılmıyor.
import 'package:dgs_yas_sinyali/dgs_yas_sinyali.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const kanal = MethodChannel('dgs/yas_sinyali');
  final cagrilar = <String>[];

  void taklit(Map<String, Object?> yanit) {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(kanal, (c) async {
      cagrilar.add(c.method);
      final y = yanit[c.method];
      if (y is Exception) throw y;
      return y;
    });
  }

  setUp(() {
    cagrilar.clear();
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
  });
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  test('kapalıyken Google\'a hiç çağrı yapılmaz', () async {
    taklit({'zorunluMu': true});
    expect((await YasSinyali(etkin: false).sor()).durum, YasDurumu.kapali);
    expect(cagrilar, isEmpty);
  });

  test('zorunlu değilse yaş istenmez', () async {
    taklit({'zorunluMu': false});
    final s = await YasSinyali(etkin: true).sor();
    expect(s, const YasSonucu(YasDurumu.zorunluDegil));
    expect(cagrilar, ['zorunluMu']);
  });

  test('paylaşılmazsa ya da doğrulama gerekiyorsa aralık okunmaz, yaş bilinmez', () async {
    for (final (yanit, durum) in [
      ('paylasilmadi', YasDurumu.paylasilmadi),
      ('dogrulama_gerekli', YasDurumu.dogrulamaGerekli),
      ('bilinmiyor', YasDurumu.hata),
    ]) {
      cagrilar.clear();
      taklit({'zorunluMu': true, 'erisim': yanit});
      final s = await YasSinyali(etkin: true).sor();
      expect(s, YasSonucu(durum));
      expect(s.kucukOlduguBiliniyor, isFalse);
      expect(cagrilar, ['zorunluMu', 'erisim']);
    }
  });

  test('paylaşılırsa yaş grubu döner', () async {
    taklit({'zorunluMu': true, 'erisim': 'paylasildi', 'aralik': {'alt': 13, 'ust': 15}});
    final s = await YasSinyali(etkin: true).sor();
    expect(s, const YasSonucu(YasDurumu.paylasildi, YasGrubu.yas13_15));
    expect(s.kucukOlduguBiliniyor, isTrue);
  });

  test('Play hatası uygulamaya hata fırlatmaz', () async {
    taklit({'zorunluMu': PlatformException(code: 'play_hatasi')});
    expect((await YasSinyali(etkin: true).sor()).durum, YasDurumu.hata);
  });

  test('aynı anda gelen çağrılar tek sorgu yapar', () async {
    taklit({'zorunluMu': false});
    final y = YasSinyali(etkin: true);
    await Future.wait([y.sor(), y.sor()]);
    expect(cagrilar, ['zorunluMu']);
  });

  test('yaş sınırları; bilinmeyen yaş yetişkin sayılmaz', () {
    expect(yasGrubu(0, 12), YasGrubu.yas12veAlti);
    expect(yasGrubu(12, 13), YasGrubu.yas12veAlti);
    expect(yasGrubu(13, 15), YasGrubu.yas13_15);
    expect(yasGrubu(16, 17), YasGrubu.yas16_17);
    expect(yasGrubu(18, null), YasGrubu.yetiskin);
    expect(yasGrubu(null, null), YasGrubu.bilinmiyor);
    expect(yasGrubu(15, 13), YasGrubu.bilinmiyor);
  });

  test('yaş grubu metne (günlüğe) yazılmaz', () {
    const s = YasSonucu(YasDurumu.paylasildi, YasGrubu.yas12veAlti);
    expect(s.toString(), isNot(contains('yas12')));
  });
}
