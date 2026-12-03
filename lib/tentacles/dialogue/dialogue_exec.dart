import 'dart:async';
import 'package:flame/components.dart';
import 'package:flame_audio/flame_audio.dart';
import 'package:morseless/tentacles/morseless_game.dart';
import 'package:flutter/foundation.dart';
import '../story/story_script.dart';

import '../components/player_components.dart';
import '../components/portal_zones.dart';
import '../cutscenes/cutscene_library.dart';
import '../cutscenes/cutscene_runner.dart';

class MorselessDialogueExec extends MorselessGame {
  static final Vector2 bossDeskPosition = Vector2(1133, 506);
  bool _receptionDialoguePending = false;
  static final Vector2 receptionistPosition = Vector2(343, 207);
  static final Vector2 scene9ChairPosition = Vector2(305.387, 357.549);

  bool get isElevatorUnlocked => storyFlags.contains(flagGotHamzaReport);

  static const String bossIdleAsset = 'Characters/Adam_idle_anim_16x16.png';
  static const String bossWalkAsset = 'Characters/Adam_run_16x16.png';
  static final Vector2 characterFrameSize = Vector2(16, 32);
  static final Vector2 characterRenderSize = Vector2(24, 48);
  static const String flagGotHamzaReport = 'has_hamza_report';
  static const String hamzaDialogueId = 'scene2_hamza';

  @override
  Future<void> onLoad() async {
    camera.viewfinder.anchor = Anchor.center;
    camera.viewfinder.zoom = MorselessGame.defaultZoom;
    await Future.wait([
      images.load('Jumpscare.png'),
      images.load('office.png'),
      images.load(bossIdleAsset),
      images.load(bossWalkAsset),
      images.load('receptiongrid.png'),
      FlameAudio.audioCache.load('jumpscare.wav'),
    ]);
    await add(ambience);
    startSceneOneSequence();
  }

  @override
  Future<void> startSceneOneSequence() async {
    await loadMap('begin.tmx', spawnX: 616, spawnY: 454);
    await Future.delayed(const Duration(seconds: 5));
    for (int i = 1; i <= 6; i++) {
      await showDialogueAndWait('scene1_$i', interrupt: true);
      await Future.delayed(const Duration(seconds: 2));
    }
    await showDialogueAndWait('scene1_7', interrupt: true);
    await Future.delayed(const Duration(milliseconds: 700));
    currentScene = 2;
    await loadMap('office_place.tmx', spawnX: 297, spawnY: 351);
    await _runSceneTwoOfficeCutsceneAndWalk();
  }

  Future<void> _runSceneTwoOfficeCutsceneAndWalk() async {
    await playCutsceneId('boss_talk');
    unawaited(_bossWalksToDesk());
  }

  Future<void> _bossWalksToDesk() async {
    final walkingBoss = NpcComponent(
      spriteAsset: bossWalkAsset,
      position: Vector2(140, 600),
      amount: 6,
      stepTime: 0.11,
      frameSize: characterFrameSize,
      texturePosition: Vector2(16 * 12, 0),
    );

    await world.add(walkingBoss);
    await _walkComponentTo(walkingBoss, bossDeskPosition, speed: 65.0);
    walkingBoss.removeFromParent();

    await spawnNpc(
      spriteAsset: bossIdleAsset,
      position: bossDeskPosition,
      dialogueId: 'scene2_boss',
      amount: 6,
      stepTime: 0.16,
      frameSize: characterFrameSize,
      texturePosition: Vector2(16 * 18, 0),
    );
  }

  @override
  void interact(String dialogueId) {
    if (!canInteractNow) return;

    // Normalize scene 9 if player has completed morning/reception progression
    if (dialogueId == 'scene9_desk_investigate' &&
        currentScene < 9 &&
        (storyFlags.contains('woke_from_bank_dream') ||
            storyFlags.contains('beat_done_reception_morning'))) {
      currentScene = 9;
    }

    if (dialogueId == hamzaDialogueId) {
      super.interact(dialogueId);
      if (!storyFlags.contains(flagGotHamzaReport)) {
        storyFlags.add(flagGotHamzaReport);
        _unlockElevatorPortal();
      }
      return;
    }

    final beat = StoryScript.matchInteract(dialogueId, this);
    if (beat != null) {
      if (dialogueId == 'scene9_desk_investigate') {
        unawaited(_runScene9ChairSequence(beat));
      } else {
        unawaited(runBeat(beat));
      }
      return;
    }
    if (StoryScript.hasInteractBeats(dialogueId)) return;

    super.interact(dialogueId);
  }

  Future<void> _runScene9ChairSequence(StoryBeat beat) async {
    player.canMove = false;
    player.moveDirection = Vector2.zero();
    // Align player feet hitbox (offset +4, +34) directly onto the chair coordinates
    player.position = Vector2(
      scene9ChairPosition.x - 4,
      scene9ChairPosition.y - 34,
    );
    player.faceDirection(FacingDirection.left);
    await Future.delayed(const Duration(milliseconds: 450));
    await runBeat(beat);
    player.position = Vector2(
      271,
      391,
    );
  }

