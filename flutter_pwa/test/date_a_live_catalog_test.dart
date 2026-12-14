import 'package:flutter_test/flutter_test.dart';
import 'package:betterwaifu_prompt_builder/catalog_data.dart';
import 'package:betterwaifu_prompt_builder/object_catalog_data.dart';
import 'package:betterwaifu_prompt_builder/outfit_reference_catalog.dart';

void main() {
  test('official fifth season cast has separate bilingual appearance traits',
      () {
    final cast = catalogCharacters.where((c) => c.animeTag == 'date_a_live');
    const mainCast = {
      'shido',
      'tohka',
      'origami',
      'kotori',
      'yoshino',
      'kurumi',
      'kaguya',
      'yuzuru',
      'miku',
      'natsumi',
      'nia',
      'mukuro',
      'mio',
    };
    expect(cast.map((c) => c.id).toSet(),
        containsAll(mainCast.map((id) => 'date_a_live_$id')));
    for (final c in cast) {
      expect(c.characterZh, isNotEmpty);
      expect(c.characterEn, isNotEmpty);
      expect(c.traits, isNotEmpty);
      expect(c.traits.every((t) => t.zh.isNotEmpty && t.en.isNotEmpty), isTrue);
    }
    final yoshino = cast.singleWhere((c) => c.id == 'date_a_live_yoshino');
    expect(
        yoshino.traits.map((t) => t.en),
        containsAll([
          'himekawa yoshino',
          'long blue hair',
          'large blue eyes',
          'delicate facial features',
        ]));
  });

  test('Yoshino outfit fragments preserve the supplied phrase and equipment',
      () {
    final outfit = outfitReferencePresets
        .singleWhere((p) => p.id == 'date_a_live_yoshino_hermit');
    expect(outfit.unifiedPhraseSections.map((s) => s.en).join(', '),
        outfit.unifiedPhraseEn);
    expect(
        outfit.unifiedPhraseSections.map((s) => s.id).toSet(),
        containsAll([
          'headwear',
          'outerwear',
          'sleeves',
          'lower',
          'accessory',
          'footwear'
        ]));
    final withoutHood = outfit.unifiedPhraseSections
        .where((s) => s.id != 'headwear')
        .map((s) => s.en)
        .join(', ');
    expect(withoutHood, isNot(contains('two long floppy rabbit ears')));
    expect(withoutHood, contains('green knee-high boots'));
    expect(outfit.equipmentTagIds, ['object_yoshinon_puppet']);
    final puppet = objectCatalogTags
        .singleWhere((t) => t.id == outfit.equipmentTagIds.single);
    expect(
        puppet.en, contains('black eyepatch covering one eye of the puppet'));
    expect(outfit.unifiedPhraseEn, isNot(contains('yoshinon')));
  });
}
