import 'package:betterwaifu_prompt_builder/outfit_reference_catalog.dart';
import 'package:betterwaifu_prompt_builder/unified_color_palette.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('palette has unique stable identifiers and names', () {
    expect(unifiedPromptColors.length, greaterThanOrEqualTo(552));
    expect(unifiedPromptColors.map((color) => color.id).toSet(),
        hasLength(unifiedPromptColors.length));
    expect(unifiedPromptColors.map((color) => color.en).toSet(),
        hasLength(unifiedPromptColors.length));
    expect(unifiedPromptColors.every((color) => color.zh.isNotEmpty), isTrue);
  });

  test('all families and individual shades are reachable in both languages',
      () {
    expect(paletteByFamily.keys, containsAll(PaletteFamily.values));
    for (final entry in paletteByFamily.entries) {
      expect(searchPalette('', family: entry.key), entry.value);
      for (final color in entry.value) {
        expect(searchPalette(color.zh), contains(color), reason: color.id);
        expect(searchPalette(color.en), contains(color), reason: color.id);
        expect(color.argb >> 24, 255);
        expect(promptColorWords('${color.en} top'), [color.en]);
      }
    }
    expect(searchPalette('ICE', family: PaletteFamily.red), isEmpty);
    expect(
        searchPalette('霓虹', family: PaletteFamily.cyan).single.en, 'neon cyan');
    expect(searchPalette('aSh_BLoNdE').first.en, 'ash blonde');
    expect(searchPalette('COOL GREY').single.en, 'cool gray');
    expect(searchPalette('焦橙色').single.en, 'burnt orange');
  });

  test('RGB lookup ranks real named swatches and excludes mixed colours', () {
    expect(paletteSearchRgb(' #AbC '), 0xaabbcc);
    expect(paletteSearchRgb('bad'), isNull);
    expect(paletteSearchRgb('#12345g'), isNull);
    expect(searchPalette('#00ffff').first.en, 'cyan');
    expect(searchPalette('#FF10F0').first.en, 'neon pink');
    expect(searchPalette('000000').first.en, 'pure black');
    expect(searchPalette('#fff').first.en, 'pure white');
    expect(searchPalette('#FFF').first.hex, '#FFFFFF');
    expect(searchPalette('#fff', available: {'cyan'}).single.en, 'cyan');
    expect(searchPalette('#9CA3AF').map((c) => c.en),
        isNot(contains('multicolored')));
    expect(searchPalette('#ffee00', family: PaletteFamily.green),
        everyElement(isIn(paletteByFamily[PaletteFamily.green]!)));
  });

  test('long shade names stay intact in gradients and outfit replacements', () {
    expect(promptColorWords('rose gold blonde and dark ash blonde hair'),
        ['rose gold blonde', 'dark ash blonde']);
    expect(promptColorWords('light yellow green and silver white cat ears'),
        ['light yellow-green', 'silver-white']);
    expect(
        recolorOutfitPhrase('red top, white skirt, red trim',
            {'red': 'metallic blue', 'white': 'pastel mint green'}),
        'metallic blue top, pastel mint green skirt, metallic blue trim');
    expect(
        outfitOriginalColors(
            ['pearl white boots, navy blue sash, off-white top']),
        ['pearl white', 'navy', 'ivory']);
  });

  test('swaps original colours once and keeps unrelated words', () {
    const prompt =
        'black dress, red ruffles, black socks, red lace, rose flower, tan skin';
    expect(outfitOriginalColors([prompt]), ['black', 'red']);
    expect(recolorOutfitPhrase(prompt, {'black': 'red', 'red': 'black'}),
        'red dress, black ruffles, red socks, black lace, rose flower, tan skin');
  });

  test('long colour names and repeats map to one numbered colour', () {
    const prompt =
        'deep red sash, dark red skirt, navy blue jacket, white socks';
    expect(outfitOriginalColors([prompt]), ['dark red', 'navy', 'white']);
    expect(
        recolorOutfitPhrase(prompt, {'dark red': 'light blue', 'navy': 'red'}),
        'light blue sash, light blue skirt, red jacket, white socks');
    expect(recolorOutfitPhrase(prompt, {}), prompt);
    expect(
        outfitOriginalColors([
          'black dress, red trim, blue socks, '
              'white shoes, gold ribbon'
        ]),
        ['black', 'red', 'blue', 'white', 'gold']);
    expect(outfitOriginalColors(['black dress, black socks']), ['black']);
    expect(outfitOriginalColors(['silver-white skirt, silver white ribbons']),
        ['silver-white']);
  });

  test('new outfit shades preserve old numbered keys and replace whole names',
      () {
    const source = 'sakura pink ribbon, champagne gold trim, '
        'caramel brown socks, light lavender sleeves, vermilion red bow';
    expect(outfitOriginalColors([source]),
        ['pink', 'gold', 'brown', 'lavender', 'red']);
    expect(
      recolorOutfitPhrase(source, {
        'pink': 'blue',
        'gold': 'silver',
        'brown': 'white',
        'lavender': 'green',
        'red': 'black',
      }),
      'blue ribbon, silver trim, white socks, green sleeves, black bow',
    );
    expect(
        unifiedPromptColors.map((color) => color.en),
        containsAll([
          'sakura pink',
          'champagne gold',
          'caramel brown',
          'vermilion red',
          'light lavender',
          'violet',
          'dark violet',
        ]));
  });

  test('all supplied outfit data can be scanned without modifying the source',
      () {
    expect(outfitReferencePresets, isNotEmpty);
    for (final preset in outfitReferencePresets) {
      if (preset.unifiedPhraseEn != null) {
        final source = preset.unifiedPhraseEn!;
        final colors = outfitOriginalColors([source]);
        expect(colors.toSet().length, colors.length, reason: preset.id);
        expect(recolorOutfitPhrase(source, {}), source, reason: preset.id);
        for (final color in colors) {
          expect(unifiedPromptColors.any((item) => item.en == color), isTrue,
              reason: '${preset.id}: $color');
        }
      }
    }
  });
}
