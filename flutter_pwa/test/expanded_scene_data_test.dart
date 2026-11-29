import 'package:betterwaifu_prompt_builder/catalog_data.dart';
import 'package:betterwaifu_prompt_builder/expanded_scene_data.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('one hundred bilingual scenes are unique and have valid categories', () {
    expect(expandedScenes, hasLength(100));
    expect(expandedScenes.map((scene) => scene.id).toSet(), hasLength(100));
    expect(expandedScenes.map((scene) => scene.en.toLowerCase()).toSet(),
        hasLength(100));
    expect(expandedScenes.map((scene) => scene.zh).toSet(), hasLength(100));
    final existing =
        supplementalTags.map((tag) => tag.en.toLowerCase().trim()).toSet();
    for (final scene in expandedScenes) {
      expect(scene.zh.trim(), isNotEmpty, reason: scene.id);
      expect(scene.en.trim(), isNotEmpty, reason: scene.id);
      expect(sceneCategoryNames.containsKey(scene.category), isTrue,
          reason: scene.id);
      expect(sceneCategoryFor(scene.id, scene.en, indoor: scene.indoor),
          scene.category,
          reason: scene.id);
      expect(existing, isNot(contains(scene.en.toLowerCase().trim())),
          reason: scene.id);
    }
    expect(expandedScenes.where((scene) => scene.indoor), hasLength(50));
    expect(expandedScenes.where((scene) => !scene.indoor), hasLength(50));
  });

  test('existing indoor and outdoor places receive useful categories', () {
    expect(sceneCategoryFor('scene_bedroom', 'bedroom', indoor: true), 'home');
    expect(sceneCategoryFor('scene_cafe', 'cafe', indoor: true), 'commerce');
    expect(sceneCategoryFor('scene_library', 'library', indoor: true), 'work');
    expect(sceneCategoryFor('scene_forest', 'forest clearing', indoor: false),
        'wilds');
    expect(sceneCategoryFor('scene_beach', 'beach', indoor: false), 'water');
    expect(sceneCategoryFor('scene_unknown', 'outdoors', indoor: false),
        'outdoor_other');
  });
}
