import 'package:flutter/painting.dart' show Alignment;
import '../morseless_game.dart';
import 'cutscene_runner.dart';
import 'cutscene_sprites.dart';
import 'cutscene_stage.dart';

const double _gy = 0.05;
Alignment _at(double x, [double dy = 0]) => Alignment(x, _gy + dy);

class CutsceneLibrary {


  static final Map<String, CutsceneDef> all = {
    for (final d in [
      bossTalk,
      leaveOfficeMonologue,
      cafeHadel,
      walkHomeParanoia,
      dreamBank,
      wakeCommentary,
      researchHadel,
      paranoiaStreet,
      hostagesLocked,
      darkExplanation,
      sleepEnding,
    ])
      d.id: d,
  };

  static CutsceneDef? byId(String id) => all[id];

  static final CutsceneDef bossTalk = CutsceneDef('boss_talk', [
    bg(CutsceneBg.bossOffice),
    show(CutsceneSprites.james, at: _at(-0.05), facing: Facing.right),
    show(CutsceneSprites.boss, at: _at(0.5), facing: Facing.left),
    fadeIn(ms: 700),
    say('scene1_wake_office'),
    say('scene2_boss'),
    fadeOut(ms: 500),
  ]);

  static final CutsceneDef leaveOfficeMonologue =
  CutsceneDef('leave_office_monologue', [
    bg(CutsceneBg.officeHall),
    show(CutsceneSprites.james, at: _at(-0.1), facing: Facing.down),
    fadeIn(ms: 600),
    wait(300),
    say('scene2_leave_office'),
    fadeOut(ms: 500),
  ]);

  static final CutsceneDef cafeHadel = CutsceneDef('cafe_hadel', [
    bg(CutsceneBg.cafe),
    show(CutsceneSprites.james, at: _at(-0.35), facing: Facing.right),
    show(CutsceneSprites.hadel, at: _at(0.35), facing: Facing.left),
    fadeIn(ms: 800),
    wait(400),
    say('scene4_cafe_hadel'),
    fadeOut(ms: 700),
  ]);

  static final CutsceneDef walkHomeParanoia =
  CutsceneDef('walk_home_paranoia', [
    bg(CutsceneBg.streetNight),
    show(CutsceneSprites.james, at: _at(-1.3), facing: Facing.right),
    fadeIn(ms: 900),
    wait(700),
    fx(CutsceneEffect.paranoia),
    sfx('heartbeat.wav'),
    wait(900),
    say('scene5_paranoia'),
    fx(CutsceneEffect.none),
    fadeOut(ms: 900),
  ]);

  static final CutsceneDef dreamBank = CutsceneDef('dream_bank', [
    fadeIn(ms: 2500),
    wait(600),
    bg(CutsceneBg.bank),
    show(CutsceneSprites.banker, at: _at(0, -0.5), facing: Facing.down),
    fx(CutsceneEffect.flicker),
    fadeIn(ms: 1400),
    show(CutsceneSprites.hadel,
        at: _at(0.0), facing: Facing.up, fadeMs: 800),
    show(CutsceneSprites.monster,
        at: _at(-0.55), height: 0.55, opacity: 0.8, fadeMs: 1600),
    say('scene6_dream_bank'),
    fx(CutsceneEffect.none),
    fadeOut(ms: 900),
    chain(() => wakeCommentary),
  ]);

  static final CutsceneDef wakeCommentary = CutsceneDef('wake_commentary', [
    clearActors(),
    fadeIn(ms: 2500),
    wait(600),
    bg(CutsceneBg.bedroom),
    fadeIn(ms: 1200),
    wait(600),
    say('scene7_wake'),
    say('scene8_go_to_work'),
    fadeOut(ms: 600),
  ]);

  static final CutsceneDef researchHadel = CutsceneDef('research_hadel', [
    bg(CutsceneBg.deskPc),
    show(CutsceneSprites.james, at: _at(0.3), facing: Facing.left),
    fadeIn(ms: 700),
    wait(500),
    say('scene9_research'),
    wait(500),
    say('scene9_research_completed'),
    fadeOut(ms: 600),
    caption('...LATER'),
    fadeIn(ms: 300),
    wait(1500),
    caption(null),
    show(CutsceneSprites.boss, at: _at(0.5, -0.2), facing: Facing.up),
    walkTo('boss', _at(1.6, -0.3), ms: 1800, endFacing: Facing.down),
    say('scene9_boss_checkin'),
    fadeOut(ms: 600),
  ]);

