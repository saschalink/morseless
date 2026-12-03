import 'dart:async';
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame_audio/flame_audio.dart';
import 'package:flame_tiled/flame_tiled.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:morseless/tentacles/components/world_components.dart';
import 'package:morseless/tentacles/dialogue/dialogue_model.dart';
import 'package:morseless/tentacles/dialogue/dialogue_repository.dart';

import 'ambience/ambience_controller.dart';
import 'components/objective_arrow.dart';
import 'components/player_components.dart';
import 'cutscenes/cutscene_stage.dart';
import 'story/story_script.dart';

class MorselessGame extends FlameGame
    with HasCollisionDetection, HasKeyboardHandlerComponents {
  TiledComponent? currentMap;
  late PlayerComponent player;

  int currentScene = 1;
  final Set<String> storyFlags = {};

  final ValueNotifier<bool> isTransitioning = ValueNotifier(false);
  final ValueNotifier<SpriteAnimation?> activeJumpscareAnimation =
  ValueNotifier(null);
  final ValueNotifier<SpriteAnimation?> activeJumpscareTwoAnimation =
  ValueNotifier(null);
  final ValueNotifier<DialogueLine?> activeDialogue = ValueNotifier(null);
  final ValueNotifier<String?> activeJumpscare = ValueNotifier(null);
  final ValueNotifier<InteractableZone?> nearbyPrompt = ValueNotifier(null);
  final ValueNotifier<SpriteAnimation?> activeCutsceneAnimation =
  ValueNotifier(null);
  final ValueNotifier<SpriteAnimation?> activeCutsceneCharacter =
  ValueNotifier(null);
  final ValueNotifier<bool> showEndingScreen = ValueNotifier(false);

  final CutsceneStage cutsceneStage = CutsceneStage();
  final AmbienceController ambience = AmbienceController();
  DateTime _lastDialogueClosed = DateTime.fromMillisecondsSinceEpoch(0);

  List<DialogueLine> _dialogueQueue = [];
  static const double defaultZoom = 3.0;

  Future<void> onMapLoaded(String mapFileName) async {}
  Future<void> onMapReady(String mapFileName) async {}
  Future<void> startSceneOneSequence() async {}

  String currentMapFile = '';
  PortalRedirect? redirectPortal(String map, String targetMap) => null;

  bool _dialogueOpen = false;
  bool _advancing = false;
  int _dialogueSession = 0;
  final List<Completer<void>> _closeWaiters = [];

  bool get isDialogueOpen => _dialogueOpen;

  bool get canInteractNow =>
      !_dialogueOpen &&
          !isCutsceneActive &&
          !isTransitioning.value &&
          DateTime.now().difference(_lastDialogueClosed) >=
              const Duration(milliseconds: 600);

  void interact(String dialogueId) {
    if (!canInteractNow) return;
    final resolvedId = _resolveDialogueIdForState(dialogueId);
    startDialogue(DialogueRepository.getDialogue(resolvedId));
  }

  String _resolveDialogueIdForState(String dialogueId) {
    if (currentScene >= 9) {
      switch (dialogueId) {
        case 'scene2_boss':
          return 'scene9_boss';
        case 'scene2_sara':
          return 'scene9_sara';
        case 'scene2_hamza':
          return 'scene9_hamza';
        case 'scene2_chan':
          return 'scene9_chan';
        case 'scene2_mitchell':
          return 'scene9_mitchell';
      }
    }
    return dialogueId;
  }

  Future<void> showDialogueAndWait(String dialogueId,
      {bool interrupt = false}) async {
    final lines = DialogueRepository.getDialogue(dialogueId);
    if (lines.isEmpty) return;

    while (_dialogueOpen) {
      if (interrupt) {
        cancelDialogue();
        break;
      }
      final w = Completer<void>();
      _closeWaiters.add(w);
      await w.future;
    }

    final done = Completer<void>();
    _closeWaiters.add(done);
    startDialogue(lines);
    await done.future;
  }

  void startDialogue(List<DialogueLine> lines) {
    if (lines.isEmpty || _dialogueOpen) return;
    _dialogueOpen = true;
    _dialogueSession++;
    _dialogueQueue = List.from(lines);
    player.canMove = false;
    overlays.add('DialogueOverlay');
    advanceDialogue();
  }

  void cancelDialogue() {
    if (!_dialogueOpen) return;
    _dialogueSession++;
    _advancing = false;
    _dialogueQueue = [];
    _closeDialogue();
  }

  void _closeDialogue() {
    _lastDialogueClosed = DateTime.now();
    _dialogueOpen = false;
    activeDialogue.value = null;
    overlays.remove('DialogueOverlay');
    if (!isCutsceneActive) player.canMove = true;
    for (final w in List.of(_closeWaiters)) {
      if (!w.isCompleted) w.complete();
    }
    _closeWaiters.clear();
  }

  Future<void> advanceDialogue(
      {String? branchDialogueId, String? optionFlag}) async {
    if (!_dialogueOpen || _advancing) return;
    final session = _dialogueSession;

    if (optionFlag != null) storyFlags.add(optionFlag);

    if (branchDialogueId != null) {
      _dialogueQueue = List<DialogueLine>.from(
          DialogueRepository.getDialogue(branchDialogueId));
    }

    if (_dialogueQueue.isEmpty) {
      _closeDialogue();
      return;
    }

    final line = _dialogueQueue.removeAt(0);

    if (line.setFlag != null) storyFlags.add(line.setFlag!);
    if (line.setFlag == 'has_basement_key') {
      for (final portal in world.children.whereType<PortalZone>()) {
        portal.isLocked = false;
      }
    }
    if (line.setFlag == 'has_hamza_report') {
      for (final portal in world.children.whereType<PortalZone>()) {
        if (portal.targetMap == 'elevator.tmx') portal.isLocked = false;
      }
    }
    if (line.setScene != null) currentScene = line.setScene!;

    if (line.triggerJumpscare) {
      _advancing = true;
      final cleanAsset = line.jumpscareAsset?.replaceFirst('assets/images/', '');
      if (cleanAsset == 'jumpscare2.png') {
        await triggerJumpscareTwo(
          sheetAsset: 'jumpscare2.png',
          audioAsset: line.audioAsset ?? 'jumpscare_1.wav',
        );
      } else {
        await triggerJumpscare(
          imageAsset: line.jumpscareAsset,
          audioAsset: line.audioAsset,
        );
      }
      _advancing = false;
      if (session != _dialogueSession || !_dialogueOpen) return;
    }

    activeDialogue.value = line;

    if (line.autoTeleport != null) {
      final dest = line.autoTeleport!;
      loadMap(dest.mapName, spawnX: dest.spawnX, spawnY: dest.spawnY);
    }
    if (line.setFlag == 'hadel_killed') {
      for (final npc in world.children.whereType<NpcComponent>().toList()) {
        npc.removeFromParent();
      }
      await _spawnDeadHadelSprite(Vector2(320, 505));
    }
  }

  Future<void> loadMap(String mapFileName,
      {required double spawnX, required double spawnY}) async {
    final fileName =
    mapFileName.endsWith('.tmx') ? mapFileName : '$mapFileName.tmx';

    if (currentMapFile.isNotEmpty &&
        !StoryScript.isMapAllowedForScene(this, fileName)) {
      startDialogue([
        DialogueLine(
          speaker: 'James',
          text: 'I probably shouldnt go there',
        ),
      ]);
      return;
    }

    isTransitioning.value = true;
    overlays.add('TransitionOverlay');
    await Future.delayed(const Duration(milliseconds: 350));

    try {
      final loadedMap = await TiledComponent.load(fileName, Vector2.all(32));

      world.removeAll(world.children);
      currentMap = loadedMap;
      await world.add(currentMap!);

      currentMapFile = fileName;
      _parseCollisions();
      await _parsePortals();
      _parseInteractables();
      await spawnNpcsForMap(fileName);
      await onMapLoaded(fileName);
    } catch (e) {
      debugPrint(
          'Map "$mapFileName" not found yet ($e). Loading fallback test room.');
      world.removeAll(world.children);
      await world.add(RectangleComponent(
        size: Vector2(640, 480),
        paint: Paint()..color = const Color(0xFF1A1A1D),
      ));
    }

    player = PlayerComponent(position: Vector2(spawnX, spawnY));
    await world.add(player);
    if (!camera.viewport.children.any((c) => c is NextObjectiveArrowComponent)) {
      await camera.viewport.add(NextObjectiveArrowComponent());
    }
    camera.follow(player);
    camera.viewfinder.zoom = defaultZoom;

    await Future.delayed(const Duration(milliseconds: 150));
    isTransitioning.value = false;
    await Future.delayed(const Duration(milliseconds: 350));
    overlays.remove('TransitionOverlay');
    await onMapReady(fileName);
  }

  Future<void> spawnNpcsForMap(String mapName) async {
    world.children
        .whereType<NpcComponent>()
        .forEach((npc) => npc.removeFromParent());

    if (mapName == 'office_place.tmx') {
      await spawnNpc(
        spriteAsset: 'Characters/Amelia_idle_anim_16x16.png',
        position: Vector2(873, 261),
        dialogueId: 'scene2_sara',
      );
      await spawnNpc(
        spriteAsset: 'Characters/Bob_idle_anim_16x16.png',
        position: Vector2(941, 757),
        dialogueId: 'scene2_hamza',
      );
      await spawnNpc(
        spriteAsset: 'Chan.png',
        position: Vector2(120, 260),
        dialogueId: 'scene2_chan',
      );
      await spawnNpc(
        spriteAsset: 'Mitchell.png',
        position: Vector2(335, 750),
        dialogueId: 'scene2_mitchell',
      );
    }
    if (mapName == 'cafe.tmx') {
      await spawnNpc(
        spriteAsset: 'mother.png',
        position: Vector2(222, 82),
        dialogueId: 'scene4_cafe_mother',
      );
    }
    if (mapName == 'friend_house_ground.tmx' && !storyFlags.contains('hadel_killed')) {
      await spawnNpc(
        spriteAsset: 'Characters/Bob_idle_anim_16x16.png',
        position: Vector2(320, 505),
        dialogueId: 'scene11_confrontation',
      );
    }
    if (mapName == 'friend_house_ground.tmx' && storyFlags.contains('hadel_killed')) {
      await _spawnDeadHadelSprite(Vector2(320, 505));
    }
  }

  void _parseCollisions() {
    final group = currentMap?.tileMap.getLayer<ObjectGroup>('Collisions');
    if (group == null) return;
    for (final obj in group.objects) {
      world.add(WallHitbox(
        position: Vector2(obj.x, obj.y),
        size: Vector2(obj.width, obj.height),
      ));
    }
  }

  Future<void> spawnNpc({
    required String spriteAsset,
    required Vector2 position,
    required String dialogueId,
    int amount = 6,
    double stepTime = 0.16,
    Vector2? frameSize,
    Vector2? texturePosition,
    bool autoTrigger = false,
  }) async {
    await world.addAll([
      NpcComponent(
        spriteAsset: spriteAsset,
        position: position,
        amount: amount,
        stepTime: stepTime,
        frameSize: frameSize,
        texturePosition: texturePosition,
      ),
      WallHitbox(
        position: Vector2(position.x - 8, position.y + 10),
        size: Vector2(16, 14),
      ),
      InteractableZone(
        dialogueId: dialogueId,
        autoTrigger: autoTrigger,
        position: Vector2(position.x - 24, position.y - 6),
        size: Vector2(48, 46),
      ),
    ]);
  }

  Future<void> _parsePortals() async {
    final group = currentMap?.tileMap.getLayer<ObjectGroup>('Portals');
    if (group == null) return;

    for (final obj in group.objects) {
      var targetMap = obj.properties.getValue<String>('targetMap') ?? '';
      var spawnX = (obj.properties.getValue<num>('spawnX') ?? 100).toDouble();
      var spawnY = (obj.properties.getValue<num>('spawnY') ?? 100).toDouble();

      final redirect = redirectPortal(currentMapFile, targetMap);
      if (redirect != null) {
        targetMap = redirect.targetMap;
        spawnX = redirect.spawnX;
        spawnY = redirect.spawnY;
      }

      final portal = PortalZone(
        position: Vector2(obj.x, obj.y),
        size: Vector2(obj.width, obj.height),
        targetMap: targetMap,
        spawnX: spawnX,
        spawnY: spawnY,
        isLocked: obj.properties.getValue<bool>('locked') ?? false,
        lockMessage: obj.properties.getValue<String>('lockMessage'),
        minScene: obj.properties.getValue<int>('minScene'),
        maxScene: obj.properties.getValue<int>('maxScene'),
      );
      if (portal.isLocked &&
          (storyFlags.contains('has_basement_key') ||
              (portal.targetMap == 'elevator.tmx' &&
                  storyFlags.contains('has_hamza_report')))) {
        portal.isLocked = false;
      }
      await world.add(portal);
    }
  }

  void _parseInteractables() {
    final group = currentMap?.tileMap.getLayer<ObjectGroup>('Interactables');
    if (group == null) {
      debugPrint('[interactables] NO layer named "Interactables" in this map');
      return;
    }

    for (final obj in group.objects) {
      final activeScene = obj.properties.getValue<int>('activeScene') ?? 0;
      final dialogueId = obj.properties.getValue<String>('dialogueId') ?? '';

      if (activeScene > 0 && currentScene != activeScene) {
        debugPrint('[interactables] SKIPPED "${obj.name}" dialogueId="$dialogueId": '
            'activeScene=$activeScene but currentScene=$currentScene');
        continue;
      }

      final reach = (obj.properties.getValue<num>('reach') ?? 6).toDouble();
      var zoneX = obj.x;
      var zoneY = obj.y;
      var zoneW = obj.width;
      var zoneH = obj.height;

      if (dialogueId == 'scene9_desk_investigate') {
        zoneX = 305.387;
        zoneY = 357.549;
        zoneW = 4.74203;
        zoneH = 8.53566;
      }

      final autoTrigger = obj.properties.getValue<bool>('autoTrigger') ?? false;
      final spriteName = obj.properties.getValue<String>('sprite') ?? '';

      world.add(
        InteractableZone(
          dialogueId: dialogueId,
          autoTrigger: autoTrigger,
          position: Vector2(zoneX - reach, zoneY - reach),
          size: Vector2(zoneW + reach * 2, zoneH + reach * 2),
        ),
      );

      if (spriteName.trim().isNotEmpty) {
        world.add(
          NpcComponent(
            spriteAsset: spriteName.trim(),
            position: Vector2(zoneX, zoneY - 16),
          ),
        );
        world.add(
          WallHitbox(
            position: Vector2(zoneX + 4, zoneY + 16),
            size: Vector2(16, 14),
          ),
        );
      }
    }
  }

  Future<void> _spawnDeadHadelSprite(Vector2 floorPos) async {
    try {
      // Remove the old Hadel interactable zone so it can't trigger old dialogue.
      for (final zone in world.children.whereType<InteractableZone>().toList()) {
        if (zone.dialogueId == 'scene11_confrontation') {
          zone.removeFromParent();
        }
      }

      final img = await images.load('hadel_dead.png');
      final deadSprite = SpriteComponent(
        sprite: Sprite(img),
        position: floorPos,
        size: Vector2(28, 28),
        anchor: Anchor.center,
        priority: 5,
      )..angle = 1.5708; // rotated sideways on the floor, no dark box filter

      // Spawn a contact/interact zone that triggers a distinct dead-Hadel line.
      final deadZone = InteractableZone(
        dialogueId: 'scene12_dead_hadel',
        autoTrigger: true,
        position: Vector2(floorPos.x - 20, floorPos.y - 20),
        size: Vector2(40, 40),
      );

      await world.addAll([deadSprite, deadZone]);
    } catch (e) {
      debugPrint('Could not spawn dead Hadel sprite: $e');
    }
  }

  bool isCutsceneActive = false;

  Future<void> triggerJumpscareTwo({
    String sheetAsset = 'jumpscare2.png',
    String? audioAsset = 'jumpscare_1.wav',
    int frameCount = 40, // 4000x5120 sheet with 800x640 frames = 5 columns x 8 rows
    int columns = 5,
    double stepTime = 0.03,
    Vector2? frameSize,
  }) async {
    try {
      final sheet = await images.load(sheetAsset);
      final size = frameSize ?? Vector2(800, 640);

      final anim = SpriteAnimation.fromFrameData(
        sheet,
        SpriteAnimationData.sequenced(
          amount: frameCount,
          amountPerRow: columns,
          stepTime: stepTime,
          textureSize: size,
          loop: false,
        ),
      );

      activeJumpscareTwoAnimation.value = anim;
      overlays.add('JumpscareTwoOverlay');

      if (audioAsset != null && audioAsset.isNotEmpty) {
        try {
          await FlameAudio.play(audioAsset);
        } catch (_) {
          debugPrint('Audio "$audioAsset" failed to play.');
        }
      }

      final totalMs = (frameCount * stepTime * 1000).round();
      await Future.delayed(Duration(milliseconds: totalMs));
    } catch (e) {
      debugPrint('Failed to load jumpscare2 sheet "$sheetAsset": $e');
    } finally {
      overlays.remove('JumpscareTwoOverlay');
      activeJumpscareTwoAnimation.value = null;
    }
  }

  Future<void> triggerJumpscare({String? imageAsset, String? audioAsset}) async {
    String validAsset = 'FLASH_FALLBACK';
    if (imageAsset != null) {
      try {
        final cleanName = imageAsset.replaceFirst('assets/images/', '');
        await images.load(cleanName);
        validAsset = cleanName;
      } catch (_) {
        validAsset = 'FLASH_FALLBACK';
      }
    }
    activeJumpscare.value = validAsset;
    overlays.add('JumpscareOverlay');

    if (audioAsset != null) {
      try {
        await FlameAudio.play(audioAsset);
      } catch (_) {
        debugPrint('Audio "$audioAsset" failed to play.');
      }
    }
    await Future.delayed(const Duration(milliseconds: 250));
    overlays.remove('JumpscareOverlay');
    activeJumpscare.value = null;
  }
}

