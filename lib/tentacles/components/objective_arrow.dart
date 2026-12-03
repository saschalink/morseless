import 'dart:collection';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flame/components.dart';
import 'package:flutter/material.dart';

import '../morseless_game.dart';
import '../story/story_script.dart';
import 'world_components.dart';

class _PortalEdge {
  final String targetMap;
  final Offset center;

  const _PortalEdge({required this.targetMap, required this.center});
}

/// Semi-transparent grey arrow at the top of the screen guiding the player
/// toward the next relevant interactable or portal for the active scene.
class NextObjectiveArrowComponent extends PositionComponent
    with HasGameRef<MorselessGame> {
  NextObjectiveArrowComponent() : super(priority: 25);

  static const Map<String, List<_PortalEdge>> _mapGraph = {
    'begin.tmx': [],
    'office_place.tmx': [
      _PortalEdge(targetMap: 'elevator.tmx', center: Offset(21.8, 194.9)),
    ],
    'elevator.tmx': [
      _PortalEdge(targetMap: 'reception.tmx', center: Offset(128.2, 249.7)),
    ],
    'reception.tmx': [
      _PortalEdge(targetMap: 'elevator.tmx', center: Offset(352.0, 108.7)),
      _PortalEdge(targetMap: 'schop_one.tmx', center: Offset(402.0, 611.3)),
    ],
    'schop_one.tmx': [
      _PortalEdge(targetMap: 'reception.tmx', center: Offset(542.4, 324.6)),
      _PortalEdge(targetMap: 'road_three.tmx', center: Offset(1530.9, 3.4)),
      _PortalEdge(targetMap: 'road_two.tmx', center: Offset(1316.4, 1276.7)),
    ],
    'cafe.tmx': [
      _PortalEdge(targetMap: 'road_three.tmx', center: Offset(320.0, 451.1)),
    ],
    'road_three.tmx': [
      _PortalEdge(targetMap: 'cafe.tmx', center: Offset(352.6, 230.6)),
      _PortalEdge(targetMap: 'schop_one.tmx', center: Offset(197.6, 792.7)),
      _PortalEdge(targetMap: 'road_four.tmx', center: Offset(1121.6, 283.0)),
    ],
    'road_four.tmx': [
      _PortalEdge(targetMap: 'road_three.tmx', center: Offset(11.4, 228.7)),
      _PortalEdge(targetMap: 'road_five.tmx', center: Offset(385.4, 949.7)),
    ],
    'road_five.tmx': [
      _PortalEdge(targetMap: 'road_four.tmx', center: Offset(109.1, -2.4)),
    ],
    'road_two.tmx': [
      _PortalEdge(targetMap: 'schop_one.tmx', center: Offset(1009.4, 4.4)),
      _PortalEdge(targetMap: 'road_one.tmx', center: Offset(937.4, 958.0)),
    ],
    'road_one.tmx': [
      _PortalEdge(targetMap: 'road_two.tmx', center: Offset(1250.7, 6.5)),
      _PortalEdge(
          targetMap: 'outside_player_house.tmx', center: Offset(2.8, 835.6)),
    ],
    'outside_player_house.tmx': [
      _PortalEdge(
          targetMap: 'player_house.tmx', center: Offset(146.0, 208.0)),
      _PortalEdge(targetMap: 'road_one.tmx', center: Offset(1276.0, 849.0)),
    ],
    'player_house.tmx': [
      _PortalEdge(
          targetMap: 'outside_player_house.tmx', center: Offset(239.1, 289.2)),
    ],
    'friend_house_ground.tmx': [
      _PortalEdge(
          targetMap: 'friend_house_first.tmx', center: Offset(735.3, 64.4)),
      _PortalEdge(
          targetMap: 'friend_house_basement.tmx', center: Offset(624.1, 56.0)),
      _PortalEdge(targetMap: 'road_five.tmx', center: Offset(637.6, 614.0)),
    ],
    'friend_house_first.tmx': [
      _PortalEdge(
          targetMap: 'friend_house_ground.tmx', center: Offset(579.4, 424.0)),
    ],
    'friend_house_basement.tmx': [
      _PortalEdge(
          targetMap: 'friend_house_ground.tmx', center: Offset(820.5, 1093.9)),
    ],
  };

  double _angle = 0;
  bool _visibleArrow = false;

  @override
  void update(double dt) {
    super.update(dt);
    _syncArrowState();
  }

  void _syncArrowState() {
    _visibleArrow = false;

    if (!gameRef.canInteractNow ||
        !gameRef.player.isMounted ||
        !gameRef.player.canMove) {
      return;
    }

    final viewportSize = gameRef.camera.viewport.size;
    if (viewportSize.x <= 0 || viewportSize.y <= 0) return;

    // Top-center of the screen (adjust y if you want it lower/higher).
    position.setValues(viewportSize.x * 0.5, 36.0);

    final playerCenter = gameRef.player.center;
    final targetWorldPos = _findTargetWorldPosition(playerCenter);
    if (targetWorldPos == null) return;

    final dx = targetWorldPos.x - playerCenter.x;
    final dy = targetWorldPos.y - playerCenter.y;
    final dist = math.sqrt(dx * dx + dy * dy);
    if (dist < 24.0) return;

    _angle = math.atan2(dy, dx);
    _visibleArrow = true;
  }

  Vector2? _findTargetWorldPosition(Vector2 playerCenter) {
    final currentMap = StoryScript.normalizeMapName(gameRef.currentMapFile);

    // 1. Check matching interactables on the current map.
    InteractableZone? bestInteractable;
    double bestDist = double.infinity;
    for (final zone in gameRef.world.children.whereType<InteractableZone>()) {
      if (!_isRelevantInteractable(zone.dialogueId)) continue;
      final zCenter = zone.position + (zone.size * 0.5);
      final d = (zCenter - playerCenter).length;
      if (d < bestDist) {
        bestDist = d;
        bestInteractable = zone;
      }
    }
    if (bestInteractable != null) {
      return bestInteractable.position + (bestInteractable.size * 0.5);
    }

    // 2. Find destination map for the current scene & pathfind via portals.
    final goalMaps = StoryScript.objectiveTargetMaps(gameRef);
    if (goalMaps.contains(currentMap)) return null;

    final nextHopMap = _findNextHopMap(currentMap, goalMaps);
    if (nextHopMap == null) return null;

    for (final portal in gameRef.world.children.whereType<PortalZone>()) {
      final effectiveTarget =
          gameRef.redirectPortal(currentMap, portal.targetMap)?.targetMap ??
              portal.targetMap;
      if (StoryScript.normalizeMapName(effectiveTarget) == nextHopMap &&
          portal.canEnter(gameRef) &&
          StoryScript.isMapAllowedForScene(gameRef, effectiveTarget)) {
        return portal.position + (portal.size * 0.5);
      }
    }

    final edges = _mapGraph[currentMap] ?? const [];
    for (final e in edges) {
      if (StoryScript.normalizeMapName(e.targetMap) == nextHopMap) {
        return Vector2(e.center.dx, e.center.dy);
      }
    }
    return null;
  }

  bool _isRelevantInteractable(String dialogueId) {
    if (dialogueId.isEmpty) return false;
    if (dialogueId == 'scene2_hamza' &&
        gameRef.currentScene == 2 &&
        !gameRef.storyFlags.contains('has_hamza_report')) {
      return true;
    }
    for (final beat in StoryScript.beats) {
      if (beat.interact == dialogueId && beat.matches(gameRef)) {
        return true;
      }
    }
    return false;
  }

  String? _findNextHopMap(String startMap, Set<String> goalMaps) {
    if (goalMaps.isEmpty) return null;
    final queue = Queue<List<String>>()..add([startMap]);
    final visited = <String>{startMap};

    while (queue.isNotEmpty) {
      final path = queue.removeFirst();
      final curr = path.last;
      if (goalMaps.contains(curr)) {
        return path.length >= 2 ? path[1] : null;
      }
      final neighbors = _mapGraph[curr] ?? const [];
      for (final edge in neighbors) {
        final next = StoryScript.normalizeMapName(edge.targetMap);
        if (!StoryScript.isMapAllowedForScene(gameRef, next)) continue;
        if (!visited.contains(next)) {
          visited.add(next);
          queue.add([...path, next]);
        }
      }
    }
    return null;
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    _syncArrowState();
    if (!_visibleArrow) return;

    // Sized for screen space (viewport pixels).
    const tipDist = 28.0;
    const wingDist = 20.0;
    const notchDist = 8.0;

    final tipX = math.cos(_angle) * tipDist;
    final tipY = math.sin(_angle) * tipDist;
    final leftX = math.cos(_angle + 2.45) * wingDist;
    final leftY = math.sin(_angle + 2.45) * wingDist;
    final notchX = math.cos(_angle) * notchDist;
    final notchY = math.sin(_angle) * notchDist;
    final rightX = math.cos(_angle - 2.45) * wingDist;
    final rightY = math.sin(_angle - 2.45) * wingDist;

    final path = ui.Path()
      ..moveTo(tipX, tipY)
      ..lineTo(leftX, leftY)
      ..lineTo(notchX, notchY)
      ..lineTo(rightX, rightY)
      ..close();

    final fillPaint = Paint()
      ..color = const Color(0xC0B4B8C0)
      ..style = PaintingStyle.fill;

    final strokePaint = Paint()
      ..color = const Color(0x903A3E44)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;

    canvas.drawPath(path, fillPaint);
    canvas.drawPath(path, strokePaint);
  }
}