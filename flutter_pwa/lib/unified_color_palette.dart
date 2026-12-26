/// The shared palette used by clothing, hair, eyes, objects and outfit recolouring.
/// Stable IDs keep previously saved colour selections compatible.
class PromptColor {
  const PromptColor(this.id, this.zh, this.en, this.argb,
      {this.basic = false, this.recognizeInOutfits = true});

  const PromptColor.shade(this.id, this.zh, this.en, this.argb)
      : basic = false,
        recognizeInOutfits = false;

  final String id;
  final String zh;
  final String en;
  final int argb;
  final bool basic;
  bool get isMixed =>
      id == 'multicolored' || id == 'purple_green' || id == 'two_tone_blue';

  String get hex =>
      '#${(argb & 0xffffff).toRadixString(16).padLeft(6, '0').toUpperCase()}';
  // New shades can be selected everywhere without silently changing the
  // original colour keys of outfits saved before the shade was introduced.
  final bool recognizeInOutfits;
}

enum PaletteFamily {
  neutral('黑白灰米', 'Neutrals'),
  red('紅', 'Red'),
  pink('粉紅', 'Pink'),
  orange('橘', 'Orange'),
  yellow('黃', 'Yellow'),
  brown('棕', 'Brown'),
  green('綠', 'Green'),
  cyan('青綠', 'Cyan'),
  blue('藍', 'Blue'),
  purple('紫', 'Purple'),
  blonde('金髮', 'Blonde'),
  metal('金屬', 'Metallic'),
  mixed('多彩', 'Mixed');

  const PaletteFamily(this.zh, this.en);
  final String zh;
  final String en;
}