  Future<void> runBeat(StoryBeat b) async {
    if (!b.repeatable) storyFlags.add(b.doneFlag);
    storyFlags.addAll(b.setFlags);
    if (b.setScene != null) currentScene = b.setScene!;

    if (b.cutscene != null) {
      await playCutsceneId(b.cutscene!);
    } else if (b.dialogue != null) {
      await showDialogueAndWait(b.dialogue!);
    }
  }

  Future<void> _runMapBeats(String mapFileName) async {
    final beat = StoryScript.matchEnterMap(mapFileName, this);
    if (beat != null) await runBeat(beat);
  }

  @override
  Future<void> spawnNpcsForMap(String mapName) async {
    await super.spawnNpcsForMap(mapName);
    if (mapName == 'reception.tmx' &&
        storyFlags.contains('entered_reception_first_time')) {
      await _spawnReceptionist();
    }
  }

  void _unlockElevatorPortal() {
    for (final portal in world.children.whereType<PortalZone>()) {
      if (portal.targetMap == 'elevator.tmx' ||
          portal.targetMap == 'elevator_door') {
        portal.isLocked = false;
      }
    }
  }

  @override
  Future<void> onMapLoaded(String mapFileName) async {
    if (mapFileName == 'office_place.tmx' &&
        currentScene < 9 &&
        (storyFlags.contains('woke_from_bank_dream') ||
            storyFlags.contains('beat_done_reception_morning'))) {
      currentScene = 9;
    }

    if (mapFileName == 'office_place.tmx' &&
        storyFlags.contains(flagGotHamzaReport)) {
      _unlockElevatorPortal();
    }

    if (mapFileName == 'reception.tmx' &&
        !storyFlags.contains('entered_reception_first_time')) {
      storyFlags.add('entered_reception_first_time');

      await _spawnReceptionist();
      _receptionDialoguePending = true;

      await playReceptionEntryJumpscare(
        sheetAsset: 'receptiongrid.png',
        audioAsset: 'jumpscare_1.wav',
        frameCount: 48,
        columns: 8,
        stepTime: 0.03,
        frameSize: Vector2(800, 640),
      );
    }
  }

  @override
  Future<void> onMapReady(String mapFileName) async {
    if (_receptionDialoguePending) {
      _receptionDialoguePending = false;
      player.canMove = false;
      await Future.delayed(const Duration(milliseconds: 1200));
      await showDialogueAndWait('scene3_receptionist');
      return;
    }
    await _runMapBeats(mapFileName);
  }

  @override
  PortalRedirect? redirectPortal(String map, String targetMap) =>
      StoryScript.redirect(this, map, targetMap);

  static final Vector2 receptionistMorningPosition = Vector2(461, 328);

  Future<void> _spawnReceptionist() {
    final later = currentScene >= 8;
    return spawnNpc(
      spriteAsset: 'recep.png',
      position: later ? receptionistMorningPosition : receptionistPosition,
      dialogueId: later ? 'receptionist_idle' : 'scene3_receptionist',
    );
  }

  Future<void> playReceptionEntryJumpscare({
    required String sheetAsset,
    String? audioAsset,
    int frameCount = 48,
    int columns = 8,
    double stepTime = 0.03,
    required Vector2 frameSize,
  }) async {
    try {
      final sheet = await images.load(sheetAsset);
      debugPrint('Jumpscare sheet loaded: ${sheet.width} x ${sheet.height}');

      final anim = SpriteAnimation.fromFrameData(
        sheet,
        SpriteAnimationData.sequenced(
          amount: frameCount,
          amountPerRow: columns,
          stepTime: stepTime,
          textureSize: frameSize,
          loop: false,
        ),
      );

      activeJumpscareAnimation.value = anim;
      overlays.add('ReceptionJumpscareOverlay');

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
      debugPrint('Failed to load reception jumpscare sheet "$sheetAsset": $e');
    } finally {
      overlays.remove('ReceptionJumpscareOverlay');
      activeJumpscareAnimation.value = null;
    }
  }

  Future<void> _walkComponentTo(
      PositionComponent target,
      Vector2 destination, {
        required double speed,
      }) async {
    final completer = Completer<void>();
    late TimerComponent walker;

    walker = TimerComponent(
      period: 1 / 60,
      repeat: true,
      onTick: () {
        if (!target.isMounted) {
          walker.removeFromParent();
          if (!completer.isCompleted) completer.complete();
          return;
        }

        final delta = destination - target.position;
        final distance = delta.length;
        final step = speed * (1 / 60);

        if (distance <= step) {
          target.position = destination.clone();
          walker.removeFromParent();
          if (!completer.isCompleted) completer.complete();
          return;
        }

        target.position += delta.normalized() * step;
      },
    );

    await world.add(walker);
    await completer.future;
  }
}