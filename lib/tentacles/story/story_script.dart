import 'package:flutter/foundation.dart';
import '../morseless_game.dart';

/// One step of the story. A beat fires when the player either
///  - interacts with something whose Tiled `dialogueId` == [interact], or
///  - finishes loading the map called [enterMap],
/// AND all the conditions below are true. It then plays a [dialogue] or a
/// [cutscene] (never both).
///
/// Beats are checked TOP TO BOTTOM and the first match wins, so list them in
/// story order, and put the more specific one first when two beats share an
/// interact id.
class StoryBeat {
  const StoryBeat({
    required this.id,
    this.interact,
    this.enterMap,
    this.scene,
    this.requires = const [],
    this.forbids = const [],
    this.dialogue,
    this.cutscene,
    this.setFlags = const [],
    this.setScene,
    this.repeatable = false,
  });

  final String id; // unique name, used for the "already done" flag
  final String? interact; // Tiled dialogueId of the object / NPC
  final String? enterMap; // e.g. 'cafe.tmx'
  final int? scene; // currentScene must equal this (null = any scene)
  final List<String> requires; // flags that must all be set
  final List<String> forbids; // flags that must all be unset
  final String? dialogue; // DialogueRepository / CutsceneDialogue id
  final String? cutscene; // CutsceneLibrary id
  final List<String> setFlags; // added when the beat starts
  final int? setScene; // changes currentScene when the beat starts
  final bool repeatable; // false = plays once, then never matches again

  String get doneFlag => 'beat_done_$id';

  bool matches(MorselessGame g) {
    if (scene != null && g.currentScene != scene) return false;
    for (final f in requires) {
      if (!g.storyFlags.contains(f)) return false;
    }
    for (final f in forbids) {
      if (g.storyFlags.contains(f)) return false;
    }
    if (!repeatable && g.storyFlags.contains(doneFlag)) return false;
    return true;
  }
}

