import 'catalog_data.dart';

// Exact general tags checked against Danbooru's tags.json and tag group wikis.
// The shortcuts reference the same IDs as the normal category pickers.
List<CatalogTagData> _official(
  String group,
  int order,
  List<(String, String)> labels,
) =>
    [
      for (final (zh, en) in labels)
        CatalogTagData(
          id: 'featured_${en.replaceAll(RegExp(r"[^a-z0-9]+"), "_")}',
          group: group,
          zh: zh,
          en: en,
          order: order,
          support: 'official',
        ),
    ];

// https://safebooru.donmai.us/wiki_pages/tag_group:eyes_tags
// https://safebooru.donmai.us/wiki_pages/tag_group:face_tags
// https://safebooru.donmai.us/wiki_pages/tag_group:posture
// https://safebooru.donmai.us/wiki_pages/tag_group:gestures
// https://safebooru.donmai.us/wiki_pages/tag_group:hands
final cuteTags = [
  ..._official('手部姿勢', 4, [
    ('單手貓掌姿勢', 'single paw pose'),
    ('雙手比讚', 'double thumbs up'),
    ('雙手比 OK', 'double ok sign'),
    ('手指圈眼比眼鏡', 'hand glasses'),
    ('雙手各比一個指愛心', 'double finger heart'),
  ]),
  ..._official('表情', 4, [
    ('俏皮眨眼吐舌', 'tehepero'),
    ('嘴裡有愛心', 'heart in mouth'),
    ('耳朵泛紅', 'ear blush'),
  ]),
  ..._official('動作', 4, [
    ('伸手討抱抱', 'carry me'),
    ('抱住自己的尾巴', 'hugging own tail'),
  ]),
  ..._official('多人互動', 4, [
    ('突然抱住對方', 'surprise hug'),
    ('在對方頭後比兔耳', 'bunny ears prank'),
    ('替對方整理頭髮', "adjusting another's hair"),
    ('兩人的尾巴合成愛心', 'heart tail duo'),
  ]),
  ..._official('眼睛', 2, [
    ('肉球形瞳孔', 'paw-shaped pupils'),
    ('貓咪形瞳孔', 'cat-shaped pupils'),
    ('兔子形瞳孔', 'rabbit-shaped pupils'),
    ('花朵形瞳孔', 'flower-shaped pupils'),
    ('蝴蝶形瞳孔', 'butterfly-shaped pupils'),
    ('雪花瞳孔', 'snowflake pupils'),
    ('音符形瞳孔', 'musical note-shaped pupils'),
    ('新月形瞳孔', 'crescent-shaped pupils'),
    ('眼中倒影', 'eye reflection'),
    ('符號形瞳孔', 'symbol-shaped pupils'),
    ('菱形瞳孔', 'diamond-shaped pupils'),
    ('幸運草形瞳孔', 'clover-shaped pupils'),
  ]),
];

// https://danbooru.donmai.us/wiki_pages/hair_flaps
// https://danbooru.donmai.us/wiki_pages/folded_hair
// https://danbooru.donmai.us/wiki_pages/hair_tubes
final appearanceTags = [
  ..._official('臉部特徵', 1, [
    ('短眉', 'short eyebrows'),
  ]),
  ..._official('髮型', 1, [
    ('一縷散落的頭髮', 'loose hair strand'),
    ('捲曲鬢髮', 'curly sidelocks'),
    ('摺回固定的髮束', 'folded hair'),
    ('頭部兩側翹起的髮束', 'hair flaps'),
  ]),
  ..._official('配件・髮飾', 2, [
    ('管狀束髮飾', 'hair tubes'),
    ('球形髮圈', 'hair bobbles'),
    ('愛心髮飾', 'heart hair ornament'),
    ('翅膀髮飾', 'wing hair ornament'),
  ]),
];

final dailyTags = _official('動作', 4, [
  ('拍照', 'taking picture'),
  ('拿著娃娃', 'holding doll'),
  ('對鏡自拍', 'mirror selfie'),
  ('刷牙', 'brushing teeth'),
  ('剪頭髮', 'cutting hair'),
  ('嘴裡叼花', 'flower in mouth'),
  ('聞花香', 'smelling flower'),
  ('編織毛線', 'knitting'),
  ('把書頂在頭上', 'book on head'),
  ('趴在桌上睡', 'sleeping on desk'),
  ('吹涼食物', 'blowing on food'),
]);

