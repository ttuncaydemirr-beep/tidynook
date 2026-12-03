// 1.3 Winter Cozy Pack: the offer card, the "Cozy Pack" pill and the free
// winter gift reveal. Calm by design: the offer is never a pop-up that opens by
// itself; it opens from the pill on the winter event card or the secondary line
// on the 7th winter box's win card (at most once a day as a card, see
// Progress.canOfferWinterPack), and the shop row in settings is always there.
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tidy_nook/game/content.dart';
import 'package:tidy_nook/l10n/gen/app_localizations.dart';
import 'package:tidy_nook/monet/billing.dart' show Billing;

import 'controller.dart';
import 'theme.dart';
import 'widgets.dart';

/// Placements for the winter_pack_offer_shown event.
const String kWinterPackEventCard = 'event_card';
const String kWinterPackSnowmanWin = 'snowman_win';
const String kWinterPackShop = 'shop';

/// Name of style [v] of a piece: "Style 1..3", or "Winter style" for the
/// Winter Cozy Pack style.
String styleLabel(AppLocalizations t, int v) =>
    v == winterStyle ? t.styleWinter : t.styleN(v + 1);

/// Small snowflake for the "Cozy Pack" pill.
String snowflakeSvg(Color c) =>
    '<svg width="24" height="24" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg" fill="none" '
    'stroke="${hexOf(c)}" stroke-width="2.2" stroke-linecap="round">'
    '<path d="M12 3v18M4.2 7.5l15.6 9M4.2 16.5l15.6-9"/>'
    '<path d="M9.5 4.5 12 7l2.5-2.5M9.5 19.5 12 17l2.5 2.5"/></svg>';

/// The "Cozy Pack" pill on the winter event card (only for non-owners).
class WinterPackPill extends StatelessWidget {
  const WinterPackPill({super.key, required this.controller});

  final GameController controller;

  @override
  Widget build(BuildContext context) {
    final c = TidyColors.of(context);
    final t = AppLocalizations.of(context);
    return PillButton(
      label: t.winterPackPill,
      semanticLabel: '${t.winterPackName}. ${t.winterPackPill}',
      kind: PillKind.secondary,
      small: true,
      icon: svgIcon(snowflakeSvg(c.fg), size: 16),
      onTap: () {
        controller.sounds.play('pick');
        showWinterPackOffer(context, controller,
            placement: kWinterPackEventCard);
      },
    );
  }
}

/// Opens the Winter Cozy Pack offer card. The player opened it (pill, win card
/// line), so it always opens; it is recorded as today's card offer and logged
/// with [placement] unless [logged] (already logged when the line appeared).
Future<void> showWinterPackOffer(
  BuildContext context,
  GameController controller, {
  required String placement,
  bool logged = false,
}) {
  if (!logged) {
    controller.winterPackOfferShown(placement);
  }
  final c = TidyColors.of(context);
  return showDialog<void>(
    context: context,
    barrierColor: c.scrim,
    builder: (ctx) => ListenableBuilder(
      listenable: controller,
      builder: (ctx, _) => _WinterPackDialog(controller: controller),
    ),
  );
}

class _WinterPackDialog extends StatelessWidget {
  const _WinterPackDialog({required this.controller});

  final GameController controller;

  @override
  Widget build(BuildContext context) {
    final c = TidyColors.of(context);
    final t = AppLocalizations.of(context);
    final billing = controller.services.billing;
    final owned = controller.progress.winterPackOwned ||
        billing.owns(Billing.winterPackId);
    final price = billing.priceOf(Billing.winterPackId);
    final buyLabel =
        price != null && price.isNotEmpty ? t.buyFor(price) : t.buy;
    final features = <String>[
      t.winterPackFeature1,
      t.winterPackFeature2,
      t.winterPackFeature3,
    ];
    return Dialog(
      backgroundColor: c.surface,
      surfaceTintColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: c.line),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 380),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 14, 18, 14),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Semantics(
                header: true,
                child: Text(
                  t.winterPackName,
                  textAlign: TextAlign.center,
                  style: tx(21, w: 800, color: c.fg, height: 1.15),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                t.winterPackBlurb,
                textAlign: TextAlign.center,
                style: tx(14, color: c.muted, height: 1.3),
              ),
              const SizedBox(height: 10),
              Semantics(
                label: t.winterPackPreviewTitle,
                image: true,
                child: Container(
                  decoration: BoxDecoration(
                    color: c.bg,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: c.line, width: 1.5),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: SizedBox(
                    height: 132,
                    child: ExcludeSemantics(
                      child: SvgPicture.string(winterPackPreviewSvg(),
                          fit: BoxFit.contain),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              for (final f in features)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Container(
                        width: 20,
                        height: 20,
                        margin: const EdgeInsets.only(top: 1),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                            color: c.mint, shape: BoxShape.circle),
                        child: ExcludeSemantics(
                            child: svgIcon(checkSvg(c.mintInk), size: 12)),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(f,
                            style: tx(14, color: c.fg, height: 1.3)),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 2),
              Text(
                t.winterPackNote,
                textAlign: TextAlign.center,
                style: tx(13, color: c.muted, height: 1.3),
              ),
              const SizedBox(height: 10),
              Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 8,
                runSpacing: 8,
                children: <Widget>[
                  PillButton(
                    label: owned ? t.close : t.noThanks,
                    kind: PillKind.secondary,
                    onTap: () => Navigator.of(context).pop(),
                  ),
                  if (owned)
                    Semantics(
                      label: '${t.winterPackName}. ${t.owned}',
                      excludeSemantics: true,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(minHeight: 48),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Container(
                              width: 22,
                              height: 22,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                  color: c.mint, shape: BoxShape.circle),
                              child: svgIcon(checkSvg(c.mintInk), size: 14),
                            ),
                            const SizedBox(width: 6),
                            Text(t.owned,
                                style: tx(15, w: 700, color: c.fg)),
                          ],
                        ),
                      ),
                    )
                  else
                    PillButton(
                      label: buyLabel,
                      semanticLabel: '${t.winterPackName}. $buyLabel',
                      onTap: () {
                        Navigator.of(context).pop();
                        controller.buyWinterPack();
                      },
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The free winter gift reveal (once; Progress.markWinterGiftShown after it).
Future<void> showWinterGiftReveal(BuildContext context) {
  final c = TidyColors.of(context);
  final t = AppLocalizations.of(context);
  return showDialog<void>(
    context: context,
    barrierColor: c.scrim,
    builder: (ctx) => Dialog(
      backgroundColor: c.surface,
      surfaceTintColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: c.line),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 360),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(22, 20, 22, 18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Center(
                child: Semantics(
                  label: t.winterGiftName,
                  image: true,
                  child: Container(
                    width: 96,
                    height: 96,
                    decoration: BoxDecoration(
                      color: c.bg,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: c.line, width: 1.5),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: ExcludeSemantics(
                      child: SvgPicture.string(winterGiftPreviewSvg(),
                          fit: BoxFit.cover),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Semantics(
                header: true,
                child: Text(
                  t.winterGiftTitle,
                  textAlign: TextAlign.center,
                  style: tx(21, w: 800, color: c.fg, height: 1.2),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                t.winterGiftText,
                textAlign: TextAlign.center,
                style: tx(15, color: c.fg, height: 1.35),
              ),
              const SizedBox(height: 16),
              Center(
                child: PillButton(
                  label: t.chestThanks,
                  minWidth: 140,
                  onTap: () => Navigator.of(ctx).pop(),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