class NpcComponent extends SpriteAnimationComponent
    with HasGameRef<MorselessGame> {
  final String spriteAsset;
  final int amount;
  final double stepTime;
  final Vector2 frameSize;
  final Vector2 texturePosition;
  final bool loop;

  NpcComponent({
    required this.spriteAsset,
    required super.position,
    this.amount = 6,
    this.stepTime = 0.16,
    Vector2? frameSize,
    Vector2? texturePosition,
    this.loop = true,
  })  : frameSize = frameSize ?? Vector2(16, 32),
        texturePosition = texturePosition ?? Vector2(16 * 18, 0),
        super(size: Vector2(24, 48), anchor: Anchor.center, priority: 10);

  @override
  Future<void> onLoad() async {
    try {
      final sheet = await gameRef.images.load(spriteAsset);
      animation = SpriteAnimation.fromFrameData(
        sheet,
        SpriteAnimationData.sequenced(
          amount: amount,
          stepTime: stepTime,
          textureSize: frameSize,
          texturePosition: texturePosition,
          loop: loop,
        ),
      );
    } catch (e) {
      debugPrint('Could not load NPC sprite $spriteAsset: $e');
    }
  }
}

class PortalRedirect {
  const PortalRedirect(this.targetMap, this.spawnX, this.spawnY);
  final String targetMap;
  final double spawnX;
  final double spawnY;
}