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

  test('Kotori features and outfit sections preserve the requested details',
      () {
    final kotori = catalogCharacters
        .singleWhere((character) => character.id == 'date_a_live_kotori');
    expect(kotori.characterTag, 'itsuka kotori');
    expect(kotori.animeTag, 'date_a_live');
    expect(kotori.traits.map((trait) => trait.en).toSet(), {
      'red hair',
      'red eyes',
      'twintails',
      'ahoge',
      'hair ribbon',
      'very long hair',
    });

    final outfit = outfitReferencePresets.singleWhere(
        (preset) => preset.id == 'date_a_live_kotori_elohim_gibor');
    expect(outfit.ownerCharacterTags, contains('itsuka kotori'));
    expect(outfit.unifiedPhraseSections.map((section) => section.en).join(', '),
        outfit.unifiedPhraseEn);
    final examples = {
      'upper': 'white off-shoulder upper garment',
      'sleeves': 'extremely wide white furisode sleeves',
      'waist': 'wide black obi-style waist sash',
      'lower': 'open-front white kimono skirt',
      'headwear': 'two smooth curved white horn-shaped hair ornaments',
      'legwear': 'white decorative ankle wraps',
      'footwear': 'red sandal straps',
    };
    for (final entry in examples.entries) {
      final withoutPart = outfit.unifiedPhraseSections
          .where((section) => section.id != entry.key)
          .map((section) => section.en)
          .join(', ');
      expect(outfit.unifiedPhraseEn, contains(entry.value));
      expect(withoutPart, isNot(contains(entry.value)), reason: entry.key);
      expect(withoutPart, contains('elohim gibor'));
    }
  });
}
