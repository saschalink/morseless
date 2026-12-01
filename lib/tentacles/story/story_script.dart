import 'package:flutter/foundation.dart';

import '../morseless_game.dart';

class StoryBeat {
  const StoryBeat({
    required this.id,
    this.enterMap,
    this.interact,
    this.scene,
    this.requires = const [],
    this.forbids = const [],
    this.dialogue,
    this.cutscene,
    this.setScene,
    this.setFlags = const [],
    this.repeatable = false,
  });

  final String id;
  final String? enterMap;
  final String? interact;
  final int? scene;
  final List<String> requires;
  final List<String> forbids;
  final String? dialogue;
  final String? cutscene;
  final int? setScene;
  final List<String> setFlags;
  final bool repeatable;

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
  static const List<StoryBeat> beats = [
    StoryBeat(
      id: 'leave_office',
      enterMap: 'elevator.tmx',
      scene: 3,
      requires: ['has_hamza_report'],
      cutscene: 'leave_office_monologue',
    ),
    StoryBeat(
      id: 'cafe_hadel',
      enterMap: 'cafe.tmx',
      scene: 4,
      cutscene: 'cafe_hadel',
    ),
    StoryBeat(
      id: 'walk_home',
      enterMap: 'outside_player_house.tmx',
      scene: 5,
      cutscene: 'walk_home_paranoia',
    ),
    StoryBeat(
      id: 'bed_hungry',
      interact: 'bed_home',
      scene: 6,
      forbids: ['told_to_check_fridge'],
      dialogue: 'scene6_bed_hungry',
      setFlags: ['told_to_check_fridge'],
    ),
    StoryBeat(
      id: 'fridge_too_early',
      interact: 'fridge_home',
      scene: 6,
      forbids: ['told_to_check_fridge'],
      dialogue: 'scene6_fridge_early',
      repeatable: true,
    ),
    StoryBeat(
      id: 'fridge_check',
      interact: 'fridge_home',
      scene: 6,
      requires: ['told_to_check_fridge'],
      dialogue: 'scene6_fridge',
    ),
    StoryBeat(
      id: 'bed_dream',
      interact: 'bed_home',
      scene: 6,
      requires: ['checked_empty_fridge'],
      cutscene: 'dream_bank',
    ),
    StoryBeat(
      id: 'bed_not_yet',
      interact: 'bed_home',
      scene: 6,
      requires: ['told_to_check_fridge'],
      forbids: ['checked_empty_fridge'],
      dialogue: 'scene6_bed_notyet',
      repeatable: true,
    ),
    StoryBeat(
      id: 'fridge_morning',
      interact: 'fridge_home',
      scene: 8,
      dialogue: 'scene8_fridge_empty',
      repeatable: true,
    ),
    StoryBeat(
      id: 'reception_morning',
      enterMap: 'reception.tmx',
      scene: 8,
      dialogue: 'scene8_reception',
    ),
    StoryBeat(
      id: 'arrive_at_work',
      enterMap: 'office_place.tmx',
      scene: 9,
      setFlags: ['arrived_at_work'],
    ),
    StoryBeat(
      id: 'research_hadel',
      interact: 'scene9_desk_investigate',
      scene: 9,
      cutscene: 'research_hadel',
    ),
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
      dialogue: 'scene10_front_door',
    ),
    StoryBeat(
      id: 'confrontation',
      enterMap: 'friend_house_ground.tmx',
      scene: 11,
      dialogue: 'scene11_confrontation',
    ),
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
      dialogue: 'scene12_bloody_toilet',
    ),
    StoryBeat(
      id: 'basement',
      enterMap: 'friend_house_basement.tmx',
      scene: 13,
      cutscene: 'hostages_locked',
    ),
    StoryBeat(
      id: 'ending',
      interact: 'bed_home',
      scene: 14,
      cutscene: 'sleep_ending',
    ),
  ];

  static String normalizeMapName(String m) {
    var x = m.replaceAll('\\', '/').split('/').last.toLowerCase();
    if (!x.endsWith('.tmx')) x = '$x.tmx';
    return x;
  }

  static Set<String> allowedMapsForScene(MorselessGame g) {
    switch (g.currentScene) {
      case 1:
        return {'begin.tmx'};
      case 2:
        return {'office_place.tmx'};
      case 3:
        return {'office_place.tmx', 'elevator.tmx', 'reception.tmx'};
      case 4:
        return {
          'reception.tmx',
          'schop_one.tmx',
          'road_three.tmx',
          'cafe.tmx',
        };
      case 5:
        return {
          'cafe.tmx',
          'road_three.tmx',
          'schop_one.tmx',
          'road_two.tmx',
          'road_one.tmx',
          'outside_player_house.tmx',
        };
      case 6:
      case 7:
        return {'outside_player_house.tmx', 'player_house.tmx'};
      case 8:
        return {
          'player_house.tmx',
          'outside_player_house.tmx',
          'road_one.tmx',
          'road_two.tmx',
          'schop_one.tmx',
          'reception.tmx',
        };
      case 9:
        return {'reception.tmx', 'elevator.tmx', 'office_place.tmx'};
      case 10:
        return {
          'office_place.tmx',
          'elevator.tmx',
          'reception.tmx',
          'schop_one.tmx',
          'road_three.tmx',
          'cafe.tmx',
          'road_four.tmx',
          'road_five.tmx',
        };
      case 11:
        return {'friend_house_ground.tmx'};
      case 12:
        return {'friend_house_ground.tmx', 'friend_house_first.tmx'};
      case 13:
        return {
          'friend_house_ground.tmx',
          'friend_house_first.tmx',
          'friend_house_basement.tmx',
        };
      default:
        return {
          'friend_house_ground.tmx',
          'friend_house_first.tmx',
          'friend_house_basement.tmx',
          'road_five.tmx',
          'road_four.tmx',
          'road_three.tmx',
          'schop_one.tmx',
          'road_two.tmx',
          'road_one.tmx',
          'outside_player_house.tmx',
          'player_house.tmx',
        };
    }
  }

  static bool isMapAllowedForScene(MorselessGame g, String targetMap) {
    final normTarget = normalizeMapName(targetMap);
    return allowedMapsForScene(g).contains(normTarget);
  }

  static Set<String> objectiveTargetMaps(MorselessGame g) {
    switch (g.currentScene) {
      case 1:
        return {'begin.tmx'};
      case 2:
        return {'office_place.tmx'};
      case 3:
        return g.storyFlags.contains('has_hamza_report')
            ? {'elevator.tmx'}
            : {'office_place.tmx'};
      case 4:
        return {'cafe.tmx'};
      case 5:
        return {'outside_player_house.tmx'};
      case 6:
      case 7:
        return {'player_house.tmx'};
      case 8:
        return {'reception.tmx'};
      case 9:
        return {'office_place.tmx'};
      case 10:
        return {'road_five.tmx'};
      case 11:
        return {'friend_house_ground.tmx'};
      case 12:
        return {'friend_house_first.tmx'};
      case 13:
        return {'friend_house_basement.tmx'};
      default:
        return {'player_house.tmx'};
    }
  }

  static const List<PortalRedirectRule> portalRedirects = [
    PortalRedirectRule(
      map: 'elevator.tmx',
      fromTarget: 'reception.tmx',
      toMap: 'office_place.tmx',
      spawnX: 64,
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

  static bool hasInteractBeats(String id) =>
      beats.any((b) => b.interact == id);

  static StoryBeat? matchEnterMap(String map, MorselessGame g) {
    final m = normalizeMapName(map);
    _log(g, 'map "$map"',
            (b) => b.enterMap != null && normalizeMapName(b.enterMap!) == m);
    for (final b in beats) {
      if (b.enterMap != null &&
          normalizeMapName(b.enterMap!) == m &&
          b.matches(g)) {
        return b;
      }
    }
    return null;
  }

  static void _log(
      MorselessGame g, String what, bool Function(StoryBeat) isCandidate) {
    if (!kDebugMode) return;
    debugPrint('[story] $what | scene=${g.currentScene} flags=${g.storyFlags}');
    final candidates = beats.where(isCandidate).toList();
    if (candidates.isEmpty) {
      debugPrint('[story]   no beat uses this id/map name.');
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

  final String map;
  final String fromTarget;
  final String toMap;
  final double spawnX;
  final double spawnY;
  final int? minScene;
  final int? maxScene;
  final List<String> requires;
  final List<String> forbids;

  bool matches(MorselessGame g, String currentMap, String target) {
    if (StoryScript.normalizeMapName(currentMap) !=
        StoryScript.normalizeMapName(map)) {
      return false;
    }
    if (StoryScript.normalizeMapName(target) !=
        StoryScript.normalizeMapName(fromTarget)) {
      return false;
    }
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