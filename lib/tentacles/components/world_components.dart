import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../dialogue/dialogue_model.dart';
import '../dialogue/dialogue_repository.dart';
import '../morseless_game.dart';

/// Invisible wall. Press F3 in game to draw it (red outline).
class WallHitbox extends PositionComponent {
  static bool showDebug = false;

  WallHitbox({required super.position, required super.size}) {
    add(RectangleHitbox()..collisionType = CollisionType.passive);
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    if (!showDebug) return;
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.x, size.y),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.6
        ..color = Colors.redAccent,
    );
  }
}

class PortalZone extends PositionComponent {
  final String targetMap;
  final double spawnX;
  final double spawnY;
  bool isLocked;
  final String? lockMessage;
  final int? minScene;
  final int? maxScene;

  PortalZone({
    required super.position,
    required super.size,
    required this.targetMap,
    required this.spawnX,
    required this.spawnY,
    this.isLocked = false,
    this.lockMessage,
    this.minScene,
    this.maxScene,
  }) {
    add(RectangleHitbox()..collisionType = CollisionType.passive);
  }

  /// A portal works when it is not locked AND the story scene is inside
  /// [minScene]..[maxScene] (0 or empty = no limit on that side).
  bool canEnter(MorselessGame game) {
    if (isLocked) return false;
    if (minScene != null && minScene! > 0 && game.currentScene < minScene!) return false;
    if (maxScene != null && maxScene! > 0 && game.currentScene > maxScene!) return false;
    return true;
  }
}

/// Press F3 in game to draw it: green = press E, orange = autoTrigger.
class InteractableZone extends PositionComponent {
  static bool showDebug = false;

  final String dialogueId;
  final bool autoTrigger;
  bool hasTriggered = false;

  InteractableZone({
    required super.position,
    required super.size,
    required this.dialogueId,
    required this.autoTrigger,
  }) {
    add(RectangleHitbox()..collisionType = CollisionType.passive);
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    if (!showDebug) return;
    final r = Rect.fromLTWH(0, 0, size.x, size.y);
    canvas.drawRect(
      r,
      Paint()..color = (autoTrigger ? Colors.orange : Colors.green).withOpacity(0.25),
    );
    canvas.drawRect(
      r,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.6
        ..color = Colors.white,
    );
    final tp = TextPainter(
      text: TextSpan(
        text: dialogueId,
        style: const TextStyle(fontSize: 5, color: Colors.white),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, const Offset(1, 1));
  }
}