const paletteByFamily = <PaletteFamily, List<PromptColor>>{
  PaletteFamily.neutral: [
    PromptColor('black', '黑色', 'black', 0xff17171c, basic: true),
    PromptColor('gray', '灰色', 'gray', 0xff9ca3af, basic: true),
    PromptColor('white', '白色', 'white', 0xfff5f5f5, basic: true),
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
    PromptColor('pearl_white', '珍珠白', 'pearl white', 0xfff5f3ea),
    PromptColor('silver_white', '銀白色', 'silver-white', 0xffe8edf3),
    PromptColor('silver_gray', '銀灰色', 'silver-gray', 0xffaeb7c0),
    PromptColor.shade('pure_black', '純黑色', 'pure black', 0xff000000),
    PromptColor.shade('ink_black', '墨黑色', 'ink black', 0xff14171f),
    PromptColor.shade('obsidian_black', '曜石黑', 'obsidian black', 0xff191a20),
    PromptColor.shade('coal_black', '煤黑色', 'coal black', 0xff222220),
    PromptColor.shade('brownish_black', '棕黑色', 'brownish black', 0xff241c19),
    PromptColor.shade('soft_black', '柔黑色', 'soft black', 0xff302f33),
    PromptColor.shade('blue_black', '藍黑色', 'blue-black', 0xff131c2c),
    PromptColor.shade('purple_black', '紫黑色', 'purple-black', 0xff24192e),
    PromptColor.shade('reddish_black', '紅黑色', 'reddish black', 0xff29141a),
    PromptColor.shade('greenish_black', '綠黑色', 'greenish black', 0xff112a22),
    PromptColor.shade('graphite_gray', '石墨灰', 'graphite gray', 0xff41424c),
    PromptColor.shade('iron_gray', '鐵灰色', 'iron gray', 0xff51565b),
    PromptColor.shade('smoke_gray', '煙灰色', 'smoke gray', 0xff777b80),
    PromptColor.shade('basalt_gray', '玄武岩灰', 'basalt gray', 0xff575d5e),
    PromptColor.shade('stone_gray', '岩石灰', 'stone gray', 0xff928e85),
    PromptColor.shade('warm_gray', '暖灰色', 'warm gray', 0xffa49b93),
    PromptColor.shade('cool_gray', '冷灰色', 'cool gray', 0xff939ba8),
    PromptColor.shade('medium_gray', '中灰色', 'medium gray', 0xff808080),
    PromptColor.shade('dove_gray', '鴿灰色', 'dove gray', 0xffb6b3ae),
    PromptColor.shade('pearl_gray', '珍珠灰', 'pearl gray', 0xffc8c9c7),
    PromptColor.shade('mist_gray', '霧灰色', 'mist gray', 0xffd6dbdc),
    PromptColor.shade('cloud_gray', '雲灰色', 'cloud gray', 0xffe2e5e7),
    PromptColor.shade('pencil_gray', '鉛筆灰', 'pencil gray', 0xff626365),
    PromptColor.shade('grayish_purple', '灰紫色', 'grayish purple', 0xff908597),
    PromptColor.shade('frost_white', '霜白色', 'frost white', 0xfff0f5f7),
    PromptColor.shade('soft_white', '柔白色', 'soft white', 0xfffaf9f6),
    PromptColor.shade('porcelain_white', '瓷白色', 'porcelain white', 0xfff7f8f6),
    PromptColor.shade('milk_white', '牛奶白', 'milk white', 0xfffdfbf0),
    PromptColor.shade('seashell_white', '貝殼白', 'seashell white', 0xfffff5ee),
    PromptColor.shade('antique_white', '古董白', 'antique white', 0xfffaebd7),
    PromptColor.shade('linen_white', '亞麻白', 'linen white', 0xfffaf0e6),
    PromptColor.shade('floral_white', '花卉白', 'floral white', 0xfffffaf0),
    PromptColor.shade('vanilla_white', '香草白', 'vanilla white', 0xfffff4d6),
    PromptColor.shade('pure_white', '純白色', 'pure white', 0xffffffff),
    PromptColor.shade('snow_white', '雪白色', 'snow white', 0xfffffafa),
    PromptColor.shade('warm_white', '暖白色', 'warm white', 0xfffff8e7),
    PromptColor.shade('cool_white', '冷白色', 'cool white', 0xfff4f8ff),
    PromptColor.shade('off_white', '米白色', 'off-white', 0xfffaf9f2),
    PromptColor.shade('pinkish_white', '淡粉白', 'pinkish white', 0xfffff2f5),
    PromptColor.shade('light_beige', '淺米色', 'light beige', 0xfff3e8d1),
    PromptColor.shade('dark_beige', '深米色', 'dark beige', 0xffb9a584),
    PromptColor.shade('warm_beige', '暖米色', 'warm beige', 0xffe5c8a9),
    PromptColor.shade('cool_beige', '冷米色', 'cool beige', 0xffd3c9bb),
    PromptColor.shade('sand_beige', '沙米色', 'sand beige', 0xffd8c3a5),
    PromptColor.shade('oatmeal_beige', '燕麥米', 'oatmeal beige', 0xffe4d5bd),
    PromptColor.shade('milk_tea_beige', '奶茶米', 'milk tea beige', 0xffd6b698),
    PromptColor.shade('rose_beige', '玫瑰米', 'rose beige', 0xffd8b6ad),
    PromptColor.shade('gray_beige', '灰米色', 'gray beige', 0xffb7aea1),
  ],
  PaletteFamily.red: [
    PromptColor('red', '紅色', 'red', 0xffe5484d, basic: true),
    PromptColor.shade('amber_red', '琥珀紅', 'amber-red', 0xffc94b20),
    PromptColor.shade('pinkish_red', '粉調紅', 'pinkish red', 0xfff02e58),
    PromptColor.shade('fiery_red', '火焰紅', 'fiery red', 0xffff3214),
    PromptColor('light_red', '淺紅色', 'light red', 0xfff87171),
    PromptColor('dark_red', '深紅色', 'dark red', 0xffb91c1c),
    PromptColor('crimson', '深緋色', 'crimson', 0xffdc143c),
    PromptColor('scarlet', '猩紅色', 'scarlet', 0xffff2400),
    PromptColor('maroon', '栗色', 'maroon', 0xff800000),
    PromptColor('burgundy', '酒紅色', 'burgundy', 0xff800020),
    PromptColor('blood_red', '血紅色', 'blood-red', 0xff8a0303),
    PromptColor('vermilion_red', '朱紅色', 'vermilion red', 0xffe34234,
        recognizeInOutfits: false),
    PromptColor.shade('pure_red', '純紅色', 'pure red', 0xffff0000),
    PromptColor.shade('bright_red', '鮮紅色', 'bright red', 0xffff3038),
    PromptColor.shade('neon_red', '霓虹紅', 'neon red', 0xffff073a),
    PromptColor.shade('pastel_red', '粉彩紅', 'pastel red', 0xffff6961),
    PromptColor.shade('pale_red', '淡紅色', 'pale red', 0xffffaaa5),
    PromptColor.shade('soft_red', '柔紅色', 'soft red', 0xffeb7878),
    PromptColor.shade('muted_red', '霧紅色', 'muted red', 0xffba6262),
    PromptColor.shade('brick_red', '磚紅色', 'brick red', 0xffb3423b),
    PromptColor.shade('rust_red', '鐵鏽紅', 'rust red', 0xffa33119),
    PromptColor.shade('indian_red', '印度紅', 'indian red', 0xffcd5c5c),
    PromptColor.shade('tomato_red', '番茄紅', 'tomato red', 0xffff6347),
    PromptColor.shade('chili_red', '辣椒紅', 'chili red', 0xffe23d28),
    PromptColor.shade('maple_red', '楓葉紅', 'maple red', 0xffc0362c),
    PromptColor.shade('coral_red', '珊瑚紅', 'coral red', 0xffff4040),
    PromptColor.shade('orange_red', '橘紅色', 'orange-red', 0xffff4500),
    PromptColor.shade('carmine_red', '胭脂紅', 'carmine red', 0xff960018),
    PromptColor.shade('ruby_red', '紅寶石色', 'ruby red', 0xffe0115f),
    PromptColor.shade('cherry_red', '櫻桃紅', 'cherry red', 0xffd2042d),
    PromptColor.shade('strawberry_red', '草莓紅', 'strawberry red', 0xfffc5a50),
    PromptColor.shade('cranberry_red', '蔓越莓紅', 'cranberry red', 0xff9f193c),
    PromptColor.shade('raspberry_red', '覆盆莓紅', 'raspberry red', 0xffe30b5c),
    PromptColor.shade('candy_apple_red', '蘋果紅', 'candy apple red', 0xffff0800),
    PromptColor.shade('crimson_red', '緋紅色', 'crimson red', 0xff990f26),
    PromptColor.shade('pomegranate_red', '石榴紅', 'pomegranate red', 0xffb3202e),
    PromptColor.shade('rose_red', '玫瑰紅', 'rose red', 0xffc21e56),
    PromptColor.shade('cardinal_red', '緋薔薇紅', 'cardinal red', 0xffc41e3a),
    PromptColor.shade('garnet_red', '石榴石紅', 'garnet red', 0xff733635),
    PromptColor.shade('oxblood_red', '牛血紅', 'oxblood red', 0xff4a0404),
    PromptColor.shade('dusky_red', '暗紅色', 'dusky red', 0xff823535),
    PromptColor.shade(
        'black_cherry_red', '黑櫻桃紅', 'black cherry red', 0xff490827),
    PromptColor.shade('deep_burgundy', '勃根地深紅', 'deep burgundy', 0xff4b0015),
    PromptColor.shade('purplish_red', '紫紅色', 'purplish red', 0xffa31c55),
    PromptColor.shade('deep_crimson', '絳紅色', 'deep crimson', 0xff86123b),
  ],
  PaletteFamily.pink: [
    PromptColor('pink', '粉紅色', 'pink', 0xffec4899, basic: true),
    PromptColor('light_pink', '淺粉紅色', 'light pink', 0xfff9a8d4),
    PromptColor('dark_pink', '深粉紅色', 'dark pink', 0xffbe185d),
    PromptColor('pale_pink', '淡粉色', 'pale pink', 0xffffd9e6),
    PromptColor('soft_pink', '柔粉色', 'soft pink', 0xfff4bdcd),
    PromptColor('blush_pink', '腮紅粉', 'blush pink', 0xffeeb7c2),
    PromptColor('pastel_pink', '粉彩粉色', 'pastel pink', 0xffffc8dd),
    PromptColor('rose_pink', '玫瑰粉', 'rose pink', 0xffe68fac),
    PromptColor('bright_pink', '鮮粉色', 'bright pink', 0xffff4f9a),
    PromptColor('hot_pink', '桃紅色', 'hot pink', 0xffff69b4),
    PromptColor('rose', '玫瑰色', 'rose', 0xffff007f),
    PromptColor('dusty_rose', '灰玫瑰色', 'dusty rose', 0xffba8b96),
    PromptColor('magenta', '洋紅色', 'magenta', 0xffff00ff),
    PromptColor('sakura_pink', '櫻花粉', 'sakura pink', 0xffffb7c5,
        recognizeInOutfits: false),
    PromptColor('salmon', '鮭魚粉', 'salmon', 0xfffa8072),
    PromptColor.shade('baby_pink', '嬰兒粉', 'baby pink', 0xfff4c2c2),
    PromptColor.shade(
        'cotton_candy_pink', '棉花糖粉', 'cotton candy pink', 0xffffbcd9),
    PromptColor.shade('ballet_pink', '芭蕾粉', 'ballet pink', 0xfff7d2ce),
    PromptColor.shade('pearl_pink', '珍珠粉', 'pearl pink', 0xfff4d8d3),
    PromptColor.shade('shell_pink', '貝殼粉', 'shell pink', 0xfffbd8cc),
    PromptColor.shade(
        'cherry_blossom_pink', '櫻粉色', 'cherry blossom pink', 0xffffbacb),
    PromptColor.shade('milky_pink', '牛奶粉色', 'milky pink', 0xffffe6ed),
    PromptColor.shade('dusty_pink', '霧粉色', 'dusty pink', 0xffd58a94),
    PromptColor.shade(
        'muted_rose_pink', '乾燥玫瑰粉', 'muted rose pink', 0xffc48189),
    PromptColor.shade('salmon_pink', '鮭粉色', 'salmon pink', 0xffff91a4),
    PromptColor.shade('peach_pink', '蜜桃粉', 'peach pink', 0xffffa69e),
    PromptColor.shade('coral_pink', '珊瑚粉', 'coral pink', 0xfff88379),
    PromptColor.shade('strawberry_pink', '草莓粉', 'strawberry pink', 0xffff7f94),
    PromptColor.shade('watermelon_pink', '西瓜粉', 'watermelon pink', 0xfffc6c85),
    PromptColor.shade('flamingo_pink', '火鶴粉', 'flamingo pink', 0xfffc8eac),
    PromptColor.shade('bubblegum_pink', '泡泡糖粉', 'bubblegum pink', 0xffff80bb),
    PromptColor.shade('candy_pink', '糖果粉', 'candy pink', 0xffe4717a),
    PromptColor.shade('warm_pink', '暖粉色', 'warm pink', 0xfffc6c9c),
    PromptColor.shade('cool_pink', '冷粉色', 'cool pink', 0xffe88dc4),
    PromptColor.shade('mauve_pink', '霧紫粉', 'mauve pink', 0xffd184a9),
    PromptColor.shade('lavender_pink', '薰衣草粉', 'lavender pink', 0xfffbaed2),
    PromptColor.shade('cherry_pink', '櫻桃粉', 'cherry pink', 0xffde3163),
    PromptColor.shade('raspberry_pink', '覆盆莓粉', 'raspberry pink', 0xffe25098),
    PromptColor.shade('peony_pink', '牡丹粉', 'peony pink', 0xffed6a91),
    PromptColor.shade('deep_pink', '深桃紅', 'deep pink', 0xffff1493),
    PromptColor.shade('neon_pink', '霓虹粉', 'neon pink', 0xffff10f0),
    PromptColor.shade(
        'fluorescent_pink', '螢光粉', 'fluorescent pink', 0xffff149d),
    PromptColor.shade('electric_pink', '電光粉', 'electric pink', 0xfff62681),
    PromptColor.shade('shocking_pink', '艷桃紅', 'shocking pink', 0xfffc0fc0),
    PromptColor.shade('opera_pink', '歌劇粉', 'opera pink', 0xfff77fbe),
    PromptColor.shade('fuchsia', '桃紫色', 'fuchsia', 0xffd9027d),
    PromptColor.shade('dark_magenta', '深洋紅', 'dark magenta', 0xff8b008b),
    PromptColor.shade('light_magenta', '淡洋紅', 'light magenta', 0xffff80ff),
    PromptColor.shade('neon_magenta', '霓虹洋紅', 'neon magenta', 0xffff00bf),
  ],
  PaletteFamily.orange: [
    PromptColor('orange', '橙色', 'orange', 0xfff97316, basic: true),
    PromptColor('coral', '珊瑚色', 'coral', 0xffff7f50),
    PromptColor('peach', '蜜桃色', 'peach', 0xffffcba4),
    PromptColor.shade('pale_orange', '淡橘色', 'pale orange', 0xffffd9aa),
    PromptColor.shade('light_orange', '淺橘色', 'light orange', 0xffffb85c),
    PromptColor.shade('pastel_orange', '粉彩橘', 'pastel orange', 0xffffb347),
    PromptColor.shade('soft_orange', '柔橘色', 'soft orange', 0xffffa873),
    PromptColor.shade('bright_orange', '亮橘色', 'bright orange', 0xffff8700),
    PromptColor.shade('neon_orange', '霓虹橘', 'neon orange', 0xffff5f1f),
    PromptColor.shade(
        'fluorescent_orange', '螢光橘', 'fluorescent orange', 0xffff8303),
    PromptColor.shade('orange_yellow', '橘黃色', 'orange-yellow', 0xffffae00),
    PromptColor.shade('dark_orange', '深橘色', 'dark orange', 0xffff6800),
    PromptColor.shade('burnt_orange', '焦橘色', 'burnt orange', 0xffcc5500),
    PromptColor.shade('amber_orange', '琥珀橘', 'amber orange', 0xffff9900),
    PromptColor.shade(
        'tangerine_orange', '柑橘色', 'tangerine orange', 0xfff28500),
    PromptColor.shade('mandarin_orange', '蜜柑橘', 'mandarin orange', 0xfff37a48),
    PromptColor.shade('carrot_orange', '胡蘿蔔橘', 'carrot orange', 0xffed9121),
    PromptColor.shade('pumpkin_orange', '南瓜橘', 'pumpkin orange', 0xffff7518),
    PromptColor.shade('sunset_orange', '夕陽橘', 'sunset orange', 0xfffd5e53),
    PromptColor.shade(
        'persimmon_orange', '柿子橘', 'persimmon orange', 0xffec5800),
    PromptColor.shade('coral_orange', '珊瑚橘', 'coral orange', 0xffff7043),
    PromptColor.shade('apricot_orange', '杏橘色', 'apricot orange', 0xfffbceb1),
    PromptColor.shade('salmon_orange', '鮭魚橘', 'salmon orange', 0xfff9966b),
    PromptColor.shade('peach_orange', '蜜桃橘', 'peach orange', 0xffffad85),
    PromptColor.shade('mango_orange', '芒果橘', 'mango orange', 0xffff9f38),
    PromptColor.shade('papaya_orange', '木瓜橘', 'papaya orange', 0xffff9955),
    PromptColor.shade('terracotta', '陶土橘', 'terracotta', 0xffe2725b),
    PromptColor.shade('rust_orange', '鐵鏽橘', 'rust orange', 0xffc45508),
    PromptColor.shade('pale_apricot', '薄杏色', 'pale apricot', 0xffffe2c2),
    PromptColor.shade('light_peach', '淺桃色', 'light peach', 0xffffdfc4),
    PromptColor.shade('pastel_peach', '粉彩蜜桃', 'pastel peach', 0xfff8c8a0),
  ],
  PaletteFamily.yellow: [
    PromptColor('yellow', '黃色', 'yellow', 0xfffacc15, basic: true),
    PromptColor('light_yellow', '淺黃色', 'light yellow', 0xfffef08a),
    PromptColor('dark_yellow', '深黃色', 'dark yellow', 0xffca8a04),
    PromptColor('lemon_yellow', '檸檬黃', 'lemon yellow', 0xfffff44f),
    PromptColor('mustard_yellow', '芥末黃', 'mustard yellow', 0xffffdb58),
    PromptColor('golden', '金黃色', 'golden', 0xffffd700),
    PromptColor('amber', '琥珀色', 'amber', 0xffffbf00),
    PromptColor.shade('pure_yellow', '純黃色', 'pure yellow', 0xffffff00),
    PromptColor.shade('bright_yellow', '亮黃色', 'bright yellow', 0xffffee00),
    PromptColor.shade('pale_yellow', '淡黃色', 'pale yellow', 0xffffffaf),
    PromptColor.shade('pastel_yellow', '粉彩黃', 'pastel yellow', 0xfffdfd96),
    PromptColor.shade('butter_yellow', '奶油黃', 'butter yellow', 0xfffff1a8),
    PromptColor.shade('vanilla_yellow', '香草黃', 'vanilla yellow', 0xfff3e5ab),
    PromptColor.shade(
        'moonlight_yellow', '月光黃', 'moonlight yellow', 0xfffff7c2),
    PromptColor.shade('champagne', '香檳色', 'champagne', 0xfff7e7ce),
    PromptColor.shade('lemon_chiffon', '淺檸檬黃', 'lemon chiffon', 0xfffffacd),
    PromptColor.shade('canary_yellow', '金絲雀黃', 'canary yellow', 0xffffef00),
    PromptColor.shade(
        'sunflower_yellow', '向日葵黃', 'sunflower yellow', 0xffffda03),
    PromptColor.shade(
        'dandelion_yellow', '蒲公英黃', 'dandelion yellow', 0xfffedd5b),
    PromptColor.shade('banana_yellow', '香蕉黃', 'banana yellow', 0xffffe135),
    PromptColor.shade(
        'pineapple_yellow', '鳳梨黃', 'pineapple yellow', 0xfffde336),
    PromptColor.shade('honey_yellow', '蜂蜜黃', 'honey yellow', 0xfff4b41a),
    PromptColor.shade('marigold_yellow', '金盞花黃', 'marigold yellow', 0xfffcb51b),
    PromptColor.shade('saffron_yellow', '藏紅花黃', 'saffron yellow', 0xfff4c430),
    PromptColor.shade('yolk_yellow', '蛋黃', 'yolk yellow', 0xffffcc33),
    PromptColor.shade('maize_yellow', '玉米黃', 'maize yellow', 0xfffbdd7e),
    PromptColor.shade('straw_yellow', '稻草黃', 'straw yellow', 0xffe4d96f),
    PromptColor.shade('sand_yellow', '沙黃色', 'sand yellow', 0xffd7b45d),
    PromptColor.shade('ochre_yellow', '土黃色', 'ochre yellow', 0xffcc9b38),
    PromptColor.shade('muted_yellow', '霧黃色', 'muted yellow', 0xffd2bc66),
    PromptColor.shade('lime_yellow', '青檸黃', 'lime yellow', 0xffdfff00),
    PromptColor.shade('neon_yellow', '霓虹黃', 'neon yellow', 0xffe7ff00),
    PromptColor.shade(
        'fluorescent_yellow', '螢光黃', 'fluorescent yellow', 0xffccff00),
    PromptColor.shade('golden_amber', '金黃琥珀', 'golden amber', 0xffe6a817),
    PromptColor.shade('dark_amber', '深琥珀色', 'dark amber', 0xffa66400),
    PromptColor.shade('light_amber', '淺琥珀色', 'light amber', 0xffffd77a),
  ],
  PaletteFamily.brown: [
    PromptColor('brown', '棕色', 'brown', 0xff925f38, basic: true),
    PromptColor('light_brown', '淺褐色', 'light brown', 0xffb5651d),
    PromptColor('dark_brown', '深褐色', 'dark brown', 0xff5c4033),
    PromptColor('coffee', '咖啡色', 'coffee', 0xff6f4e37),
    PromptColor('tan', '褐色', 'tan', 0xffd2b48c),
    PromptColor('camel', '駝色', 'camel', 0xffc19a6b),
    PromptColor('chocolate', '巧克力色', 'chocolate', 0xff7b3f00),
    PromptColor('chestnut', '栗棕色', 'chestnut', 0xff954535),
    PromptColor('khaki', '卡其色', 'khaki', 0xffc3b091),
    PromptColor('taupe', '灰褐色', 'taupe', 0xff483c32),
    PromptColor('caramel_brown', '焦糖棕', 'caramel brown', 0xffaf6f38,
        recognizeInOutfits: false),
    PromptColor.shade('espresso_brown', '黑咖啡棕', 'espresso brown', 0xff35221a),
    PromptColor.shade(
        'dark_chocolate_brown', '苦巧克力棕', 'dark chocolate brown', 0xff3b241b),
    PromptColor.shade('cocoa_brown', '可可棕', 'cocoa brown', 0xff70483c),
    PromptColor.shade('mocha_brown', '摩卡棕', 'mocha brown', 0xff795548),
    PromptColor.shade('latte_brown', '拿鐵棕', 'latte brown', 0xffb18c6e),
    PromptColor.shade('milk_tea_brown', '奶茶棕', 'milk tea brown', 0xffb89578),
    PromptColor.shade('hazelnut_brown', '榛果棕', 'hazelnut brown', 0xff996b45),
    PromptColor.shade('hazel', '榛果色', 'hazel', 0xff98783c),
    PromptColor.shade('green_hazel', '綠榛果色', 'green hazel', 0xff899055),
    PromptColor.shade('golden_hazel', '金榛果色', 'golden hazel', 0xffb28c43),
    PromptColor.shade('walnut_brown', '核桃棕', 'walnut brown', 0xff68452f),
    PromptColor.shade('oak_brown', '橡木棕', 'oak brown', 0xff9a734e),
    PromptColor.shade('mahogany_brown', '紅木棕', 'mahogany brown', 0xff743d2b),
    PromptColor.shade('teak_brown', '柚木棕', 'teak brown', 0xff8b5a3c),
    PromptColor.shade('maple_brown', '楓糖棕', 'maple brown', 0xffa55f32),
    PromptColor.shade('cinnamon_brown', '肉桂棕', 'cinnamon brown', 0xffa95c3b),
    PromptColor.shade(
        'gingerbread_brown', '薑餅棕', 'gingerbread brown', 0xff94502d),
    PromptColor.shade('toffee_brown', '太妃糖棕', 'toffee brown', 0xffa16b41),
    PromptColor.shade('honey_brown', '蜂蜜棕', 'honey brown', 0xffb98246),
    PromptColor.shade('golden_brown', '金棕色', 'golden brown', 0xff996515),
    PromptColor.shade('amber_brown', '琥珀棕', 'amber brown', 0xffa85b25),
    PromptColor.shade('copper_brown', '銅棕色', 'copper brown', 0xff996045),
    PromptColor.shade('red_brown', '赤褐色', 'red-brown', 0xff8b3e2f),
    PromptColor.shade('auburn', '紅棕色', 'auburn', 0xff8e4336),
    PromptColor.shade('orange_brown', '橘棕色', 'orange-brown', 0xffb86225),
    PromptColor.shade('rust_brown', '鐵鏽棕', 'rust brown', 0xff8b3f23),
    PromptColor.shade('peach_brown', '桃棕色', 'peach brown', 0xffbc8066),
    PromptColor.shade('rose_brown', '玫瑰棕', 'rose brown', 0xff98665f),
    PromptColor.shade('smoky_brown', '煙燻棕', 'smoky brown', 0xff6b5750),
    PromptColor.shade('ash_brown', '霧灰棕', 'ash brown', 0xff8b7765),
    PromptColor.shade('mushroom_brown', '蘑菇棕', 'mushroom brown', 0xff9b897b),
    PromptColor.shade('olive_brown', '橄欖棕', 'olive brown', 0xff75623d),
    PromptColor.shade('sandy_brown', '沙棕色', 'sandy brown', 0xfff4a460),
    PromptColor.shade('saddle_brown', '鞍革棕', 'saddle brown', 0xff8b4513),
    PromptColor.shade('sepia', '棕褐色', 'sepia', 0xff704214),
    PromptColor.shade('burnt_sienna', '赤陶棕', 'burnt sienna', 0xffe97451),
    PromptColor.shade('burnt_umber', '棕土色', 'burnt umber', 0xff8a3324),
    PromptColor.shade('flaxen_brown', '亞麻棕', 'flaxen brown', 0xffb69268),
    PromptColor.shade(
        'reddish_chestnut', '栗紅色', 'reddish chestnut', 0xff913b2a),
    PromptColor.shade('ginger', '薑橘色', 'ginger', 0xffd46f31),
  ],
  PaletteFamily.green: [
    PromptColor('green', '綠色', 'green', 0xff22c55e, basic: true),
    PromptColor.shade('golden_green', '金綠色', 'golden-green', 0xffb5b239),
    PromptColor.shade(
        'light_yellow_green', '淺黃綠色', 'light yellow-green', 0xffd5ed83),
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
    PromptColor('pale_green', '淡綠色', 'pale green', 0xffc9e9c3),
    PromptColor('grayish_green', '灰綠色', 'grayish-green', 0xff849b83),
    PromptColor.shade('pure_green', '純綠色', 'pure green', 0xff00ff00),
    PromptColor.shade('bright_green', '亮綠色', 'bright green', 0xff66ff00),
    PromptColor.shade('vivid_green', '鮮綠色', 'vivid green', 0xff00d941),
    PromptColor.shade('neon_green', '霓虹綠', 'neon green', 0xff39ff14),
    PromptColor.shade(
        'fluorescent_green', '螢光綠', 'fluorescent green', 0xffccff33),
    PromptColor.shade('electric_green', '電光綠', 'electric green', 0xff21fc0d),
    PromptColor.shade('grass_green', '草綠色', 'grass green', 0xff4c9a2a),
    PromptColor.shade('lawn_green', '嫩草綠', 'lawn green', 0xff7cfc00),
    PromptColor.shade('apple_green', '蘋果綠', 'apple green', 0xff8db600),
    PromptColor.shade('lime_green', '青檸綠', 'lime green', 0xff32cd32),
    PromptColor.shade('pear_green', '梨綠色', 'pear green', 0xffd1e231),
    PromptColor.shade('pistachio_green', '開心果綠', 'pistachio green', 0xff93c572),
    PromptColor.shade('avocado_green', '酪梨綠', 'avocado green', 0xff568203),
    PromptColor.shade('chartreuse', '查特酒綠', 'chartreuse', 0xff7fff00),
    PromptColor.shade('matcha_green', '抹茶綠', 'matcha green', 0xff9cb86f),
    PromptColor.shade('tea_green', '茶綠色', 'tea green', 0xffd0f0c0),
    PromptColor.shade('pale_mint_green', '淡薄荷綠', 'pale mint green', 0xffcbffe5),
    PromptColor.shade('pastel_green', '粉彩綠', 'pastel green', 0xff9ee09e),
    PromptColor.shade(
        'pastel_mint_green', '粉彩薄荷綠', 'pastel mint green', 0xffaaf0d1),
    PromptColor.shade('celadon_green', '青瓷綠', 'celadon green', 0xfface1af),
    PromptColor.shade(
        'eucalyptus_green', '尤加利綠', 'eucalyptus green', 0xff5f9281),
    PromptColor.shade('spring_green', '春綠色', 'spring green', 0xff00ff7f),
    PromptColor.shade('shamrock_green', '三葉草綠', 'shamrock green', 0xff009e60),
    PromptColor.shade('leaf_green', '葉綠色', 'leaf green', 0xff5ca33c),
    PromptColor.shade('bamboo_green', '竹綠色', 'bamboo green', 0xff73964d),
    PromptColor.shade('moss_green', '苔蘚綠', 'moss green', 0xff8a9a5b),
    PromptColor.shade('fern_green', '蕨綠色', 'fern green', 0xff4f7942),
    PromptColor.shade('olive_drab', '橄欖軍綠', 'olive drab', 0xff6b8e23),
    PromptColor.shade('army_green', '軍綠色', 'army green', 0xff4b5320),
    PromptColor.shade('khaki_green', '卡其綠', 'khaki green', 0xff728639),
    PromptColor.shade(
        'dark_olive_green', '深橄欖綠', 'dark olive green', 0xff556b2f),
    PromptColor.shade('hunter_green', '獵人綠', 'hunter green', 0xff355e3b),
    PromptColor.shade('pine_green', '松綠色', 'pine green', 0xff01796f),
    PromptColor.shade('bottle_green', '瓶綠色', 'bottle green', 0xff006a4e),
    PromptColor.shade('ink_green', '墨綠色', 'ink green', 0xff0b3b2e),
    PromptColor.shade(
        'deep_emerald_green', '深翠綠', 'deep emerald green', 0xff006747),
    PromptColor.shade('malachite_green', '孔雀石綠', 'malachite green', 0xff0bda51),
    PromptColor.shade('sea_green', '海綠色', 'sea green', 0xff2e8b57),
    PromptColor.shade('seafoam_green', '海沫綠', 'seafoam green', 0xff93e9be),
    PromptColor.shade('muted_green', '霧綠色', 'muted green', 0xff709775),
    PromptColor.shade(
        'dusty_mint_green', '灰薄荷綠', 'dusty mint green', 0xff9bc4b2),
    PromptColor.shade('viridian', '翡翠青', 'viridian', 0xff40826d),
    PromptColor.shade('pale_jade_green', '碧玉綠', 'pale jade green', 0xff9ed9b3),
    PromptColor.shade('dark_jade_green', '深玉綠', 'dark jade green', 0xff126b53),
  ],
  PaletteFamily.cyan: [
    PromptColor('aqua', '水藍色', 'aqua', 0xff22d3ee),
    PromptColor.shade('teal_black', '藍綠黑色', 'teal-black', 0xff0b2023),
    PromptColor('turquoise', '綠松石色', 'turquoise', 0xff14b8a6),
    PromptColor('teal', '藍綠色', 'teal', 0xff0f766e),
    PromptColor.shade('cyan', '青色', 'cyan', 0xff00ffff),
    PromptColor.shade('light_cyan', '淺青色', 'light cyan', 0xffe0ffff),
    PromptColor.shade('pale_cyan', '淡青色', 'pale cyan', 0xffc4fafa),
    PromptColor.shade('pastel_cyan', '粉彩青', 'pastel cyan', 0xffa4f4f9),
    PromptColor.shade('bright_cyan', '亮青色', 'bright cyan', 0xff41fdfe),
    PromptColor.shade('neon_cyan', '霓虹青', 'neon cyan', 0xff00fff9),
    PromptColor.shade('dark_cyan', '深青色', 'dark cyan', 0xff008b8b),
    PromptColor.shade('electric_cyan', '電光青', 'electric cyan', 0xff0ff0fc),
    PromptColor.shade('icy_cyan', '冰青色', 'icy cyan', 0xffc9fbff),
    PromptColor.shade('icy_mint', '冰薄荷色', 'icy mint', 0xffd5fff5),
    PromptColor.shade('mint_blue', '薄荷藍', 'mint blue', 0xff80d5cc),
    PromptColor.shade('aquamarine', '碧綠藍', 'aquamarine', 0xff7fffd4),
    PromptColor.shade(
        'medium_aquamarine', '中碧綠藍', 'medium aquamarine', 0xff66cdaa),
    PromptColor.shade('light_aqua', '淺水藍', 'light aqua', 0xff8cffff),
    PromptColor.shade('dark_aqua', '深水藍', 'dark aqua', 0xff05696b),
    PromptColor.shade('pastel_aqua', '粉彩水藍', 'pastel aqua', 0xffa0e7e5),
    PromptColor.shade(
        'light_turquoise', '淺綠松石色', 'light turquoise', 0xffafeeee),
    PromptColor.shade(
        'bright_turquoise', '亮綠松石色', 'bright turquoise', 0xff08e8de),
    PromptColor.shade('dark_turquoise', '深綠松石色', 'dark turquoise', 0xff00ced1),
    PromptColor.shade('turquoise_blue', '松石藍', 'turquoise blue', 0xff00c5cd),
    PromptColor.shade('turquoise_green', '松石綠', 'turquoise green', 0xff00c7a5),
    PromptColor.shade('light_teal', '淺藍綠色', 'light teal', 0xff90e4c1),
    PromptColor.shade('dark_teal', '深藍綠色', 'dark teal', 0xff014d4e),
    PromptColor.shade('peacock_green', '孔雀綠', 'peacock green', 0xff00a693),
    PromptColor.shade('peacock_blue', '孔雀藍', 'peacock blue', 0xff005f69),
    PromptColor.shade('cyan_blue', '青藍色', 'cyan blue', 0xff14b4dd),
    PromptColor.shade('teal_blue', '鴨羽藍', 'teal blue', 0xff367588),
    PromptColor.shade('teal_green', '鴨羽綠', 'teal green', 0xff00827f),
    PromptColor.shade('greenish_blue', '綠藍色', 'greenish blue', 0xff009caa),
    PromptColor.shade('ocean_green', '海洋綠', 'ocean green', 0xff48bf91),
  ],
  PaletteFamily.blue: [
    PromptColor('blue', '藍色', 'blue', 0xff3b82f6, basic: true),
    PromptColor.shade('soft_azure_blue', '柔和蔚藍', 'soft azure blue', 0xff70baff),
    PromptColor.shade(
        'clear_sapphire_blue', '清透寶石藍', 'clear sapphire blue', 0xff226bd8),
    PromptColor.shade('dull_blue', '灰暗藍', 'dull blue', 0xff4d648d),
    PromptColor('light_blue', '淺藍色', 'light blue', 0xff7dd3fc),
    PromptColor('dark_blue', '深藍色', 'dark blue', 0xff1d4ed8),
    PromptColor('navy', '海軍藍', 'navy', 0xff1e3a8a),
    PromptColor('navy_blue_black', '深藍黑色', 'navy blue-black', 0xff19213d),
    PromptColor('sky_blue', '天藍色', 'sky blue', 0xff38bdf8),
    PromptColor('pastel_blue', '粉彩藍', 'pastel blue', 0xff93c5fd),
    PromptColor('royal_blue', '寶藍色', 'royal blue', 0xff4169e1),
    PromptColor('azure', '蔚藍色', 'azure', 0xff007fff),
    PromptColor('cobalt_blue', '鈷藍色', 'cobalt blue', 0xff0047ab),
    PromptColor('sapphire_blue', '寶石藍', 'sapphire blue', 0xff0f52ba),
    PromptColor('steel_blue', '鋼藍色', 'steel blue', 0xff4682b4),
    PromptColor('midnight_blue', '午夜藍', 'midnight blue', 0xff191970),
    PromptColor('powder_blue', '粉藍', 'powder blue', 0xffb0e0e6),
    PromptColor('pale_blue', '淡藍色', 'pale blue', 0xffc6e8f5),
    PromptColor('silver_blue', '銀藍色', 'silver-blue', 0xffa7c4d9),
    PromptColor('two_tone_blue', '雙色藍', 'two-tone blue', 0xff5a91cc),
    PromptColor('blue_gray', '藍灰色', 'blue-gray', 0xff7692a2),
    PromptColor('gray_blue', '灰藍色', 'gray-blue', 0xff879cae),
    PromptColor.shade('pure_blue', '純藍色', 'pure blue', 0xff0000ff),
    PromptColor.shade('bright_blue', '亮藍色', 'bright blue', 0xff0096ff),
    PromptColor.shade('vivid_blue', '鮮藍色', 'vivid blue', 0xff152eff),
    PromptColor.shade('neon_blue', '霓虹藍', 'neon blue', 0xff4d4dff),
    PromptColor.shade('electric_blue', '電光藍', 'electric blue', 0xff7df9ff),
    PromptColor.shade('icy_blue', '冰藍色', 'icy blue', 0xffc0e8ff),
    PromptColor.shade('arctic_blue', '極地藍', 'arctic blue', 0xff93d3f3),
    PromptColor.shade('baby_blue', '嬰兒藍', 'baby blue', 0xff89cff0),
    PromptColor.shade('crystal_blue', '水晶藍', 'crystal blue', 0xff68a0b0),
    PromptColor.shade('sea_salt_blue', '海鹽藍', 'sea salt blue', 0xffb8d6e8),
    PromptColor.shade('dusty_blue', '霧藍色', 'dusty blue', 0xff7d9bb5),
    PromptColor.shade('misty_blue', '霧霾藍', 'misty blue', 0xffa0b9ce),
    PromptColor.shade('soft_blue', '柔藍色', 'soft blue', 0xff92b9e2),
    PromptColor.shade('muted_blue', '低彩藍', 'muted blue', 0xff54799d),
    PromptColor.shade('denim_blue', '牛仔藍', 'denim blue', 0xff1560bd),
    PromptColor.shade('cornflower_blue', '矢車菊藍', 'cornflower blue', 0xff6495ed),
    PromptColor.shade('periwinkle', '長春花藍', 'periwinkle', 0xffccccff),
    PromptColor.shade('hydrangea_blue', '繡球花藍', 'hydrangea blue', 0xff7998d3),
    PromptColor.shade('lavender_blue', '薰衣草藍', 'lavender blue', 0xffb8b8ff),
    PromptColor.shade('alice_blue', '愛麗絲藍', 'alice blue', 0xfff0f8ff),
    PromptColor.shade('light_sky_blue', '淺天藍色', 'light sky blue', 0xff87cefa),
    PromptColor.shade('deep_sky_blue', '深天藍色', 'deep sky blue', 0xff00bfff),
    PromptColor.shade('cerulean_blue', '天青藍', 'cerulean blue', 0xff2a52be),
    PromptColor.shade('cerulean', '湛藍色', 'cerulean', 0xff007ba7),
    PromptColor.shade('lake_blue', '湖藍色', 'lake blue', 0xff318ce7),
    PromptColor.shade('ocean_blue', '海洋藍', 'ocean blue', 0xff0077be),
    PromptColor.shade('deep_ocean_blue', '深海藍', 'deep ocean blue', 0xff00395b),
    PromptColor.shade('prussian_blue', '普魯士藍', 'prussian blue', 0xff003153),
    PromptColor.shade('ultramarine', '群青色', 'ultramarine', 0xff120a8f),
    PromptColor.shade('egyptian_blue', '埃及藍', 'egyptian blue', 0xff1034a6),
    PromptColor.shade(
        'lapis_lazuli_blue', '青金石藍', 'lapis lazuli blue', 0xff26619c),
    PromptColor.shade('french_blue', '法式藍', 'french blue', 0xff0072bb),
    PromptColor.shade('dodger_blue', '道奇藍', 'dodger blue', 0xff1e90ff),
    PromptColor.shade('cadet_blue', '軍校藍', 'cadet blue', 0xff5f9ea0),
    PromptColor.shade(
        'light_steel_blue', '淺鋼藍', 'light steel blue', 0xffb0c4de),
    PromptColor.shade('slate_blue', '石板藍', 'slate blue', 0xff6a5acd),
    PromptColor.shade('dark_slate_blue', '暗石板藍', 'dark slate blue', 0xff483d8b),
    PromptColor.shade('ink_blue', '墨藍色', 'ink blue', 0xff152238),
    PromptColor.shade('night_sky_blue', '夜空藍', 'night sky blue', 0xff102448),
    PromptColor.shade('indigo_blue', '靛藍色', 'indigo blue', 0xff3f51b5),
    PromptColor.shade('glacier_blue', '冰川藍', 'glacier blue', 0xff79c2d0),
    PromptColor.shade('sky_azure', '青空藍', 'sky azure', 0xff57b9ff),
    PromptColor.shade(
        'deep_sapphire_blue', '深寶石藍', 'deep sapphire blue', 0xff082567),
    PromptColor.shade('blue_violet', '藍紫色', 'blue-violet', 0xff8a2be2),
  ],
  PaletteFamily.purple: [
    PromptColor('purple', '紫色', 'purple', 0xff8b5cf6, basic: true),
    PromptColor('dark_purple', '深紫色', 'dark purple', 0xff552380),
    PromptColor('light_purple', '淺紫色', 'light purple', 0xffc4a1e8),
    PromptColor('lavender', '薰衣草紫', 'lavender', 0xffc4b5fd),
    PromptColor('lilac', '淡紫色', 'lilac', 0xffc8a2c8),
    PromptColor('pink_purple', '粉紫色', 'pink-purple', 0xffd095d9),
    PromptColor('light_lavender', '淺薰衣草紫', 'light lavender', 0xffded0f3,
        recognizeInOutfits: false),
    PromptColor('violet', '紫羅蘭色', 'violet', 0xff8f4cc9,
        recognizeInOutfits: false),
    PromptColor('dark_violet', '深紫羅蘭色', 'dark violet', 0xff52316e,
        recognizeInOutfits: false),
    PromptColor.shade('indigo', '靛色', 'indigo', 0xff4b0082),
    PromptColor.shade('pure_purple', '純紫色', 'pure purple', 0xff800080),
    PromptColor.shade('bright_purple', '亮紫色', 'bright purple', 0xffbf40bf),
    PromptColor.shade('vivid_purple', '鮮紫色', 'vivid purple', 0xff9f00ff),
    PromptColor.shade('neon_purple', '霓虹紫', 'neon purple', 0xffbc13fe),
    PromptColor.shade('electric_purple', '電光紫', 'electric purple', 0xffbf00ff),
    PromptColor.shade(
        'fluorescent_purple', '螢光紫', 'fluorescent purple', 0xffd445ff),
    PromptColor.shade('pale_violet', '淡紫羅蘭色', 'pale violet', 0xffd3b7f3),
    PromptColor.shade('pale_lavender', '淡薰衣草紫', 'pale lavender', 0xffe6e6fa),
    PromptColor.shade('lavender_gray', '灰薰衣草紫', 'lavender gray', 0xffc4c3d0),
    PromptColor.shade('dusty_lilac', '灰丁香紫', 'dusty lilac', 0xffb69bbf),
    PromptColor.shade('lilac_purple', '丁香紫', 'lilac purple', 0xffb78bc3),
    PromptColor.shade('wisteria', '紫藤色', 'wisteria', 0xffc9a0dc),
    PromptColor.shade('soft_purple', '柔紫色', 'soft purple', 0xffb19cd9),
    PromptColor.shade('pastel_purple', '粉彩紫', 'pastel purple', 0xffc3b1e1),
    PromptColor.shade('pastel_violet', '粉彩紫羅蘭', 'pastel violet', 0xffcb99c9),
    PromptColor.shade('dusty_purple', '霧紫色', 'dusty purple', 0xff8878a0),
    PromptColor.shade('mauve', '藕紫色', 'mauve', 0xffe0b0ff),
    PromptColor.shade('dark_mauve', '深藕紫色', 'dark mauve', 0xff874c62),
    PromptColor.shade('orchid', '蘭花紫', 'orchid', 0xffda70d6),
    PromptColor.shade('dark_orchid', '深蘭花紫', 'dark orchid', 0xff9932cc),
    PromptColor.shade('amethyst', '紫水晶色', 'amethyst', 0xff9966cc),
    PromptColor.shade('dark_amethyst', '深紫水晶色', 'dark amethyst', 0xff5b3082),
    PromptColor.shade('iris_purple', '鳶尾紫', 'iris purple', 0xff5a4fcf),
    PromptColor.shade('hyacinth_purple', '風信子紫', 'hyacinth purple', 0xff9075c5),
    PromptColor.shade('royal_purple', '皇家紫', 'royal purple', 0xff7851a9),
    PromptColor.shade('imperial_purple', '帝王紫', 'imperial purple', 0xff602f6b),
    PromptColor.shade('byzantium', '拜占庭紫', 'byzantium', 0xff702963),
    PromptColor.shade('grape_purple', '葡萄紫', 'grape purple', 0xff6f2da8),
    PromptColor.shade('plum', '李子紫', 'plum', 0xff8e4585),
    PromptColor.shade('pale_plum', '淡梅紫', 'pale plum', 0xffdda0dd),
    PromptColor.shade('mulberry', '桑葚紫', 'mulberry', 0xffc54b8c),
    PromptColor.shade('berry_purple', '莓紫色', 'berry purple', 0xff8d2d56),
    PromptColor.shade('eggplant_purple', '茄紫色', 'eggplant purple', 0xff614051),
    PromptColor.shade('midnight_purple', '午夜紫', 'midnight purple', 0xff280137),
    PromptColor.shade('deep_purple', '暗紫色', 'deep purple', 0xff36013f),
    PromptColor.shade('red_violet', '紅紫色', 'red-violet', 0xffc71585),
    PromptColor.shade('purple_pink', '紫粉色', 'purple-pink', 0xffd783bc),
    PromptColor.shade('midnight_violet', '午夜藍紫', 'midnight violet', 0xff30234d),
    PromptColor.shade('light_indigo', '淡靛色', 'light indigo', 0xff6d5acf),
  ],
  PaletteFamily.blonde: [
    PromptColor('blonde', '金色', 'blonde', 0xffffd166),
    PromptColor.shade('lime_blonde', '萊姆金色', 'lime-blonde', 0xffdce677),
    PromptColor.shade(
        'platinum_blonde', '鉑金淺金色', 'platinum blonde', 0xfff5e7cf),
    PromptColor.shade('icy_blonde', '冰金色', 'icy blonde', 0xffece7df),
    PromptColor.shade('silver_blonde', '銀金色', 'silver blonde', 0xffd9d5ca),
    PromptColor.shade('pearl_blonde', '珍珠金色', 'pearl blonde', 0xffeee1d6),
    PromptColor.shade('light_blonde', '淺金色', 'light blonde', 0xfff3dca5),
    PromptColor.shade('medium_blonde', '中金色', 'medium blonde', 0xffd3ad6e),
    PromptColor.shade('dark_blonde', '深金棕色', 'dark blonde', 0xffa78252),
    PromptColor.shade('natural_blonde', '自然金色', 'natural blonde', 0xffdbb979),
    PromptColor.shade('cool_blonde', '冷金色', 'cool blonde', 0xffd2c1a0),
    PromptColor.shade('warm_blonde', '暖金色', 'warm blonde', 0xffe3b76b),
    PromptColor.shade('flaxen_blonde', '亞麻金色', 'flaxen blonde', 0xffeedc9b),
    PromptColor.shade('ash_blonde', '灰金色', 'ash blonde', 0xffc1b096),
    PromptColor.shade('dark_ash_blonde', '深灰金色', 'dark ash blonde', 0xff96856d),
    PromptColor.shade('beige_blonde', '米金色', 'beige blonde', 0xffdfc6a3),
    PromptColor.shade('sandy_blonde', '沙金色', 'sandy blonde', 0xffd2b48a),
    PromptColor.shade(
        'champagne_blonde', '香檳淺金色', 'champagne blonde', 0xffe8cfad),
    PromptColor.shade('vanilla_blonde', '香草金色', 'vanilla blonde', 0xfff4e2ae),
    PromptColor.shade('buttery_blonde', '奶油金色', 'buttery blonde', 0xfff5d486),
    PromptColor.shade('honey_blonde', '蜂蜜金色', 'honey blonde', 0xffd9a455),
    PromptColor.shade('caramel_blonde', '焦糖金色', 'caramel blonde', 0xffc88c4e),
    PromptColor.shade(
        'strawberry_blonde', '草莓金色', 'strawberry blonde', 0xffe7ad84),
    PromptColor.shade(
        'rose_gold_blonde', '玫瑰淺金色', 'rose gold blonde', 0xffe2aaa0),
    PromptColor.shade('peach_blonde', '蜜桃金色', 'peach blonde', 0xfff2b795),
    PromptColor.shade('copper_blonde', '銅金色', 'copper blonde', 0xffd58b57),
  ],
  PaletteFamily.metal: [
    PromptColor('gold', '金色', 'gold', 0xffd4a72c, basic: true),
    PromptColor.shade('pale_silver', '淡銀色', 'pale silver', 0xffe4e8ed),
    PromptColor('silver', '銀色', 'silver', 0xffcbd5e1, basic: true),
    PromptColor('copper', '銅色', 'copper', 0xffb87333),
    PromptColor('rose_gold', '玫瑰金', 'rose gold', 0xffb76e79),
    PromptColor('antique_gold', '古董金', 'antique gold', 0xffb69b54),
    PromptColor('champagne_gold', '香檳金', 'champagne gold', 0xffd9c08c,
        recognizeInOutfits: false),
    PromptColor.shade('white_gold', '白金色', 'white gold', 0xffe5ddca),
    PromptColor.shade('pale_gold', '淡金色', 'pale gold', 0xffe6cf8b),
    PromptColor.shade('bright_gold', '亮金色', 'bright gold', 0xfff5c542),
    PromptColor.shade('dark_gold', '深金色', 'dark gold', 0xffa67c00),
    PromptColor.shade('matte_gold', '霧面金', 'matte gold', 0xffc6a258),
    PromptColor.shade('red_gold', '赤金色', 'red gold', 0xffc77543),
    PromptColor.shade('pink_gold', '粉金色', 'pink gold', 0xffe6afa5),
    PromptColor.shade('green_gold', '綠金色', 'green gold', 0xffb8b35b),
    PromptColor.shade('old_gold', '舊金色', 'old gold', 0xffcfb53b),
    PromptColor.shade('brass_gold', '黃銅色', 'brass gold', 0xffb5a642),
    PromptColor.shade('antique_brass', '古黃銅色', 'antique brass', 0xffcd9575),
    PromptColor.shade('metallic_copper', '金屬銅色', 'metallic copper', 0xffb66a3c),
    PromptColor.shade('red_copper', '紅銅色', 'red copper', 0xffb45c42),
    PromptColor.shade('bronze', '青銅色', 'bronze', 0xffcd7f32),
    PromptColor.shade('antique_bronze', '古銅色', 'antique bronze', 0xff665d1e),
    PromptColor.shade('dark_bronze', '深古銅色', 'dark bronze', 0xff804a00),
    PromptColor.shade('bright_silver', '亮銀色', 'bright silver', 0xffe1e6eb),
    PromptColor.shade('matte_silver', '霧銀色', 'matte silver', 0xffb6bbc1),
    PromptColor.shade('antique_silver', '古銀色', 'antique silver', 0xff90908b),
    PromptColor.shade('platinum_silver', '鉑金色', 'platinum silver', 0xffe5e4e2),
    PromptColor.shade('chrome_silver', '鉻銀色', 'chrome silver', 0xffc4cbd3),
    PromptColor.shade('steel_gray', '鋼灰色', 'steel gray', 0xff71797e),
    PromptColor.shade('gunmetal_gray', '槍鐵灰', 'gunmetal gray', 0xff2a3439),
    PromptColor.shade('titanium_gray', '鈦灰色', 'titanium gray', 0xff878681),
    PromptColor.shade('metallic_black', '金屬黑', 'metallic black', 0xff292c33),
    PromptColor.shade('metallic_blue', '金屬藍', 'metallic blue', 0xff32527b),
    PromptColor.shade('metallic_purple', '金屬紫', 'metallic purple', 0xff805487),
    PromptColor.shade('metallic_green', '金屬綠', 'metallic green', 0xff296e49),
    PromptColor.shade('metallic_red', '金屬紅', 'metallic red', 0xffa62c2b),
    PromptColor.shade('metallic_pink', '金屬粉', 'metallic pink', 0xffd59bb3),
    PromptColor.shade('metallic_gold', '金屬金', 'metallic gold', 0xffd4af37),
    PromptColor.shade('metallic_silver', '金屬銀', 'metallic silver', 0xffaaa9ad),
  ],
  PaletteFamily.mixed: [
    PromptColor('multicolored', '多彩', 'multicolored', 0xff9ca3af, basic: true),
    PromptColor.shade('purple_green', '紫綠雙色', 'purple-green', 0xff80788c),
  ],
};

