import 'package:flame/components.dart';
import 'package:flutter/material.dart';

enum Facing { right, up, left, down }

enum CutsceneEffect { none, paranoia, flicker }

class ActorView {
  ActorView({
    required this.id,
    required this.anims,
    required this.frameSize,
    required this.alignment,
    this.heightFactor = 0.4,
    this.facing = Facing.down,
    this.opacity = 1.0,
  });

  static String key(bool walking, Facing f) =>
      '${walking ? 'walk' : 'idle'}_${f.index}';

  final String id;
  final Map<String, SpriteAnimation> anims;
  final Vector2 frameSize;

  final double heightFactor;

  Alignment alignment;
  Facing facing;
  bool walking = false;
  double opacity;
  Duration moveDuration = Duration.zero;
  Duration fadeDuration = Duration.zero;

  SpriteAnimation get animation => anims[key(walking, facing)]!;
}

class CutsceneStage extends ChangeNotifier {
  SpriteAnimation? backgroundAnim;
  Object? backgroundKey;
  BoxFit backgroundFit = BoxFit.contain;
  Duration backgroundFade = const Duration(milliseconds: 400);

  final Map<String, ActorView> actors = {};

  CutsceneEffect effect = CutsceneEffect.none;

  bool darkness = false;
  Alignment spotlight = const Alignment(0, 0.05);
  double spotlightRadius = 0.35;
  Duration spotlightDuration = Duration.zero;

  double fade = 1.0; // 1 = black
  Duration fadeDuration = Duration.zero;

  String? flashAsset;
  SpriteAnimation? flashAnim;
  bool flashLoop = false;
  bool flashVisible = false;

  String? caption;

  void apply(VoidCallback change) {
    change();
    notifyListeners();
  }

  void reset({bool startBlack = false}) {
    backgroundAnim = null;
    backgroundKey = null;
    actors.clear();
    effect = CutsceneEffect.none;
    darkness = false;
    spotlightRadius = 0.35;
    spotlightDuration = Duration.zero;
    fade = startBlack ? 1.0 : 0.0;
    fadeDuration = Duration.zero;
    flashVisible = false;
    flashAsset = null;
    flashAnim = null;
    flashLoop = false;
    caption = null;
    notifyListeners();
  }
}