class StoryScript {
  /// THE STORY, IN ORDER. Interact ids marked (Tiled) are the `dialogueId`
  /// property on the object in your .tmx. Map names are guesses, rename them.
  static const List<StoryBeat> beats = [
    // ---- Scene 2: office. boss_talk is started from code in
    // startSceneOneSequence. Hamza is handled in dialogue_exec.interact. ----

    // ---- Scene 3: report handed over, heading for the elevator ----
    StoryBeat(
      id: 'leave_office',
      enterMap: 'elevator.tmx',
      scene: 3,
      requires: ['has_hamza_report'],
      cutscene: 'leave_office_monologue',
    ),
    // reception first visit is still handled in dialogue_exec (scene3_receptionist
    // sets scene 4)

    // ---- Scene 4: cafe ----
    StoryBeat(
      id: 'cafe_hadel',
      enterMap: 'cafe.tmx',
      scene: 4,
      cutscene: 'cafe_hadel', // last line sets scene 5
    ),

    // ---- Scene 5: walk home ----
    StoryBeat(
      id: 'walk_home',
      enterMap: 'outside_player_house.tmx',
      scene: 5,
      cutscene: 'walk_home_paranoia', // last line sets scene 6
    ),

    // ---- Scene 6: bed -> fridge -> bed (dream) ----
    // Tiled: bed object dialogueId = 'bed_home', fridge = 'fridge_home'.
    // Remove `activeScene` from both so the same objects work in scene 6 AND 14.

    // 6a. first time at the bed: he's hungry, this unlocks the fridge
    StoryBeat(
      id: 'bed_hungry',
      interact: 'bed_home',
      scene: 6,
      forbids: ['told_to_check_fridge'],
      dialogue: 'scene6_bed_hungry',
      setFlags: ['told_to_check_fridge'],
    ),
    // 6b. fridge before the hint: nothing happens yet (repeatable)
    StoryBeat(
      id: 'fridge_too_early',
      interact: 'fridge_home',
      scene: 6,
      forbids: ['told_to_check_fridge'],
      dialogue: 'scene6_fridge_early',
      repeatable: true,
    ),
    // 6c. fridge after the hint: the real dialogue (it sets checked_empty_fridge)
    StoryBeat(
      id: 'fridge_check',
      interact: 'fridge_home',
      scene: 6,
      requires: ['told_to_check_fridge'],
      dialogue: 'scene6_fridge',
    ),
    // 6d. bed after the fridge: dream cutscene, chains into the wake-up
    //     commentary. James isn't on screen, he only talks.
    //     (scene6_dream_bank sets scene 7, scene7_wake sets scene 8)
    StoryBeat(
      id: 'bed_dream',
      interact: 'bed_home',
      scene: 6,
      requires: ['checked_empty_fridge'],
      cutscene: 'dream_bank',
    ),
    // 6e. bed after the hint but before the fridge
    StoryBeat(
      id: 'bed_not_yet',
      interact: 'bed_home',
      scene: 6,
      requires: ['told_to_check_fridge'],
      forbids: ['checked_empty_fridge'],
      dialogue: 'scene6_bed_notyet',
      repeatable: true,
    ),

    // 6f. fridge on the morning after the dream
    StoryBeat(
      id: 'fridge_morning',
      interact: 'fridge_home',
      scene: 8,
      dialogue: 'scene8_fridge_empty',
      repeatable: true,
    ),

    // ---- Scene 8: next morning, back at work ----
    StoryBeat(
      id: 'reception_morning',
      enterMap: 'reception.tmx',
      scene: 8,
      dialogue: 'scene8_reception', // last line sets scene 9
    ),

    // Arriving at work through the elevator. Plays nothing, it just sets a flag
    // so the elevator goes back to reception afterwards (see portalRedirects).
    StoryBeat(
      id: 'arrive_at_work',
      enterMap: 'office_place.tmx',
      scene: 9,
      setFlags: ['arrived_at_work'],
    ),

    // ---- Scene 9: desk. Tiled: desk object dialogueId = 'scene9_desk_investigate'
    StoryBeat(
      id: 'research_hadel',
      interact: 'scene9_desk_investigate',
      scene: 9,
      cutscene: 'research_hadel', // boss line sets scene 10
    ),

    // ---- Scene 10: leaving work, paranoia, Hadel's door ----
    StoryBeat(
      id: 'paranoia_street',
      enterMap: 'road_four.tmx',
      scene: 10,
      cutscene: 'paranoia_street',
    ),
    StoryBeat(
      id: 'hadel_front_door',
      interact: 'scene10_front_door',
      scene: 10,
      dialogue: 'scene10_front_door', // teleports to friends_house, sets 11
    ),

    // ---- Scene 11: confrontation inside Hadel's house ----
    StoryBeat(
      id: 'confrontation',
      enterMap: 'friend_house_ground.tmx',
      scene: 11,
      dialogue: 'scene11_confrontation', // sets scene 12
    ),

    // ---- Scene 12: search the house ----
    StoryBeat(
      id: 'under_bed',
      interact: 'scene12_under_bed',
      scene: 12,
      dialogue: 'scene12_under_bed',
    ),
    StoryBeat(
      id: 'bloody_toilet',
      interact: 'scene12_bloody_toilet',
      scene: 12,
      dialogue: 'scene12_bloody_toilet', // sets has_basement_key + scene 13
    ),

    // ---- Scene 13: basement (hostages -> confrontation -> dark explanation)
    StoryBeat(
      id: 'basement',
      enterMap: 'friend_house_basement.tmx',
      scene: 13,
      cutscene: 'hostages_locked', // chains into dark_explanation, sets 14
    ),

    // ---- Scene 14: home, sleep, the end ----
    StoryBeat(
      id: 'ending',
      interact: 'bed_home',
      scene: 14,
      cutscene: 'sleep_ending',
    ),
  ];

  /// 'maps/Cafe.tmx' and 'cafe' both become 'cafe'.
  static String _norm(String m) {
    var x = m.replaceAll('\\', '/').split('/').last.toLowerCase();
    if (x.endsWith('.tmx')) x = x.substring(0, x.length - 4);
    return x;
  }

  /// Redirect a Tiled portal for a while. Evaluated every time a map loads,
  /// so it switches back on its own when the scene/flags no longer match.
  static const List<PortalRedirectRule> portalRedirects = [
    // Morning at work: the elevator exit leads to the OFFICE instead of
    // reception, until he has arrived there (flag set by 'arrive_at_work').
    // TODO: set spawnX/spawnY to the spot just outside the elevator in
    // office_place.tmx.
    PortalRedirectRule(
      map: 'elevator.tmx',
      fromTarget: 'reception.tmx', // the portal's targetMap in Tiled
      toMap: 'office_place.tmx',
      spawnX: 64, // just right of the office elevator door
      spawnY: 170,
      minScene: 9,
      maxScene: 9,
      forbids: ['arrived_at_work'],
    ),
  ];

  static PortalRedirect? redirect(
      MorselessGame g, String map, String target) {
    for (final r in portalRedirects) {
      if (r.matches(g, map, target)) {
        return PortalRedirect(r.toMap, r.spawnX, r.spawnY);
      }
    }
    return null;
  }

