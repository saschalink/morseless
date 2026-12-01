import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import '../morseless_game.dart';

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

  bool canEnter(MorselessGame game) {
    if (isLocked) return false;
    final s = game.currentScene;
    if (minScene != null && s < minScene!) return false;
    if (maxScene != null && s > maxScene!) return false;
    return true;
  }
}