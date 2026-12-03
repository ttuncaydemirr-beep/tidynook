import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tidy_nook/game/content.dart';
import 'package:tidy_nook/l10n/gen/app_localizations.dart';
import 'package:tidy_nook/l10n/l10n_ext.dart';
import 'package:tidy_nook/monet/ad_rules.dart' show kPlacementStreakSave;
import 'package:tidy_nook/monet/billing.dart';

import 'clock.dart';
import 'controller.dart';
import 'effects.dart';
import 'rewarded.dart';
import 'tasks_sheet.dart';
import 'theme.dart';
import 'widgets.dart';
import 'winter_pack_ui.dart';

const double _burstMs = 950;

class HouseScreen extends StatefulWidget {
  const HouseScreen({super.key, required this.controller});

  final GameController controller;

  @override
  State<HouseScreen> createState() => _HouseScreenState();
}

class _HouseScreenState extends State<HouseScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _burst;
  late final HouseEvents _events;
  final math.Random _rng = math.Random();
  final ScrollController _scroll = ScrollController();
  final GlobalKey _focusKey = GlobalKey();
  List<SparkGroup> _groups = <SparkGroup>[];
  bool _inited = false;
  String? _toast;
  Timer? _toastTimer;
  Timer? _askTimer;
  StreamSubscription<PurchaseEvent>? _purchaseSub;

  /// House-space area to scroll to when the screen opens (the newest piece).
  Rect? _focus;

  @override
  void initState() {
    super.initState();
    _burst = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 950),
    );
    _events = widget.controller.takeHouseEvents();
    try {
      _purchaseSub =
          widget.controller.services.billing.events.listen(_onPurchase);
    } catch (_) {}
  }

  /// The Winter Cozy Pack was bought: sparkles on its 5 decorations (the
  /// thank-you message itself comes from the app root / settings sheet).
  void _onPurchase(PurchaseEvent e) {
    if (!mounted ||
        e.kind != PurchaseEventKind.success ||
        e.productId != Billing.winterPackId) {
      return;
    }
    final reduce = MediaQuery.disableAnimationsOf(context);
    setState(() {
      _focus = winterDecorBounds(2);
      if (!reduce) {
        _startBurst(<Offset>[
          for (var d = 0; d < winterDecorCount; d++) winterDecorSpot(d),
        ]);
      }
    });
    widget.controller.sounds.play('deco');
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToFocus());
  }

  /// The free winter gift reveal (once), then sparkles at the little fir tree.
  Future<void> _revealGift() async {
    if (!mounted) {
      return;
    }
    final p = widget.controller.progress;
    if (!p.winterGiftToReveal) {
      return;
    }
    widget.controller.sounds.play('room');
    await showWinterGiftReveal(context);
    p.markWinterGiftShown();
    if (!mounted) {
      return;
    }
    _celebrate(winterGiftSpot, winterGiftRect);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_inited) {
      return;
    }
    _inited = true;
    final reduce = MediaQuery.disableAnimationsOf(context);
    final t = AppLocalizations.of(context);
    final ev = _events;
    final spots = <Offset>[];
    if (ev.decor >= 0) {
      spots.add(decorHitRect(ev.decor).center);
      _focus = decorHitRect(ev.decor);
    }
    if (ev.pet >= 0) {
      final ps = petSpots(ev.pet);
      spots.addAll(ps);
      if (_focus == null && ps.isNotEmpty) {
        _focus = Rect.fromCenter(center: ps.first, width: 60, height: 60);
      }
    }
    if (ev.snowman) {
      spots.add(snowmanSpot);
      _focus ??= Rect.fromCenter(center: snowmanSpot, width: 70, height: 90);
    }
    if (ev.chestDecor >= 0) {
      final cs = chestDecorSpot(ev.chestDecor);
      spots.add(cs);
      _focus ??= Rect.fromCenter(center: cs, width: 60, height: 60);
    }
    if (spots.isNotEmpty && !reduce) {
      _startBurst(spots);
      widget.controller.sounds.play('deco');
    }
    if (_focus != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToFocus());
    }
    if (ev.toastRoom >= 0) {
      _setToast(t.roomDone(t.roomName(ev.toastRoom)));
      widget.controller.sounds.play('room');
    } else if (ev.snowman) {
      _setToast(t.snowmanGot);
    } else if (ev.tasksDone > 0) {
      _setToast(t.taskFinished);
    }
    final gift = widget.controller.progress.winterGiftToReveal;
    if (gift || ev.askReminder) {
      // the gift reveal first, then (if due) the one-time reminder question
      _askTimer = Timer(const Duration(milliseconds: 900), () async {
        if (gift) {
          await _revealGift();
        }
        if (ev.askReminder) {
          await _askReminder();
        }
      });
    }
  }

  @override
  void dispose() {
    _toastTimer?.cancel();
    _askTimer?.cancel();
    unawaited(_purchaseSub?.cancel());
    _scroll.dispose();
    _burst.dispose();
    super.dispose();
  }

  /// The calm mint message at the top of the house (2.8 s).
  void _setToast(String text) {
    _toast = text;
    _toastTimer?.cancel();
    _toastTimer = Timer(const Duration(milliseconds: 2800), () {
      if (mounted) {
        setState(() => _toast = null);
      }
    });
  }

  /// Sparkles at [spot] (house space) and scrolls there, e.g. after the task
  /// chest gave a piece.
  void _celebrate(Offset spot, Rect focus) {
    final reduce = MediaQuery.disableAnimationsOf(context);
    setState(() {
      _focus = focus;
      if (!reduce) {
        _startBurst(<Offset>[spot]);
      }
    });
    widget.controller.sounds.play('deco');
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToFocus());
  }

  void _openTasks() {
    final ctl = widget.controller;
    ctl.sounds.play('pick');
    unawaited(showTasksSheet(context, ctl, onReward: (r) {
      if (!mounted) {
        return;
      }
      switch (r.kind) {
        case ChestRewardKind.style:
          _celebrate(decorHitRect(r.value).center, decorHitRect(r.value));
        case ChestRewardKind.decor:
          final cs = chestDecorSpot(r.value);
          _celebrate(cs, Rect.fromCenter(center: cs, width: 60, height: 60));
        case ChestRewardKind.hints:
          break;
      }
    }));
  }

  void _scrollToFocus() {
    if (!mounted) {
      return;
    }
    final ctx = _focusKey.currentContext;
    if (ctx == null) {
      return;
    }
    final reduce = MediaQuery.disableAnimationsOf(context);
    unawaited(Scrollable.ensureVisible(
      ctx,
      alignment: 0.5,
      duration: reduce ? Duration.zero : const Duration(milliseconds: 450),
      curve: Curves.easeInOut,
    ));
  }

  /// Asked once, after the first daily box win.
  Future<void> _askReminder() async {
    if (!mounted) {
      return;
    }
    final ctl = widget.controller;
    final p = ctl.progress;
    if (p.reminderAsked) {
      return;
    }
    final t = AppLocalizations.of(context);
    p.setReminderAsked(true);
    final yes = await askChoice(
      context,
      text: t.reminderAsk,
      yes: t.reminderYes,
      no: t.noThanks,
      iconSvg: dailyBoxSvg,
    );
    if (!yes) {
      return;
    }
    var ok = false;
    try {
      ok = await ctl.services.reminder.requestAndEnable(
        title: t.notifTitle,
        body: t.notifBody,
        dailyDoneToday: true,
        channelName: t.reminder,
      );
    } catch (_) {
      ok = false;
    }
    p.setReminderOn(ok);
  }

  void _startBurst(List<Offset> spots) {
    _groups = <SparkGroup>[
      for (final s in spots)
        SparkGroup.create(_rng, s, 250,
            duration: 700, count: 9, minDist: 16, maxDist: 34),
    ];
    _burst.forward(from: 0);
  }

  /// Tapping furniture cycles through its available styles.
  void _tapDecor(int i) {
    final ctl = widget.controller;
    ctl.progress.setStyle(i, ctl.nextStyle(i));
    final reduce = MediaQuery.disableAnimationsOf(context);
    if (!reduce) {
      ctl.sounds.play('deco');
      setState(() => _startBurst(<Offset>[decorHitRect(i).center]));
    } else {
      ctl.sounds.play('toggle');
    }
    // "change a style" task
    if (ctl.takeTaskToasts() > 0) {
      final t = AppLocalizations.of(context);
      setState(() => _setToast(t.taskFinished));
    }
  }

  Widget _roomLabel(int ri, AppLocalizations t, Set<int> done) {
    final lv = levelsOfRoom(ri);
    final n = lv.where(done.contains).length;
    final center = roomLabelCenter(ri) - houseOrigin;
    return Positioned(
      left: center.dx - 70,
      top: center.dy - 10,
      width: 140,
      height: 20,
      child: IgnorePointer(
        child: ExcludeSemantics(
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 1),
                decoration: BoxDecoration(
                  // >= 4.5:1 for the white text even over a white wall
                  color: const Color.fromRGBO(0, 0, 0, .62),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '${t.roomName(ri)}${sepOf(context)}$n/${lv.length}',
                  maxLines: 1,
                  textAlign: TextAlign.center,
                  style: tx(roomLabelFontSize, w: 700, color: Colors.white),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = TidyColors.of(context);
    final t = AppLocalizations.of(context);
    final ctl = widget.controller;
    final p = ctl.progress;
    final n = levels.length;
    final d = p.done.length;
    final nx = p.nextOpen;
    final hw = houseSize.width;
    final hh = houseSize.height;

    final svg = houseSvg(
      done: p.done,
      styles: <int, int>{for (final i in p.done) i: p.styleOf(i)},
      dailyTotal: p.daily.total,
      roomNames: t.roomNames,
      houseLine: c.houseLineCss,
      puppy: p.supporter,
      extended: true,
      snow: snowOnHouse(appNow()),
      snowman: p.snowman,
      chestDecors: p.chestDecors,
      winterPack: p.winterPackOwned,
      winterGift: p.winterGift,
    );

    final taps = <Widget>[];
    for (var ri = 0; ri < rooms.length; ri++) {
      for (final i in levelsOfRoom(ri)) {
        if (!p.done.contains(i)) {
          continue;
        }
        final r = decorHitRect(i).shift(-houseOrigin);
        taps.add(Positioned.fromRect(
          rect: r,
          child: Semantics(
            button: true,
            label: '${t.decorName(i)}. ${styleLabel(t, p.styleOf(i))}',
            excludeSemantics: true,
            onTap: () => _tapDecor(i),
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => _tapDecor(i),
              child: const SizedBox.expand(),
            ),
          ),
        ));
      }
    }

    final focus = _focus;
    final houseStage = Semantics(
      label: t.hEye,
      container: true,
      child: AspectRatio(
        aspectRatio: hw / hh,
        child: FittedBox(
          fit: BoxFit.contain,
          child: SizedBox(
            width: hw,
            height: hh,
            child: Stack(
              children: <Widget>[
                Positioned.fill(
                  child: ExcludeSemantics(
                    child: SvgPicture.string(svg, width: hw, height: hh),
                  ),
                ),
                if (focus != null)
                  Positioned.fromRect(
                    rect: focus.shift(-houseOrigin),
                    child: IgnorePointer(child: SizedBox(key: _focusKey)),
                  ),
                ...taps,
                for (var ri = 0; ri < rooms.length; ri++)
                  _roomLabel(ri, t, p.done),
                Positioned.fill(
                  child: IgnorePointer(
                    child: AnimatedBuilder(
                      animation: _burst,
                      builder: (context, _) => CustomPaint(
                        painter: SparkPainter(
                          _groups,
                          _burst.value * _burstMs,
                          origin: houseOrigin,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    final scroll = SingleChildScrollView(
      controller: _scroll,
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          if (d > 0) ...<Widget>[
            _CardGrid(cards: <Widget>[
              _DailyCard(controller: ctl),
              _TasksCard(controller: ctl, onOpen: _openTasks),
              if (p.winterAvailable(appNow())) _WinterCard(controller: ctl),
              _BonusCard(controller: ctl),
            ]),
            _StreakSave(controller: ctl),
            const SizedBox(height: 8),
          ],
          houseStage,
        ],
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        TitleBlock(
          eyebrow: t.hEye,
          title: d >= n ? t.hAll : t.hTitle(d, n),
        ),
        const SizedBox(height: 6),
        Expanded(
          child: Stack(
            children: <Widget>[
              Positioned.fill(child: scroll),
              if (_toast != null)
                Positioned(
                  top: 4,
                  left: 0,
                  right: 0,
                  child: IgnorePointer(
                    child: Center(
                      child: PopIn(
                        milliseconds: 400,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 18, vertical: 8),
                          decoration: BoxDecoration(
                            color: c.mint,
                            borderRadius: BorderRadius.circular(999),
                            boxShadow: const <BoxShadow>[
                              BoxShadow(
                                color: Color.fromRGBO(40, 25, 15, .18),
                                blurRadius: 20,
                                offset: Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              svgIcon(checkSvg(c.mintInk), size: 16),
                              const SizedBox(width: 6),
                              Flexible(
                                child: Text(
                                  _toast!,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: tx(15, w: 800, color: c.mintInk),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Center(
          child: PillButton(
            label: nx < 0 ? t.again : t.cont(nx + 1),
            minWidth: 220,
            onTap: () {
              ctl.sounds.play('pick');
              ctl.playNext();
            },
          ),
        ),
        if (d > 0) ...<Widget>[
          const SizedBox(height: 6),
          NoteText(t.houseTip),
        ],
      ],
    );
  }
}

/// Compact card shared by the daily box, tasks, winter and bonus boxes (two
/// per row, so most of the house stays visible at 360 x 640).
class _CardFrame extends StatelessWidget {
  const _CardFrame({
    required this.semanticsLabel,
    required this.onTap,
    required this.icon,
    required this.title,
    required this.sub,
    this.action,
    this.mark,
    this.footer,
  });

  /// Extra tappable widget under the card's text (own semantics), e.g. the
  /// "Cozy Pack" pill on the winter card.
  final Widget? footer;

  final String semanticsLabel;
  final VoidCallback? onTap;
  final Widget icon;
  final String title;
  final String sub;

  /// Short call to action (Open, Play, Claim) shown as a small accent pill.
  final String? action;

  /// Small icon before [sub] (a check when done, a lock when locked).
  final Widget? mark;

  @override
  Widget build(BuildContext context) {
    final c = TidyColors.of(context);
    final main = Semantics(
      button: onTap != null,
      enabled: onTap != null,
      label: semanticsLabel,
      excludeSemantics: true,
      onTap: onTap,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 56),
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(8, 7, 8, 7),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  SizedBox(
                    width: 32,
                    height: 32,
                    child: FittedBox(child: icon),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Text(
                          title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: tx(14, w: 700, color: c.fg, height: 1.15),
                        ),
                        const SizedBox(height: 2),
                        Wrap(
                          spacing: 5,
                          runSpacing: 2,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: <Widget>[
                            if (action != null)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 9, vertical: 1),
                                decoration: BoxDecoration(
                                  color: c.accent,
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  action!,
                                  style: tx(12.5,
                                      w: 700, color: c.accentInk, height: 1.3),
                                ),
                              ),
                            ?mark,
                            Text(
                              sub,
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              style: tx(12, color: c.muted, height: 1.25),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    final f = footer;
    return Material(
      color: c.surface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: c.line, width: 1.5),
      ),
      child: f == null
          ? main
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                main,
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(8, 0, 8, 6),
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: f,
                  ),
                ),
              ],
            ),
    );
  }
}

/// The house cards, two per row (a last odd card takes the whole row).
class _CardGrid extends StatelessWidget {
  const _CardGrid({required this.cards});

  final List<Widget> cards;

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (var i = 0; i < cards.length; i += 2) {
      if (rows.isNotEmpty) {
        rows.add(const SizedBox(height: 6));
      }
      if (i + 1 < cards.length) {
        rows.add(IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Expanded(child: cards[i]),
              const SizedBox(width: 6),
              Expanded(child: cards[i + 1]),
            ],
          ),
        ));
      } else {
        rows.add(cards[i]);
      }
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: rows,
    );
  }
}

class _DailyCard extends StatelessWidget {
  const _DailyCard({required this.controller});

  final GameController controller;

  @override
  Widget build(BuildContext context) {
    final c = TidyColors.of(context);
    final t = AppLocalizations.of(context);
    final p = controller.progress;
    final now = appNow();
    final done = p.dailyDoneToday(now);
    final st = p.liveStreak(now);
    final sub = done
        ? (st > 1 ? t.streak(st) : t.dailyDone)
        : (st > 0 ? t.streak(st) : t.dailyReady);

    return _CardFrame(
      semanticsLabel: '${t.daily}. ${done ? t.dailyDone : t.open}. $sub',
      onTap: done ? null : _open,
      icon: SvgPicture.string(dailyBoxSvg, width: 40, height: 40),
      title: t.daily,
      sub: sub,
      action: done ? null : t.open,
      mark: done ? _check(c) : null,
    );
  }

  void _open() {
    controller.sounds.play('pick');
    controller.startDaily();
  }
}

/// "Keep your streak": only when exactly one day was missed (rewarded, optional).
class _StreakSave extends StatefulWidget {
  const _StreakSave({required this.controller});

  final GameController controller;

  @override
  State<_StreakSave> createState() => _StreakSaveState();
}

class _StreakSaveState extends State<_StreakSave> {
  bool _busy = false;

  Future<void> _offer() async {
    final ctl = widget.controller;
    final p = ctl.progress;
    final n = p.streakAtRisk(appNow());
    if (_busy || n <= 0) {
      return;
    }
    final t = AppLocalizations.of(context);
    final c = TidyColors.of(context);
    ctl.sounds.play('pick');
    _busy = true;
    bool ok;
    try {
      ok = await offerRewarded(
        context,
        ctl.services,
        placement: kPlacementStreakSave,
        title: t.streakSaveTitle,
        text: t.streakSaveText(n),
        iconSvg: flameSvg(c.accent),
      );
    } finally {
      _busy = false;
    }
    if (!ok) {
      return;
    }
    if (p.saveStreak(appNow()) && mounted) {
      showToast(context, t.streakSaved);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = TidyColors.of(context);
    final t = AppLocalizations.of(context);
    final p = widget.controller.progress;
    final now = appNow();
    final n = p.dailyDoneToday(now) ? 0 : p.streakAtRisk(now);
    if (n <= 0) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Center(
        child: PillButton(
          label: '${t.streakSaveTitle}${sepOf(context)}${t.streak(n)}',
          kind: PillKind.secondary,
          small: true,
          icon: svgIcon(flameSvg(c.accent), size: 16),
          onTap: () => unawaited(_offer()),
        ),
      ),
    );
  }
}

class _BonusCard extends StatelessWidget {
  const _BonusCard({required this.controller});

  final GameController controller;

  @override
  Widget build(BuildContext context) {
    final c = TidyColors.of(context);
    final t = AppLocalizations.of(context);
    final p = controller.progress;
    final unlocked = p.bonusUnlocked;
    final icon = Opacity(
      opacity: unlocked ? 1 : .5,
      child: SvgPicture.string(bonusBoxSvg, width: 40, height: 40),
    );
    if (!unlocked) {
      return _CardFrame(
        semanticsLabel: '${t.bonusTitle}. ${t.bonusLocked}',
        onTap: null,
        icon: icon,
        title: t.bonusTitle,
        sub: t.bonusLocked,
        mark: svgIcon(lockSvg(c.muted), size: 13),
      );
    }
    final hasCandidate = p.nextExtraStyleCandidate(0) != null;
    final sub = hasCandidate
        ? t.bonusProgress(p.bonusDone % bonusStyleEvery, bonusStyleEvery)
        : t.allRewards;
    final title = t.bonusBoxN(p.bonusDone + 1);
    return _CardFrame(
      semanticsLabel: '$title. $sub. ${t.bonusPlay}',
      onTap: _play,
      icon: icon,
      title: title,
      sub: sub,
      action: t.bonusPlay,
    );
  }

  void _play() {
    controller.sounds.play('pick');
    controller.startBonus();
  }
}

/// Daily tasks: today's progress; opens the tasks sheet (claim, chest).
class _TasksCard extends StatelessWidget {
  const _TasksCard({required this.controller, required this.onOpen});

  final GameController controller;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final c = TidyColors.of(context);
    final t = AppLocalizations.of(context);
    final p = controller.progress;
    final now = appNow();
    final tasks = p.tasksFor(now);
    final done = tasks.where((x) => x.done).length;
    final allDone = tasks.isNotEmpty && done == tasks.length;
    var claimable = false;
    for (var i = 0; i < tasks.length; i++) {
      claimable = claimable || (!p.noAds && p.canClaimTask(i, now));
    }
    final chestReady = p.taskChestReady;
    final steps = p.chestSteps.clamp(0, taskChestSteps).toInt();
    final sub = chestReady
        ? t.chestReady
        : '${t.taskProgress(done, tasks.length)}'
            '${sepOf(context)}${t.chestProgress(steps, taskChestSteps)}';

    String? action;
    if (chestReady) {
      action = t.chestOpen;
    } else if (claimable) {
      action = t.taskClaim;
    }

    return _CardFrame(
      semanticsLabel: '${t.tasksTitle}. $sub${action != null ? '. $action' : ''}',
      onTap: onOpen,
      icon: SvgPicture.string(chestSvg, width: 40, height: 40),
      title: t.tasksTitle,
      sub: sub,
      action: action,
      mark: allDone && action == null ? _check(c) : null,
    );
  }
}

/// The winter event card: only while the event runs (1 Dec - 15 Jan).
class _WinterCard extends StatelessWidget {
  const _WinterCard({required this.controller});

  final GameController controller;

  @override
  Widget build(BuildContext context) {
    final c = TidyColors.of(context);
    final t = AppLocalizations.of(context);
    final p = controller.progress;
    final now = appNow();
    final done = p.winterDoneCount(now);
    final next = p.winterNext(now);
    final all = next < 0;
    final sub = all
        ? t.winterAllDone
        : '${t.winterProgress(done, winterLevelCount)}'
            '${sepOf(context)}${t.winterDaysLeft(winterDaysLeft(now))}';
    final icon = Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: c.line, width: 1.5),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8.5),
        child: SvgPicture.string(
          // the snowman is shown greyed out until it is earned
          snowmanPreviewSvg(locked: !p.snowman),
          fit: BoxFit.cover,
        ),
      ),
    );
    return _CardFrame(
      semanticsLabel:
          '${t.winterTitle}. $sub. ${all ? t.snowmanName : t.bonusPlay}',
      // after all 7 the boxes can still be replayed (they count for tasks)
      onTap: () {
        controller.sounds.play('pick');
        controller.startWinter(all ? 0 : next);
      },
      icon: icon,
      title: t.winterTitle,
      sub: sub,
      action: all ? null : t.bonusPlay,
      mark: all ? _check(c) : null,
      footer: p.winterPackOwned ? null : WinterPackPill(controller: controller),
    );
  }
}

/// Small sage check before a card's line (done; never colour alone).
Widget _check(TidyColors c) => Container(
      width: 16,
      height: 16,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: c.mint, shape: BoxShape.circle),
      child: svgIcon(checkSvg(c.mintInk), size: 11),
    );