// Shared interactions are emitted once outside the individual person groups.
// https://danbooru.donmai.us/wiki_pages/heart_hands_trio
final interactionTags = _official('多人互動', 4, [
  ('手搭在對方肩上', "hand on another's shoulder"),
  ('面向另一人', 'facing another'),
  ('倚靠在另一人身上', 'leaning on person'),
  ('手放在對方背上', "hand on another's back"),
  ('把人舉起', 'lifting person'),
  ('手扶著對方的腰', "hand on another's waist"),
  ('手臂環住對方脖子', 'arm around neck'),
  ('頭靠在對方肩上', "head on another's shoulder"),
  ('共撐一把傘', 'shared umbrella'),
  ('幫對方梳頭', "brushing another's hair"),
  ('遮住對方的眼睛', "covering another's eyes"),
  ('在耳邊低語', 'whispering in ear'),
  ('幫對方編辮子', "braiding another's hair"),
  ('替對方整理衣服', "adjusting another's clothes"),
  ('分享食物', 'sharing food'),
  ('團體擺姿勢', 'group pose'),
  ('三人合比一個愛心', 'heart hands trio'),
]);

// https://safebooru.donmai.us/wiki_pages/tag_group:lighting
final lightingTags = _official('光影效果', 10, [
  ('窗格投影', 'window shadow'),
  ('斑駁月光', 'dappled moonlight'),
  ('月光束', 'moonbeam'),
  ('水波／玻璃焦散光紋', 'caustics'),
  ('樹蔭', 'tree shade'),
  ('側光', 'sidelighting'),
  ('底光', 'underlighting'),
  ('光線折射', 'refraction'),
  ('次表面散射', 'subsurface scattering'),
  ('強烈明暗對比', 'chiaroscuro'),
  ('彩色陰影', 'colored shadow'),
  ('鏡頭光暈', 'lens flare'),
  ('鏡頭色差', 'chromatic aberration'),
  ('陽光束', 'sunbeam'),
  ('散景光斑', 'bokeh'),
  ('繞射星芒', 'diffraction spikes'),
  ('舞台燈', 'stage lights'),
  ('流光軌跡', 'light trail'),
  ('霓虹燈', 'neon lights'),
  ('聖誕彩燈', 'christmas lights'),
  ('生物發光', 'bioluminescence'),
  ('燈串', 'string lights'),
  ('長影', 'long shadow'),
]);

final environmentTags = _official('畫面氛圍', 10, [
  ('煙火', 'fireworks'),
  ('極光', 'aurora'),
  ('銀河', 'milky way'),
  ('流星雨', 'meteor shower'),
  ('星軌', 'star trail'),
  ('發光蝴蝶', 'glowing butterfly'),
  ('發光花朵', 'glowing flower'),
  ('肥皂泡泡', 'soap bubbles'),
  ('水滴', 'water drop'),
]);

// https://safebooru.donmai.us/wiki_pages/tag_group:backgrounds
const patternedBackgroundGroup = '圖案背景';
final backgroundTags = _official(patternedBackgroundGroup, 9, [
  ('肉球腳印背景', 'paw print background'),
  ('草莓背景', 'strawberry background'),
  ('兔子背景', 'rabbit background'),
  ('愛心背景', 'heart background'),
  ('蝴蝶結背景', 'bow background'),
  ('蕾絲背景', 'lace background'),
  ('泡泡背景', 'bubble background'),
  ('蝴蝶背景', 'butterfly background'),
  ('雲朵背景', 'cloud background'),
  ('花卉背景', 'floral background'),
  ('玫瑰背景', 'rose background'),
  ('雪花背景', 'snowflake background'),
  ('星形圖案背景', 'star symbol background'),
  ('星空背景', 'starry sky background'),
  ('閃光背景', 'sparkle background'),
  ('水彩背景', 'watercolor background'),
  ('圓點背景', 'polka dot background'),
  ('格紋布背景', 'gingham background'),
  ('放射光芒背景', 'sunburst background'),
]);
