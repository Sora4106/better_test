/// The shared palette used by clothing, hair, eyes, objects and outfit recolouring.
/// Stable IDs keep previously saved colour selections compatible.
class PromptColor {
  const PromptColor(this.id, this.zh, this.en, this.argb,
      {this.basic = false, this.recognizeInOutfits = true});
  final String id;
  final String zh;
  final String en;
  final int argb;
  final bool basic;
  // New shades can be selected everywhere without silently changing the
  // original colour keys of outfits saved before the shade was introduced.
  final bool recognizeInOutfits;
}

const unifiedPromptColors = <PromptColor>[
  PromptColor('black', '黑色', 'black', 0xff17171c, basic: true),
  PromptColor('gray', '灰色', 'gray', 0xff9ca3af, basic: true),
  PromptColor('silver', '銀色', 'silver', 0xffcbd5e1, basic: true),
  PromptColor('white', '白色', 'white', 0xfff5f5f5, basic: true),
  PromptColor('red', '紅色', 'red', 0xffe5484d, basic: true),
  PromptColor('pink', '粉紅色', 'pink', 0xffec4899, basic: true),
  PromptColor('orange', '橙色', 'orange', 0xfff97316, basic: true),
  PromptColor('brown', '棕色', 'brown', 0xff925f38, basic: true),
  PromptColor('yellow', '黃色', 'yellow', 0xfffacc15, basic: true),
  PromptColor('gold', '金色', 'gold', 0xffd4a72c, basic: true),
  PromptColor('green', '綠色', 'green', 0xff22c55e, basic: true),
  PromptColor('blue', '藍色', 'blue', 0xff3b82f6, basic: true),
  PromptColor('purple', '紫色', 'purple', 0xff8b5cf6, basic: true),
  PromptColor('multicolored', '多彩', 'multicolored', 0xff9ca3af, basic: true),
  PromptColor('aqua', '水藍色', 'aqua', 0xff22d3ee),
  PromptColor('light_blue', '淺藍色', 'light blue', 0xff7dd3fc),
  PromptColor('dark_blue', '深藍色', 'dark blue', 0xff1d4ed8),
  PromptColor('navy', '海軍藍', 'navy', 0xff1e3a8a),
  PromptColor('navy_blue_black', '深藍黑色', 'navy blue-black', 0xff19213d),
  PromptColor('sky_blue', '天藍色', 'sky blue', 0xff38bdf8),
  PromptColor('pastel_blue', '粉彩藍', 'pastel blue', 0xff93c5fd),
  PromptColor('royal_blue', '寶藍色', 'royal blue', 0xff4169e1),
  PromptColor('azure', '蔚藍色', 'azure', 0xff007fff),
  PromptColor('cobalt_blue', '鉤藍色', 'cobalt blue', 0xff0047ab),
  PromptColor('sapphire_blue', '寶石藍', 'sapphire blue', 0xff0f52ba),
  PromptColor('steel_blue', '鋼藍色', 'steel blue', 0xff4682b4),
  PromptColor('midnight_blue', '午夜藍', 'midnight blue', 0xff191970),
  PromptColor('powder_blue', '粉藍', 'powder blue', 0xffb0e0e6),
  PromptColor('turquoise', '綠松石色', 'turquoise', 0xff14b8a6),
  PromptColor('teal', '藍綠色', 'teal', 0xff0f766e),
  PromptColor('light_red', '淺紅色', 'light red', 0xfff87171),
  PromptColor('dark_red', '深紅色', 'dark red', 0xffb91c1c),
  PromptColor('crimson', '深紅色', 'crimson', 0xffdc143c),
  PromptColor('scarlet', '猶紅色', 'scarlet', 0xffff2400),
  PromptColor('maroon', '栗色', 'maroon', 0xff800000),
  PromptColor('burgundy', '酒紅色', 'burgundy', 0xff800020),
  PromptColor('coral', '珊瑚色', 'coral', 0xffff7f50),
  PromptColor('light_green', '淺綠色', 'light green', 0xff86efac),
  PromptColor('dark_green', '深綠色', 'dark green', 0xff166534),
  PromptColor('lime', '萊姆綠', 'lime', 0xff84cc16),
  PromptColor('mint_green', '薄荷綠', 'mint green', 0xff6ee7b7),
  PromptColor('emerald_green', '翠綠色', 'emerald green', 0xff10b981),
  PromptColor('jade_green', '玉綠色', 'jade green', 0xff00a86b),
  PromptColor('forest_green', '森林綠', 'forest green', 0xff228b22),
  PromptColor('olive', '橄欖綠', 'olive', 0xff808000),
  PromptColor('sage_green', '鼠尾草綠', 'sage green', 0xff9caf88),
  PromptColor('yellow_green', '黃綠色（蕾娜髮色）', 'yellow-green', 0xffb8d66a),
  PromptColor('light_yellow', '淺黃色', 'light yellow', 0xfffef08a),
  PromptColor('dark_yellow', '深黃色', 'dark yellow', 0xffca8a04),
  PromptColor('lemon_yellow', '檸檬黃', 'lemon yellow', 0xfffff44f),
  PromptColor('mustard_yellow', '芥末黃', 'mustard yellow', 0xffffdb58),
  PromptColor('golden', '金黃色', 'golden', 0xffffd700),
  PromptColor('amber', '琥珀色', 'amber', 0xffffbf00),
  PromptColor('peach', '蜜桃色', 'peach', 0xffffcba4),
  PromptColor('salmon', '鯛魚粉', 'salmon', 0xfffa8072),
  PromptColor('lavender', '薰衣草紫', 'lavender', 0xffc4b5fd),
  PromptColor('lilac', '淡紫色', 'lilac', 0xffc8a2c8),
  PromptColor('magenta', '洋紅色', 'magenta', 0xffff00ff),
  PromptColor('hot_pink', '桃紅色', 'hot pink', 0xffff69b4),
  PromptColor('light_pink', '淺粉紅色', 'light pink', 0xfff9a8d4),
  PromptColor('dark_pink', '深粉紅色', 'dark pink', 0xffbe185d),
  PromptColor('rose', '玫瑰色', 'rose', 0xffff007f),
  PromptColor('light_gray', '淺灰色', 'light gray', 0xffd1d5db),
  PromptColor('dark_gray', '深灰色', 'dark gray', 0xff4b5563),
  PromptColor('slate_gray', '石板灰', 'slate gray', 0xff708090),
  PromptColor('pewter', '錫灰色', 'pewter', 0xff899499),
  PromptColor('charcoal', '炭灰色', 'charcoal', 0xff36454f),
  PromptColor('jet_black', '烏黑色', 'jet black', 0xff0a0a0a),
  PromptColor('ebony', '烏木黑', 'ebony', 0xff282c35),
  PromptColor('off_black', '近黑色', 'off-black', 0xff202124),
  PromptColor('ivory', '象牙白', 'ivory', 0xfffffff0),
  PromptColor('cream', '奶油色', 'cream', 0xfffffdd0),
  PromptColor('beige', '米色', 'beige', 0xfff5f5dc),
  PromptColor('light_brown', '淺褐色', 'light brown', 0xffb5651d),
  PromptColor('dark_brown', '深褐色', 'dark brown', 0xff5c4033),
  PromptColor('coffee', '咖啡色', 'coffee', 0xff6f4e37),
  PromptColor('tan', '褐色', 'tan', 0xffd2b48c),
  PromptColor('camel', '駝色', 'camel', 0xffc19a6b),
  PromptColor('chocolate', '巧克力色', 'chocolate', 0xff7b3f00),
  PromptColor('chestnut', '栗棕色', 'chestnut', 0xff954535),
  PromptColor('khaki', '卡其色', 'khaki', 0xffc3b091),
  PromptColor('taupe', '灰褐色', 'taupe', 0xff483c32),
  PromptColor('copper', '銅色', 'copper', 0xffb87333),
  PromptColor('rose_gold', '玫瑰金', 'rose gold', 0xffb76e79),
  PromptColor('blonde', '金色', 'blonde', 0xffffd166),
  PromptColor('dark_purple', '深紫色', 'dark purple', 0xff552380),
  PromptColor('light_purple', '淺紫色', 'light purple', 0xffc4a1e8),
  PromptColor('pale_pink', '淡粉色', 'pale pink', 0xffffd9e6),
  PromptColor('soft_pink', '柔粉色', 'soft pink', 0xfff4bdcd),
  PromptColor('blush_pink', '腮紅粉', 'blush pink', 0xffeeb7c2),
  PromptColor('pastel_pink', '粉彩粉色', 'pastel pink', 0xffffc8dd),
  PromptColor('rose_pink', '玫瑰粉', 'rose pink', 0xffe68fac),
  PromptColor('bright_pink', '鮮粉色', 'bright pink', 0xffff4f9a),
  PromptColor('pale_blue', '淡藍色', 'pale blue', 0xffc6e8f5),
  PromptColor('pale_green', '淡綠色', 'pale green', 0xffc9e9c3),
  PromptColor('pearl_white', '珍珠白', 'pearl white', 0xfff5f3ea),
  PromptColor('antique_gold', '古董金', 'antique gold', 0xffb69b54),
  PromptColor('dusty_rose', '灰玫瑰色', 'dusty rose', 0xffba8b96),
  PromptColor('grayish_green', '灰綠色', 'grayish-green', 0xff849b83),
  PromptColor('silver_blue', '銀藍色', 'silver-blue', 0xffa7c4d9),
  PromptColor('silver_gray', '銀灰色', 'silver-gray', 0xffaeb7c0),
  PromptColor('silver_white', '銀白色', 'silver-white', 0xffe8edf3),
  PromptColor('two_tone_blue', '雙色藍', 'two-tone blue', 0xff5a91cc),
  PromptColor('blue_gray', '藍灰色', 'blue-gray', 0xff7692a2),
  PromptColor('gray_blue', '灰藍色', 'gray-blue', 0xff879cae),
  PromptColor('pink_purple', '粉紫色', 'pink-purple', 0xffd095d9),
  PromptColor('blood_red', '血紅色', 'blood-red', 0xff8a0303),
  // Shades found in the supplied outfit descriptions. They remain selectable
  // as replacement colours without changing existing numbered outfit slots.
  PromptColor('vermilion_red', '朱紅色', 'vermilion red', 0xffe34234,
      recognizeInOutfits: false),
  PromptColor('sakura_pink', '櫻花粉', 'sakura pink', 0xffffb7c5,
      recognizeInOutfits: false),
  PromptColor('champagne_gold', '香檳金', 'champagne gold', 0xffd9c08c,
      recognizeInOutfits: false),
  PromptColor('caramel_brown', '焦糖棕', 'caramel brown', 0xffaf6f38,
      recognizeInOutfits: false),
  PromptColor('light_lavender', '淺薰衣草紫', 'light lavender', 0xffded0f3,
      recognizeInOutfits: false),
  PromptColor('violet', '紫羅蘭色', 'violet', 0xff8f4cc9,
      recognizeInOutfits: false),
  PromptColor('dark_violet', '深紫羅蘭色', 'dark violet', 0xff52316e,
      recognizeInOutfits: false),
];