  static final CutsceneDef paranoiaStreet = CutsceneDef('paranoia_street', [
    bg(CutsceneBg.streetDusk),
    show(CutsceneSprites.james, at: _at(-1.3), facing: Facing.right),
    fadeIn(ms: 800),
    walkTo('james', _at(-0.2), ms: 2600, endFacing: Facing.down),
    fx(CutsceneEffect.paranoia),
    show(CutsceneSprites.monster,
        at: _at(0.75), height: 0.55, opacity: 0.35, fadeMs: 2500),
    say('scene10_paranoia_street'),
    fx(CutsceneEffect.none),
    hide('monster'),
    fadeOut(ms: 800),
  ]);

  static final CutsceneDef hostagesLocked = CutsceneDef('hostages_locked', [
    bg(CutsceneBg.basement),
    show(CutsceneSprites.mother, at: _at(-0.55, 0.06), facing: Facing.right),
    show(CutsceneSprites.child,
        at: _at(-0.68, 0.05), height: 0.3, facing: Facing.right),
    show(CutsceneSprites.manWithBat, at: _at(0.3), facing: Facing.left),
    fx(CutsceneEffect.flicker),
    sfx('chains.wav'),
    fadeIn(ms: 1000),
    wait(1200),
    walkTo('man', _at(0.75), ms: 2200, endFacing: Facing.left),
    wait(500),
    walkTo('man', _at(0.1), ms: 2200, endFacing: Facing.left),
    wait(1500),
    show(CutsceneSprites.james, at: _at(1.4), facing: Facing.left),
    walkTo('james', _at(0.85), ms: 1800, endFacing: Facing.left),
    face('man', Facing.right),
    say('scene13_confront'),
    fx(CutsceneEffect.none),
    fadeOut(ms: 250),
    sfx('bat_hit.wav'),
    wait(1800),
    chain(() => darkExplanation),
  ]);

  static final CutsceneDef darkExplanation = CutsceneDef('dark_explanation', [
    clearActors(),
    clearBg(),
    show(CutsceneSprites.james, at: _at(0), facing: Facing.up),
    darkness(on: true, spot: _at(0, -0.02), radius: 0.3),
    show(CutsceneSprites.manWithBat, at: _at(0, 0.3), facing: Facing.down),
    fadeIn(ms: 1200),
    darkness(on: true, spot: _at(0, -0.02), radius: 0.12, shrinkMs: 60000),
    say('scene13_explanation'),
    fadeOut(ms: 1200),
    darkness(on: false),
  ]);

  static final CutsceneDef sleepEnding = CutsceneDef('sleep_ending', [
    bg(CutsceneBg.bedroom),
    fadeIn(ms: 1800),
    wait(1200),
    say('scene14_sleep_a'),
    monsterFlashSheet(
      asset: 'jumpscare2.png',
      columns: 4,
      rows: 8,
      stepTime: 0.035,
      sfx: 'jumpscare2.wav',
    ),    wait(700),
    say('scene14_sleep_b'),
    monsterFlashSheet(
      asset: 'jumpscare2.png',
      columns: 4,
      rows: 8,
      stepTime: 0.035,
      sfx: 'jumpscare2.wav',
    ),    wait(500),
    say('scene14_sleep_c'),
    monsterFlash(times: 4, onMs: 60, offMs: 60, sfx: 'jumpscare2.wav'),
    fadeOut(ms: 400),
    caption('MORSELESS'),
    wait(3500),
    act((c) async {
      c.game.storyFlags.add('game_complete');
      c.game.showEndingScreen.value = true;
    }),
  ]);
}

extension CutsceneLibraryPlayer on MorselessGame {
  Future<void> playCutsceneId(String id) async {
    final def = CutsceneLibrary.byId(id);
    if (def == null) return;
    await playCutscene(def);
  }
}