/// Keep the common colours at the top. Within a family the familiar shades
/// come first, followed by the more specific alternatives.
final unifiedPromptColors = List<PromptColor>.unmodifiable([
  for (final basic in [true, false])
    for (final family in paletteByFamily.values)
      ...family.where((color) => color.basic == basic),
]);

final _paletteNames = unifiedPromptColors.map((c) => c.en).toList()
  ..sort((a, b) => b.length.compareTo(a.length));

// Reverse lookup normalizes punctuation to spaces. Return the canonical
// spelling so e.g. "silver white" still resolves to the saved silver-white ID.
final _canonicalNames = {
  for (final name in _paletteNames) name.replaceAll('-', ' '): name,
};
final promptColorPattern = _paletteNames
    .map((name) => name.split('-').map(RegExp.escape).join('[- ]'))
    .join('|');
final _colorWords = RegExp(r'(?:^|\s)(' + promptColorPattern + r')(?=\s|$)');

/// Match whole phrases, longest first. For example, do not also return
/// "rose" and "gold" for "rose gold blonde hair".
Iterable<String> promptColorWords(String value) => _colorWords
    .allMatches(value.toLowerCase())
    .map((m) => _canonicalNames[m[1]!.replaceAll('-', ' ')]!);

String _normalizeColorName(String value) => value
    .toLowerCase()
    .replaceAll('grey', 'gray')
    .replaceAll('橙', '橘')
    .replaceAll(RegExp(r'[-_\s]+'), ' ')
    .trim();