/// A match refers to the original source, so swapping two colours never
/// replaces a colour that was just written by the same operation.
class OutfitColorMatch {
  const OutfitColorMatch(this.start, this.end, this.color);
  final int start;
  final int end;
  final String color;
}

const _outfitColorAliases = <String, String>{
  'deep red': 'dark red',
  'deep blue': 'dark blue',
  'deep green': 'dark green',
  'navy blue': 'navy',
  'off white': 'ivory',
  'off-white': 'ivory',
  'silver white': 'silver-white',
  'cream white': 'cream',
  'ivory white': 'ivory',
  'chocolate brown': 'chocolate',
  'coffee brown': 'coffee',
  'pure white': 'white',
  'snow white': 'white',
  'sage-green': 'sage green',
  // Match whole new shade names, but retain the pre-existing numbered key so
  // previously saved replacements continue to apply to the same garment.
  'vermilion red': 'red',
  'sakura pink': 'pink',
  'champagne gold': 'gold',
  'caramel brown': 'brown',
  'light lavender': 'lavender',
};

final _outfitColorPattern = () {
  final words = <String>{
    ...unifiedPromptColors
        .where((color) => color.recognizeInOutfits)
        .map((color) => color.en),
    ..._outfitColorAliases.keys,
  }.toList()
    ..sort((a, b) => b.length.compareTo(a.length));
  return RegExp('\\b(?:${words.map(RegExp.escape).join('|')})\\b',
      caseSensitive: false);
}();