  static StoryBeat? matchInteract(String id, MorselessGame g) {
    _log(g, 'interact "$id"', (b) => b.interact == id);
    for (final b in beats) {
      if (b.interact == id && b.matches(g)) return b;
    }
    return null;
  }

  /// True if any beat uses this interact id (so "no match" means "nothing to
  /// say right now" instead of falling back to a plain dialogue lookup).
  static bool hasInteractBeats(String id) =>
      beats.any((b) => b.interact == id);

  /// Debug helper: explains why no beat matched. Call it when nothing happens.
  static String why(MorselessGame g, {String? interact, String? map}) {
    final out = StringBuffer(
        '[story] scene=${g.currentScene} flags=${g.storyFlags.toList()}\n');
    var any = false;
    for (final b in beats) {
      final relevant = (interact != null && b.interact == interact) ||
          (map != null && b.enterMap == map);
      if (!relevant) continue;
      any = true;
      final why = <String>[];
      if (b.scene != null && g.currentScene != b.scene) {
        why.add('needs scene ${b.scene}');
      }
      for (final f in b.requires) {
        if (!g.storyFlags.contains(f)) why.add('missing flag "$f"');
      }
      for (final f in b.forbids) {
        if (g.storyFlags.contains(f)) why.add('blocked by flag "$f"');
      }
      if (!b.repeatable && g.storyFlags.contains(b.doneFlag)) {
        why.add('already played');
      }
      out.writeln('  beat "${b.id}": ${why.isEmpty ? 'MATCHES' : why.join(', ')}');
    }
    if (!any) {
      out.writeln('  no beat uses ${interact != null ? 'interact id "$interact"' : 'map "$map"'}');
    }
    return out.toString();
  }

  static StoryBeat? matchEnterMap(String map, MorselessGame g) {
    final m = _norm(map);
    _log(g, 'map "$map"', (b) => b.enterMap != null && _norm(b.enterMap!) == m);
    for (final b in beats) {
      if (b.enterMap != null && _norm(b.enterMap!) == m && b.matches(g)) {
        return b;
      }
    }
    return null;
  }

  /// Debug output: why each candidate beat did or didn't fire.
  /// Look for lines starting with [story] in the console.
  static void _log(
      MorselessGame g, String what, bool Function(StoryBeat) isCandidate) {
    if (!kDebugMode) return;
    debugPrint('[story] $what | scene=${g.currentScene} flags=${g.storyFlags}');
    final candidates = beats.where(isCandidate).toList();
    if (candidates.isEmpty) {
      debugPrint('[story]   no beat uses this id/map name. Check spelling '
          'against your Tiled dialogueId / .tmx file name.');
      return;
    }
    for (final b in candidates) {
      final why = <String>[];
      if (b.scene != null && g.currentScene != b.scene) {
        why.add('needs scene ${b.scene}');
      }
      for (final f in b.requires) {
        if (!g.storyFlags.contains(f)) why.add('missing flag $f');
      }
      for (final f in b.forbids) {
        if (g.storyFlags.contains(f)) why.add('forbidden flag $f is set');
      }
      if (!b.repeatable && g.storyFlags.contains(b.doneFlag)) {
        why.add('already played');
      }
      debugPrint('[story]   ${b.id}: ${why.isEmpty ? "FIRES" : why.join(", ")}');
    }
  }
}

String _norm(String m) => m.replaceAll('.tmx', '');

class PortalRedirectRule {
  const PortalRedirectRule({
    required this.map,
    required this.fromTarget,
    required this.toMap,
    required this.spawnX,
    required this.spawnY,
    this.minScene,
    this.maxScene,
    this.requires = const [],
    this.forbids = const [],
  });

  final String map; // map that contains the portal
  final String fromTarget; // that portal's targetMap in Tiled
  final String toMap;
  final double spawnX;
  final double spawnY;
  final int? minScene;
  final int? maxScene;
  final List<String> requires;
  final List<String> forbids;

  bool matches(MorselessGame g, String currentMap, String target) {
    if (_norm(currentMap) != _norm(map)) return false;
    if (_norm(target) != _norm(fromTarget)) return false;
    if (minScene != null && g.currentScene < minScene!) return false;
    if (maxScene != null && g.currentScene > maxScene!) return false;
    for (final f in requires) {
      if (!g.storyFlags.contains(f)) return false;
    }
    for (final f in forbids) {
      if (g.storyFlags.contains(f)) return false;
    }
    return true;
  }
}