final _searchNames = {
  for (final c in unifiedPromptColors)
    c: _normalizeColorName(c.zh + ' ' + c.en),
};

int? paletteSearchRgb(String input) {
  var hex = input.trim();
  if (hex.startsWith('#')) {
    hex = hex.substring(1);
    if (hex.length == 3) hex = hex.split('').map((c) => c + c).join();
  }
  if (!RegExp(r'^[a-fA-F0-9]{6}$').hasMatch(hex)) return null;
  return int.parse(hex, radix: 16);
}

// Red-mean weighted RGB distance. Rank the actual swatches instead of
// inserting unsupported hexadecimal strings into the English prompt.
int _distance(int a, int b) {
  final red1 = (a >> 16) & 255;
  final red2 = (b >> 16) & 255;
  final mean = (red1 + red2) ~/ 2;
  final r = red1 - red2;
  final g = ((a >> 8) & 255) - ((b >> 8) & 255);
  final bDiff = (a & 255) - (b & 255);
  return (512 + mean) * r * r + 1024 * g * g + (767 - mean) * bDiff * bDiff;
}

List<PromptColor> searchPalette(String query,
    {PaletteFamily? family, Set<String>? available}) {
  final group = family == null ? unifiedPromptColors : paletteByFamily[family]!;
  final source = available == null
      ? group
      : group.where((c) => available.contains(c.en)).toList();
  final rgb = paletteSearchRgb(query);
  if (rgb != null) {
    final colors = source.where((c) => !c.isMixed).toList()
      ..sort((a, b) {
        final d = _distance(a.argb, rgb).compareTo(_distance(b.argb, rgb));
        return d == 0 ? a.id.compareTo(b.id) : d;
      });
    return colors.take(12).toList();
  }
  final name = _normalizeColorName(query);
  if (name.isEmpty) return source;
  final terms = name.split(' ');
  return source
      .where((color) => terms.every(_searchNames[color]!.contains))
      .toList();
}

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
