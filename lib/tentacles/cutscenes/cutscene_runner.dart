import 'dart:async';
import 'dart:ui' as ui;

import 'package:flame/components.dart';
import 'package:flame_audio/flame_audio.dart';
import 'package:flutter/material.dart';

import '../morseless_game.dart';
import 'cutscene_sprites.dart';
import 'cutscene_stage.dart';

typedef CutsceneStep = Future<void> Function(CutsceneContext c);

class CutsceneDef {
  CutsceneDef(this.id, this.steps);

  final String id;
  final List<CutsceneStep> steps;
}

class CutsceneContext {
  CutsceneContext(this.game);

  final MorselessGame game;
  CutsceneStage get stage => game.cutsceneStage;

  final Map<String, Map<String, SpriteAnimation>> _anims = {};

  Future<Map<String, SpriteAnimation>> animsFor(CharacterSheet s) async =>
      _anims[s.id] ??= await s.load(game.images);

  final Map<String, SpriteAnimation> _bgs = {};

  Future<SpriteAnimation> bgAnim(BgSheet b) async =>
      _bgs[b.asset] ??= await b.load(game.images);

  Future<void> runDef(CutsceneDef def) async {
    for (final step in def.steps) {
      await step(this);
    }
  }
}

Future<void> _wait(int ms) => Future.delayed(Duration(milliseconds: ms));

Future<void> _sfx(String asset) async {
  try {
    await FlameAudio.play(asset);
  } catch (_) {
    debugPrint('Cutscene audio "$asset" failed to play.');
  }
}

CutsceneStep bg(BgSheet sheet, {int fadeMs = 0}) => (c) async {
  final anim = await c.bgAnim(sheet);
  c.stage.apply(() {
    c.stage.backgroundAnim = anim;
    c.stage.backgroundKey = sheet.asset;
    c.stage.backgroundFit = sheet.fit;
    c.stage.backgroundFade = Duration(milliseconds: fadeMs);
  });
};

CutsceneStep clearBg() => (c) async => c.stage.apply(() {
  c.stage.backgroundAnim = null;
  c.stage.backgroundKey = null;
});

CutsceneStep show(
    CharacterSheet sheet, {
      required Alignment at,
      String? id,
      Facing facing = Facing.down,
      double height = 0.4,
      double opacity = 1.0,
      int fadeMs = 0,
    }) =>
        (c) async {
      final anims = await c.animsFor(sheet);
      final actorId = id ?? sheet.id;
      final view = ActorView(
        id: actorId,
        anims: anims,
        frameSize: sheet.frameSize,
        alignment: at,
        heightFactor: height,
        facing: facing,
        opacity: fadeMs > 0 ? 0.0 : opacity,
      );
      c.stage.apply(() => c.stage.actors[actorId] = view);
      if (fadeMs > 0) {
        await _wait(40);
        c.stage.apply(() {
          view.fadeDuration = Duration(milliseconds: fadeMs);
          view.opacity = opacity;
        });
        await _wait(fadeMs);
      }
    };

CutsceneStep hide(String id, {int fadeMs = 0}) => (c) async {
  final a = c.stage.actors[id];
  if (a == null) return;
  if (fadeMs > 0) {
    c.stage.apply(() {
      a.fadeDuration = Duration(milliseconds: fadeMs);
      a.opacity = 0;
    });
    await _wait(fadeMs);
  }
  c.stage.apply(() => c.stage.actors.remove(id));
};

CutsceneStep clearActors() =>
        (c) async => c.stage.apply(() => c.stage.actors.clear());

CutsceneStep face(String id, Facing f) => (c) async {
  final a = c.stage.actors[id];
  if (a == null) return;
  c.stage.apply(() => a.facing = f);
};

CutsceneStep walkTo(
    String id,
    Alignment to, {
      int ms = 1500,
      Facing? endFacing,
    }) =>
        (c) async {
      final a = c.stage.actors[id];
      if (a == null) return;
      final dx = to.x - a.alignment.x;
      final dy = to.y - a.alignment.y;
      c.stage.apply(() {
        a.facing = dx.abs() >= dy.abs()
            ? (dx >= 0 ? Facing.right : Facing.left)
            : (dy < 0 ? Facing.up : Facing.down);
        a.walking = true;
        a.moveDuration = Duration(milliseconds: ms);
        a.alignment = to;
      });
      await _wait(ms);
      c.stage.apply(() {
        a.walking = false;
        if (endFacing != null) a.facing = endFacing;
      });
    };

CutsceneStep wait(int ms) => (c) => _wait(ms);

CutsceneStep together(List<CutsceneStep> steps) =>
        (c) => Future.wait(steps.map((s) => s(c)));

CutsceneStep say(String dialogueId) =>
        (c) => c.game.showDialogueAndWait(dialogueId);

CutsceneStep fx(CutsceneEffect e) =>
        (c) async => c.stage.apply(() => c.stage.effect = e);

CutsceneStep fadeIn({int ms = 700}) => (c) async {
  c.stage.apply(() {
    c.stage.fadeDuration = Duration(milliseconds: ms);
    c.stage.fade = 0;
  });
  await _wait(ms);
};

