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
  ]),
  ..._official('表情', 4, [
    ('俏皮眨眼吐舌', 'tehepero'),
    ('嘴裡有愛心', 'heart in mouth'),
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
  ]),
];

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
