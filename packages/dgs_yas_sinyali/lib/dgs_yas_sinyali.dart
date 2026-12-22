/// Demir Games Studio ortak yaş sinyali parçası (GM-938, GM-944, GM-946).
///
/// Kurallar:
///  * Varsayılan KAPALI: [YasSinyali.etkin] false iken Google'a hiçbir çağrı yapılmaz.
///  * Sinyal yalnız Google "bu kullanıcıda paylaşım zorunlu" derse istenir.
///  * Bilinmeyen yaş yetişkin SAYILMAZ; [YasGrubu.bilinmiyor] olarak döner.
///  * Sonuç reklam SDK'sına, analitiğe veya çökme raporuna AKTARILMAZ; diske yazılmaz.
library;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

enum YasGrubu { yas12veAlti, yas13_15, yas16_17, yetiskin, bilinmiyor }

enum YasDurumu {
  kapali,
  zorunluDegil,
  paylasildi,
  paylasilmadi,
  dogrulamaGerekli,
  hata,
}

@immutable
class YasSonucu {
  const YasSonucu(this.durum, [this.grup = YasGrubu.bilinmiyor]);

  final YasDurumu durum;
  final YasGrubu grup;

  /// Yalnız yaşı 18'den küçük olduğu BİLİNEN kullanıcı.
  bool get kucukOlduguBiliniyor =>
      grup != YasGrubu.bilinmiyor && grup != YasGrubu.yetiskin;

  @override
  bool operator ==(Object other) =>
      other is YasSonucu && other.durum == durum && other.grup == grup;

  @override
  int get hashCode => Object.hash(durum, grup);

  @override
  String toString() => 'YasSonucu(${durum.name})'; // yaş grubu bilerek yazılmaz
}

/// Google'ın [alt, ust] aralığını gruba çevirir. Aralık bir grubun sınırını aşıyorsa
/// en küçük yaş esas alınır.
YasGrubu yasGrubu(int? alt, int? ust) {
  if (alt == null || alt < 0 || (ust != null && ust < alt)) return YasGrubu.bilinmiyor;
  if (alt >= 18) return YasGrubu.yetiskin;
  if (alt >= 16) return YasGrubu.yas16_17;
  if (alt >= 13) return YasGrubu.yas13_15;
  return YasGrubu.yas12veAlti;
}

class YasSinyali {
  YasSinyali({required this.etkin, @visibleForTesting MethodChannel? kanal})
      : _kanal = kanal ?? const MethodChannel('dgs/yas_sinyali');

  /// CEO ve avukat onayına kadar uygulamalarda false kalır.
  final bool etkin;
  final MethodChannel _kanal;
  Future<YasSonucu>? _suren;

  /// Uygulama açılışında bir kez çağrılır. Aynı anda gelen çağrılar tek sorguyu paylaşır.
  /// Hiçbir zaman hata fırlatmaz; açılışı engellememesi için beklemeden de çağrılabilir.
  Future<YasSonucu> sor() {
    if (!etkin || kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      return Future.value(const YasSonucu(YasDurumu.kapali));
    }
    return _suren ??= _sor().whenComplete(() => _suren = null);
  }

  Future<YasSonucu> _sor() async {
    try {
      final zorunlu = await _kanal
          .invokeMethod<bool>('zorunluMu')
          .timeout(const Duration(seconds: 15));
      if (zorunlu != true) return const YasSonucu(YasDurumu.zorunluDegil);

      // Play kendi ekranını gösterebilir; bu yüzden süre sınırı yok.
      switch (await _kanal.invokeMethod<String>('erisim')) {
        case 'paylasildi':
          break;
        case 'paylasilmadi':
          return const YasSonucu(YasDurumu.paylasilmadi);
        case 'dogrulama_gerekli':
          return const YasSonucu(YasDurumu.dogrulamaGerekli);
        default:
          return const YasSonucu(YasDurumu.hata);
      }

      final m = await _kanal
          .invokeMapMethod<String, Object?>('aralik')
          .timeout(const Duration(seconds: 15));
      return YasSonucu(
        YasDurumu.paylasildi,
        yasGrubu(m?['alt'] as int?, m?['ust'] as int?),
      );
    } catch (_) {
      return const YasSonucu(YasDurumu.hata);
    }
  }
}