CutsceneStep fadeOut({int ms = 600}) => (c) async {
  c.stage.apply(() {
    c.stage.fadeDuration = Duration(milliseconds: ms);
    c.stage.fade = 1;
  });
  await _wait(ms);
};

CutsceneStep darkness({
  required bool on,
  Alignment spot = const Alignment(0, 0.05),
  double radius = 0.35,
  int shrinkMs = 0,
}) =>
        (c) async => c.stage.apply(() {
      c.stage.darkness = on;
      c.stage.spotlight = spot;
      c.stage.spotlightRadius = radius;
      c.stage.spotlightDuration = Duration(milliseconds: shrinkMs);
    });

Future<SpriteAnimation> _loadFlashSheet(
    CutsceneContext c, {
      required String asset,
      required int columns,
      required int rows,
      int? frameCount,
      double stepTime = 0.04,
      bool loop = false,
    }) async {
  final sheet = await c.game.images.load(asset);
  final total = frameCount ?? (columns * rows);
  final anim = SpriteAnimation.fromFrameData(
    sheet,
    SpriteAnimationData.sequenced(
      amount: total,
      amountPerRow: columns,
      stepTime: stepTime,
      textureSize: Vector2(sheet.width / columns, sheet.height / rows),
      loop: loop,
    ),
  );
  for (final frame in anim.frames) {
    frame.sprite.paint.filterQuality = ui.FilterQuality.none;
  }
  return anim;
}

CutsceneStep monsterFlashSheet({
  String asset = 'jumpscare2.jpg',
  int columns = 4,
  int rows = 8,
  int? frameCount,
  double stepTime = 0.04,
  int times = 1,
  int? holdMs,
  int offMs = 120,
  bool loop = false,
  String? sfx,
}) =>
        (c) async {
      if (sfx != null) unawaited(_sfx(sfx));
      final anim = await _loadFlashSheet(
        c,
        asset: asset,
        columns: columns,
        rows: rows,
        frameCount: frameCount,
        stepTime: stepTime,
        loop: loop,
      );
      final durationMs =
          holdMs ?? (anim.frames.length * stepTime * 1000).round().clamp(120, 4000);

      for (var i = 0; i < times; i++) {
        c.stage.apply(() {
          c.stage.flashAnim = anim;
          c.stage.flashAsset = asset;
          c.stage.flashLoop = loop;
          c.stage.flashVisible = true;
        });
        await _wait(durationMs);
        c.stage.apply(() {
          c.stage.flashVisible = false;
          c.stage.flashAnim = null;
        });
        if (i < times - 1 && offMs > 0) {
          await _wait(offMs);
        }
      }
    };

CutsceneStep monsterFlash({
  String asset = 'Jumpscare.png',
  int times = 1,
  int onMs = 80,
  int offMs = 120,
  String? sfx,
}) =>
        (c) async {
      if (sfx != null) unawaited(_sfx(sfx));
      for (var i = 0; i < times; i++) {
        c.stage.apply(() {
          c.stage.flashAsset = asset;
          c.stage.flashVisible = true;
        });
        await _wait(onMs);
        c.stage.apply(() => c.stage.flashVisible = false);
        await _wait(offMs);
      }
    };

CutsceneStep sfx(String asset) => (c) async => unawaited(_sfx(asset));

CutsceneStep caption(String? text) =>
        (c) async => c.stage.apply(() => c.stage.caption = text);

CutsceneStep act(FutureOr<void> Function(CutsceneContext c) fn) =>
        (c) async => await fn(c);

CutsceneStep chain(CutsceneDef Function() next) =>
        (c) => c.runDef(next());

extension CutscenePlayer on MorselessGame {
  Future<void> playCutscene(CutsceneDef def) async {
    isCutsceneActive = true;
    try {
      player.canMove = false;
      player.moveDirection = Vector2.zero();
      nearbyPrompt.value = null;

      final ctx = CutsceneContext(this);
      cutsceneStage.reset(startBlack: true);
      overlays.add('CutsceneStageOverlay');
      await Future.delayed(const Duration(milliseconds: 120)); // let black draw

      await ctx.runDef(def);
    } catch (e, st) {
      debugPrint('Cutscene "${def.id}" failed: $e\n$st');
    } finally {
      overlays.remove('CutsceneStageOverlay');
      cutsceneStage.reset();
      isCutsceneActive = false;
      cancelDialogue(); // closes any open dialogue and re-enables interaction
      player.canMove = true;
    }
  }
}

CutsceneStep jumpscareTwo({
  String sheetAsset = 'jumpscare2.png',
  String? audioAsset = 'jumpscare2.wav',
  int times = 1,
  int gapMs = 60,
  int frameCount = 40,
  int columns = 5,
  double stepTime = 0.03,
}) =>
        (c) async {
      for (var i = 0; i < times; i++) {
        await c.game.triggerJumpscareTwo(
          sheetAsset: sheetAsset,
          audioAsset: i == 0 ? audioAsset : null,
          frameCount: frameCount,
          columns: columns,
          stepTime: stepTime,
        );
        if (i < times - 1 && gapMs > 0) {
          await _wait(gapMs);
        }
      }
    };