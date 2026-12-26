import 'package:betterwaifu_prompt_builder/catalog_data.dart';
import 'package:betterwaifu_prompt_builder/featured_tag_data.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final entries = [
    ...cuteTags,
    ...appearanceTags,
    ...dailyTags,
    ...interactionTags,
    ...lightingTags,
    ...environmentTags,
    ...backgroundTags,
  ];

  test('featured tags have unique bilingual labels and stable saved IDs', () {
    expect(entries.length, greaterThanOrEqualTo(114));
    expect(entries.map((tag) => tag.id).toSet(), hasLength(entries.length));
    expect(entries.map((tag) => tag.en.trim().toLowerCase()).toSet(),
        hasLength(entries.length));
    for (final tag in entries) {
      expect(tag.zh, matches(RegExp(r'[\u4e00-\u9fff]')), reason: tag.id);
      expect(tag.en, matches(RegExp(r"^[a-z][a-z '-]*[a-z]$")), reason: tag.id);
      expect(tag.support, 'official', reason: tag.id);
      expect(tag.adult, isFalse, reason: tag.id);
      expect(CatalogTagData.fromJson(tag.toJson()).toJson(), tag.toJson());
    }
    expect(
        entries.map((tag) => tag.id),
        containsAll([
          'featured_single_paw_pose',
          'featured_window_shadow',
          'featured_strawberry_background',
          'featured_hand_on_another_s_shoulder',
        ]));
  });

  test('individual actions stay separate from interactions and shared scenes',
      () {
    final byName = {for (final tag in entries) tag.en: tag.group};
    expect(byName['hair flaps'], '髮型');
    expect(byName['short eyebrows'], '臉部特徵');
    expect(byName['hair tubes'], '配件・髮飾');
    expect(byName['diamond-shaped pupils'], '眼睛');
    expect(byName['ear blush'], '表情');
    expect(byName['double finger heart'], '手部姿勢');
    expect(byName['mirror selfie'], '動作');
    expect(byName['heart hands trio'], '多人互動');
    expect(byName['star trail'], '畫面氛圍');
    expect(byName['light trail'], '光影效果');
    expect(dailyTags.map((tag) => tag.group), everyElement('動作'));
    expect(interactionTags.map((tag) => tag.group), everyElement('多人互動'));
    expect(environmentTags.map((tag) => tag.group), everyElement('畫面氛圍'));
    expect(lightingTags.map((tag) => tag.group), everyElement('光影效果'));
    expect(backgroundTags.map((tag) => tag.group),
        everyElement(patternedBackgroundGroup));
  });
}
