import 'dart:ui' as ui;

import 'package:flame/cache.dart';
import 'package:flame/components.dart';
import 'package:flutter/painting.dart' show BoxFit;

import 'cutscene_stage.dart';

class CharacterSheet {
  CharacterSheet({
    required this.id,
    required this.idleAsset,
    this.walkAsset,
    Vector2? frameSize,
    this.frames = 6,
    this.idleStepTime = 0.16,
    this.walkStepTime = 0.11,
    this.directional = true,
    this.gridRows = false,
  }) : frameSize = frameSize ?? Vector2(16, 32);

  final String id;
  final String idleAsset;
  final String? walkAsset;
  final Vector2 frameSize;
  final int frames;
  final double idleStepTime;
  final double walkStepTime;
  final bool directional;
  final bool gridRows;

  Future<Map<String, SpriteAnimation>> load(Images images) async {
    final idle = await images.load(idleAsset);
    final walk = walkAsset == null ? idle : await images.load(walkAsset!);
    final map = <String, SpriteAnimation>{};
    for (final f in Facing.values) {
      map[ActorView.key(false, f)] = _build(idle, f, idleStepTime);
      map[ActorView.key(true, f)] =
          _build(walk, f, walkAsset == null ? idleStepTime : walkStepTime);
    }
    return map;
  }

  Vector2 _texturePosForFacing(Facing f) {
    if (!directional) return Vector2.zero();
    if (gridRows) {
      // Rows match Facing order: right (0), up (1), left (2), down (3)
      return Vector2(0, frameSize.y * f.index);
    }
    return Vector2(frameSize.x * frames * f.index, 0);
  }

  SpriteAnimation _build(ui.Image sheet, Facing f, double stepTime) {
    final anim = SpriteAnimation.fromFrameData(
      sheet,
      SpriteAnimationData.sequenced(
        amount: frames,
        stepTime: stepTime,
        textureSize: frameSize,
        texturePosition: _texturePosForFacing(f),
      ),
    );
    for (final frame in anim.frames) {
      frame.sprite.paint.filterQuality = ui.FilterQuality.none;
    }
    return anim;
  }
}

class CutsceneSprites {
  static final james = CharacterSheet(
    id: 'james',
    idleAsset: 'Characters/Alex_idle_anim_16x16.png',
    walkAsset: 'Characters/Alex_run_16x16.png',
  );
  static final jamesSleeping = CharacterSheet(
    id: 'james_sleeping',
    idleAsset: 'Characters/Alex_phone_16x16.png',
    frameSize: Vector2(32, 16),
    frames: 6,
    idleStepTime: 0.5,
    directional: false,
  );
  static final boss = CharacterSheet(
    id: 'boss',
    idleAsset: 'Characters/Adam_idle_anim_16x16.png',
    walkAsset: 'Characters/Adam_run_16x16.png',
  );
  static final hadel = CharacterSheet(
    id: 'hadel',
    idleAsset: 'hadel.png',
    walkAsset: 'hadel.png',
  );
  static final banker = CharacterSheet(
    id: 'banker',
    idleAsset: 'banker.png',
  );
  static final manWithBat = CharacterSheet(
    id: 'man',
    idleAsset: 'bad_person.png',
    walkAsset: 'bad_person.png',
  );
  static final mother = CharacterSheet(
    id: 'mother',
    idleAsset: 'mother.png',
  );
  static final child = CharacterSheet(
    id: 'child',
    idleAsset: 'Characters/idle animation Sheet.png',
    frameSize: Vector2(32, 32),
    frames: 5,
    gridRows: true,
  );
  static final monster = CharacterSheet(
    id: 'monster',
    idleAsset: 'Characters/Sprite-fantasma3.png',
    frameSize: Vector2(128, 128),
    frames: 5,
    directional: false,
  );
}

class BgSheet {
  BgSheet(
      this.asset, {
        this.frames = 6,
        this.stepTime = 0.16,
        this.amountPerRow,
        this.fit = BoxFit.contain,
      });

  final String asset;
  final int frames;
  final double stepTime;
  final int? amountPerRow;
  final BoxFit fit;

  Future<SpriteAnimation> load(Images images) async {
    final sheet = await images.load(asset);
    final perRow = amountPerRow ?? frames;
    final rows = (frames / perRow).ceil();
    final anim = SpriteAnimation.fromFrameData(
      sheet,
      SpriteAnimationData.sequenced(
        amount: frames,
        amountPerRow: amountPerRow,
        stepTime: stepTime,
        textureSize: Vector2(sheet.width / perRow, sheet.height / rows),
      ),
    );
    for (final frame in anim.frames) {
      frame.sprite.paint.filterQuality = ui.FilterQuality.none;
    }
    return anim;
  }
}

class CutsceneBg {
  static final bossOffice = BgSheet('cutscenes/office_place.png', frames: 6); //done
  static final officeHall = BgSheet('cutscenes/elevatoranim.png', frames: 6); //done
  static final cafe = BgSheet('cutscenes/cafe.png.png', frames: 6); //done
  static final streetNight = BgSheet('cutscenes/street.png', frames: 6); //done
  static final streetDusk = BgSheet('cutscenes/another_street.png', frames: 6);   //done
  static final bank = BgSheet('cutscenes/shop_one.png', frames: 6); //done
  static final bedroom = BgSheet('cutscenes/sleep.png', frames: 6); //done
  static final deskPc = BgSheet('cutscenes/office_place12.png', frames: 6); //done
  static final basement = BgSheet('cutscenes/basement_man.png', frames: 6); //done
}