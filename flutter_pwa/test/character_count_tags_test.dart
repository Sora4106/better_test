import 'package:betterwaifu_prompt_builder/character_count_tags.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('official count labels cover each category from one through ten', () {
    for (final type in [
      ('girl', 'girls'),
      ('boy', 'boys'),
      ('other', 'others'),
    ]) {
      expect(characterCountTag(0, type.$1, type.$2), '');
      expect(characterCountTag(1, type.$1, type.$2), '1${type.$1}');
      for (var count = 2; count <= 5; count++) {
        expect(characterCountTag(count, type.$1, type.$2), '$count${type.$2}');
      }
      for (var count = 6; count <= 10; count++) {
        expect(characterCountTag(count, type.$1, type.$2), '6+${type.$2}');
      }
    }
  });

  test('composition tags reflect total and independent category counts', () {
    expect(characterCompositionTags(girls: 1, boys: 0, others: 0), ['solo']);
    expect(characterCompositionTags(girls: 1, boys: 1, others: 0), ['duo']);
    expect(characterCompositionTags(girls: 2, boys: 0, others: 0),
        ['duo', 'multiple girls']);
    expect(characterCompositionTags(girls: 2, boys: 3, others: 2),
        ['multiple girls', 'multiple boys', 'multiple others']);
    expect(characterCompositionTags(girls: 0, boys: 0, others: 0), isEmpty);
  });

  test('open-ended labels stay distinct from exact counts during reverse', () {
    for (final tag in [
      '6+girls',
      '6+boys',
      '6+others',
      '6+_girls',
      '7+girls'
    ]) {
      expect(isOpenEndedCharacterCountTag(tag), isTrue, reason: tag);
    }
    for (final tag in ['6girls', '2boys', '1other', 'multiple girls']) {
      expect(isOpenEndedCharacterCountTag(tag), isFalse, reason: tag);
    }
    expect(isExactCharacterCountTag('6+girls'), isFalse);
    expect(isExactCharacterCountTag('1boy'), isTrue);
    expect(isExactCharacterCountTag('2_others'), isTrue);
  });
}