List<OutfitColorMatch> findOutfitColors(String text) {
  final matches = <OutfitColorMatch>[];
  for (final match in _outfitColorPattern.allMatches(text)) {
    final word = match.group(0)!.toLowerCase();
    // "rose" often names a flower or pattern rather than a colour.
    if (word == 'rose') {
      final after = text.substring(match.end).toLowerCase();
      if (!RegExp(
              r'^\s+(?:colored|coloured|color|colour|dress|gown|skirt|shirt|blouse|top|jacket|coat|cape|socks|stockings|shoes|boots|trim|lining|fabric)\b')
          .hasMatch(after)) {
        continue;
      }
    }
    if (word == 'tan' &&
        RegExp(r'^\s+(?:skin|lines)\b', caseSensitive: false)
            .hasMatch(text.substring(match.end))) continue;
    matches.add(OutfitColorMatch(
        match.start, match.end, _outfitColorAliases[word] ?? word));
  }
  return matches;
}

List<String> outfitOriginalColors(Iterable<String> phrases) {
  final result = <String>[];
  final seen = <String>{};
  for (final phrase in phrases) {
    for (final match in findOutfitColors(phrase)) {
      if (seen.add(match.color)) result.add(match.color);
    }
  }
  return result;
}

String recolorOutfitPhrase(String phrase, Map<String, String> replacements) {
  if (replacements.isEmpty) return phrase;
  final out = StringBuffer();
  var cursor = 0;
  for (final match in findOutfitColors(phrase)) {
    out.write(phrase.substring(cursor, match.start));
    out.write(
        replacements[match.color] ?? phrase.substring(match.start, match.end));
    cursor = match.end;
  }
  out.write(phrase.substring(cursor));
  return out.toString();
}
