/// Scene locations added to the shared prompt catalogue. The category is a
/// picker-only classification; the underlying indoor/outdoor group is kept for
/// old saves, scene randomisation and prompt output.
class ExpandedScene {
  const ExpandedScene(this.zh, this.en, this.category, {required this.indoor});

  final String zh;
  final String en;
  final String category;
  final bool indoor;

  String get id =>
      'scene_expanded_${en.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '_').replaceAll(RegExp(r'^_|_$'), '')}';
}

const expandedScenes = <ExpandedScene>[
  // Celestial and divine locations, shared across indoor and outdoor scenes.
  ExpandedScene('天國／天堂', 'heaven', 'celestial', indoor: false),
  ExpandedScene('雲海之上的天國', 'heaven above a sea of clouds', 'celestial', indoor: false),
  ExpandedScene('天國大門', 'gates of heaven', 'celestial', indoor: false),
  ExpandedScene('通往天國的雲端階梯', 'cloud stairway leading to heaven', 'celestial', indoor: false),
  ExpandedScene('雲端天使花園', 'angelic garden among the clouds', 'celestial', indoor: false),
  ExpandedScene('天界浮空島', 'floating island in the celestial realm', 'celestial', indoor: false),
  ExpandedScene('雲海中的神聖石台', 'sacred stone platform above the clouds', 'celestial', indoor: false),
  ExpandedScene('天界虹光橋', 'rainbow bridge in the celestial realm', 'celestial', indoor: false),
  ExpandedScene('天界審判庭', 'heavenly judgment hall', 'celestial', indoor: true),
  ExpandedScene('神聖審判法庭', 'divine court of judgment', 'celestial', indoor: true),
  ExpandedScene('天國王座大廳', 'heavenly throne hall', 'celestial', indoor: true),
  ExpandedScene('天使議會殿堂', 'angelic council chamber', 'celestial', indoor: true),
  ExpandedScene('神聖大教堂', 'sacred grand cathedral', 'celestial', indoor: true),
  ExpandedScene('靈魂審判之廳', 'hall of souls awaiting judgment', 'celestial', indoor: true),
  ExpandedScene('天界檔案圖書館', 'celestial archive library', 'celestial', indoor: true),
  ExpandedScene('神聖水晶祭壇', 'sacred crystal altar hall', 'celestial', indoor: true),
  // Indoor: home and daily life.
  ExpandedScene('陽光灑落的閣樓臥室', 'sunlit attic bedroom', 'home', indoor: true),
  ExpandedScene('窗邊閱讀角', 'window-side reading nook', 'home', indoor: true),
  ExpandedScene('暖爐旁的客廳', 'living room beside a fireplace', 'home',
      indoor: true),
  ExpandedScene('擺滿植物的公寓客廳', 'plant-filled apartment living room', 'home',
      indoor: true),
  ExpandedScene('鄉村小屋廚房', 'rustic cottage kitchen', 'home', indoor: true),
  ExpandedScene('閣樓縫紉室', 'attic sewing room', 'home', indoor: true),
  ExpandedScene('晨光中的用餐角落', 'sunlit breakfast nook', 'home', indoor: true),
  ExpandedScene('雨天窗邊的書房', 'study room beside a rainy window', 'home',
      indoor: true),
  ExpandedScene('木造小屋玄關', 'wooden cottage entryway', 'home', indoor: true),
  ExpandedScene('壁爐前的私人書房', 'private library with fireplace', 'home',
      indoor: true),
  // Indoor: shops and food.
  ExpandedScene('復古唱片行', 'vintage record shop', 'commerce', indoor: true),
  ExpandedScene('深夜甜點店', 'late-night dessert shop', 'commerce', indoor: true),
  ExpandedScene('溫室花店', 'greenhouse flower shop', 'commerce', indoor: true),
  ExpandedScene('手工巧克力店', 'artisan chocolate shop', 'commerce', indoor: true),
  ExpandedScene('老式照相館', 'vintage photography shop', 'commerce', indoor: true),
  ExpandedScene('二手古書店', 'secondhand antiquarian bookshop', 'commerce',
      indoor: true),
  ExpandedScene('麵包店烘焙廚房', 'bakery kitchen with ovens', 'commerce',
      indoor: true),
  ExpandedScene('市集室內香料店', 'indoor spice market stall', 'commerce',
      indoor: true),
  ExpandedScene('玻璃櫥窗旁的咖啡座', 'cafe table beside a glass storefront', 'commerce',
      indoor: true),
  ExpandedScene('復古旅館早餐廳', 'vintage hotel breakfast room', 'commerce',
      indoor: true),
  // Indoor: study and work.
  ExpandedScene('繪畫教室', 'painting classroom', 'work', indoor: true),
  ExpandedScene('陶藝工作室', 'pottery workshop', 'work', indoor: true),
  ExpandedScene(
      '玻璃天花的圖書閱覽室', 'library reading room under a glass ceiling', 'work',
      indoor: true),
  ExpandedScene('深夜動畫工作室', 'late-night animation studio', 'work', indoor: true),
  ExpandedScene('擺滿樂器的排練室', 'music rehearsal room with instruments', 'work',
      indoor: true),
  ExpandedScene('建築模型工作室', 'architectural model workshop', 'work',
      indoor: true),
  ExpandedScene('植物研究實驗室', 'botanical research laboratory', 'work',
      indoor: true),
  ExpandedScene('舊校舍美術教室', 'art classroom in an old school building', 'work',
      indoor: true),
  ExpandedScene('地下檔案室', 'underground archive room', 'work', indoor: true),
  ExpandedScene('製錶師工作間', 'watchmaker workshop', 'work', indoor: true),
  // Indoor: historic and cultural places.
  ExpandedScene('古老劇院後台走廊', 'backstage corridor of an old theater', 'culture',
      indoor: true),
  ExpandedScene('修復中的博物館展廳', 'museum restoration gallery', 'culture',
      indoor: true),
  ExpandedScene('彩繪玻璃禮拜堂', 'chapel with stained glass windows', 'culture',
      indoor: true),
  ExpandedScene('古堡迴廊', 'castle interior cloister', 'culture', indoor: true),
  ExpandedScene('傳統茶室內部', 'interior of a traditional tea room', 'culture',
      indoor: true),
  ExpandedScene('古老鐘樓內部', 'interior of an old clock tower', 'culture',
      indoor: true),
  ExpandedScene('歷史宅邸音樂廳', 'music room in a historic mansion', 'culture',
      indoor: true),
  ExpandedScene('古典溫泉旅館大廳', 'lobby of a traditional hot spring inn', 'culture',
      indoor: true),
  ExpandedScene('古代石造圖書館', 'ancient stone library interior', 'culture',
      indoor: true),
  ExpandedScene('展示盔甲的古堡大廳', 'castle hall with armor displays', 'culture',
      indoor: true),
  // Indoor: fantasy and science fiction.
  ExpandedScene(
      '懸浮書本的魔法圖書室', 'magical library with floating books', 'fantasy_inside',
      indoor: true),
  ExpandedScene(
      '水晶照明的煉金工房', 'alchemist workshop lit by crystals', 'fantasy_inside',
      indoor: true),
  ExpandedScene(
      '星圖環繞的觀星塔內部', 'observatory tower with celestial charts', 'fantasy_inside',
      indoor: true),
  ExpandedScene(
      '飛船全景觀景艙', 'spaceship panoramic observation deck', 'fantasy_inside',
      indoor: true),
  ExpandedScene(
      '太空站植物培育艙', 'space station botanical greenhouse', 'fantasy_inside',
      indoor: true),
  ExpandedScene('蒸氣龐克機械工坊', 'steampunk mechanical workshop', 'fantasy_inside',
      indoor: true),
  ExpandedScene('發光符文大廳', 'hall of glowing runes', 'fantasy_inside',
      indoor: true),
  ExpandedScene('海底基地觀景室', 'underwater base observation room', 'fantasy_inside',
      indoor: true),
  ExpandedScene(
      '懸浮水晶王座廳', 'throne room with floating crystals', 'fantasy_inside',
      indoor: true),
  ExpandedScene(
      '未來城市高樓公寓', 'futuristic high-rise apartment interior', 'fantasy_inside',
      indoor: true),
  // Outdoor: woodland and mountains.
  ExpandedScene('青苔覆蓋的森林小徑', 'moss-covered woodland path', 'wilds',
      indoor: false),
  ExpandedScene('杉樹林中的木橋', 'wooden bridge in a cedar forest', 'wilds',
      indoor: false),
  ExpandedScene('雲霧繚繞的高山步道', 'misty mountain hiking trail', 'wilds',
      indoor: false),
  ExpandedScene('秋季楓林步道', 'autumn maple forest trail', 'wilds', indoor: false),
  ExpandedScene('落雪的松林空地', 'snowy pine forest clearing', 'wilds',
      indoor: false),
  ExpandedScene('竹林中的石階', 'stone steps through a bamboo grove', 'wilds',
      indoor: false),
  ExpandedScene('山崖上的觀景台', 'cliffside mountain overlook', 'wilds',
      indoor: false),
  ExpandedScene('長滿蕨類的林間溪谷', 'fern-filled forest ravine', 'wilds',
      indoor: false),
  ExpandedScene('山林中的吊橋', 'suspension bridge in the mountains', 'wilds',
      indoor: false),
  ExpandedScene('森林裡的露營營地', 'woodland campsite among trees', 'wilds',
      indoor: false),
  // Outdoor: water and coasts.
  ExpandedScene('潮間帶岩石海岸', 'rocky intertidal shore', 'water', indoor: false),
  ExpandedScene('湖畔木造碼頭', 'wooden dock by a lake', 'water', indoor: false),
  ExpandedScene('海岬上的燈塔步道', 'lighthouse trail on a headland', 'water',
      indoor: false),
  ExpandedScene('海邊白色峭壁', 'white coastal cliffs above the sea', 'water',
      indoor: false),
  ExpandedScene('樹蔭下的河畔步道', 'shaded riverside walking path', 'water',
      indoor: false),
  ExpandedScene('山間瀑布後方', 'behind a mountain waterfall', 'water',
      indoor: false),
  ExpandedScene('湖上的木造棧橋', 'wooden boardwalk over a lake', 'water',
      indoor: false),
  ExpandedScene('停滿小船的漁港', 'fishing harbor with small boats', 'water',
      indoor: false),
  ExpandedScene('海灘旁的沙丘', 'coastal sand dunes by the beach', 'water',
      indoor: false),
  ExpandedScene('山間溫泉溪流', 'mountain hot spring stream', 'water', indoor: false),
  // Outdoor: urban streets and transport.
  ExpandedScene('雨後的磚造巷弄', 'brick alley after rain', 'streets', indoor: false),
  ExpandedScene('街邊電車站', 'streetcar stop along a city street', 'streets',
      indoor: false),
  ExpandedScene('屋頂花園天台', 'rooftop terrace garden', 'streets', indoor: false),
  ExpandedScene('城市高架橋下', 'beneath an urban overpass', 'streets',
      indoor: false),
  ExpandedScene('河畔城市長廊', 'city waterfront promenade', 'streets',
      indoor: false),
  ExpandedScene('舊城區石板路', 'cobblestone lane in the old town', 'streets',
      indoor: false),
  ExpandedScene('廣場上的噴泉旁', 'beside a fountain in a city square', 'streets',
      indoor: false),
  ExpandedScene(
      '列車月台的露天候車處', 'open-air railway platform waiting area', 'streets',
      indoor: false),
  ExpandedScene('街角書報攤旁', 'beside a street-corner newsstand', 'streets',
      indoor: false),
  ExpandedScene('城市人行天橋', 'urban pedestrian overpass', 'streets',
      indoor: false),
  // Outdoor: countryside and gardens.
  ExpandedScene('薰衣草田小徑', 'path through a lavender field', 'countryside',
      indoor: false),
  ExpandedScene(
      '向日葵田的木柵欄旁', 'wooden fence beside a sunflower field', 'countryside',
      indoor: false),
  ExpandedScene('葡萄園山坡', 'hillside vineyard rows', 'countryside',
      indoor: false),
  ExpandedScene('果園裡的草地', 'grassy orchard clearing', 'countryside',
      indoor: false),
  ExpandedScene('玫瑰拱門花園', 'garden with a rose-covered arch', 'countryside',
      indoor: false),
  ExpandedScene('鄉村石牆小徑', 'country path beside a stone wall', 'countryside',
      indoor: false),
  ExpandedScene('稻田之間的田埂', 'narrow path between rice paddies', 'countryside',
      indoor: false),
  ExpandedScene(
      '鄉間溫室外的小庭院', 'courtyard outside a country greenhouse', 'countryside',
      indoor: false),
  ExpandedScene('野花遍布的山坡', 'hillside covered in wildflowers', 'countryside',
      indoor: false),
  ExpandedScene('鄉村風車旁', 'beside a countryside windmill', 'countryside',
      indoor: false),
  // Outdoor: fantasy and ruins.
  ExpandedScene('天空之城的石橋', 'stone bridge in a floating city', 'fantasy_outside',
      indoor: false),
  ExpandedScene(
      '漂浮群島之間的步道', 'walkway between floating islands', 'fantasy_outside',
      indoor: false),
  ExpandedScene('古代遺跡的長滿藤蔓石門', 'vine-covered stone gate of ancient ruins',
      'fantasy_outside',
      indoor: false),
  ExpandedScene('發光蘑菇森林', 'forest of glowing mushrooms', 'fantasy_outside',
      indoor: false),
  ExpandedScene(
      '水晶礦脈山谷', 'valley with exposed crystal formations', 'fantasy_outside',
      indoor: false),
  ExpandedScene(
      '月光下的遺跡庭院', 'ruined courtyard under moonlight', 'fantasy_outside',
      indoor: false),
  ExpandedScene(
      '古老神殿外的階梯', 'steps outside an ancient temple', 'fantasy_outside',
      indoor: false),
  ExpandedScene(
      '巨樹樹根間的小徑', 'path between the roots of a giant tree', 'fantasy_outside',
      indoor: false),
  ExpandedScene(
      '沙漠中的古老石柱', 'ancient stone pillars in the desert', 'fantasy_outside',
      indoor: false),
  ExpandedScene(
      '漂浮燈籠的奇幻庭園', 'fantasy garden with floating lanterns', 'fantasy_outside',
      indoor: false),
];

const sceneCategoryNames = <String, String>{
  'celestial': '神聖／天界 · Celestial',
  'home': '室內・居家生活 · Home',
  'commerce': '室內・餐飲商店 · Shops',
  'work': '室內・學習工作 · Work',
  'culture': '室內・歷史文化 · Culture',
  'fantasy_inside': '室內・奇幻科幻 · Fantasy',
  'indoor_other': '室內・其他 · Other indoor',
  'wilds': '戶外・自然山林 · Nature',
  'water': '戶外・水域海岸 · Water',
  'streets': '戶外・城市街道 · City',
  'countryside': '戶外・鄉村花園 · Countryside',
  'fantasy_outside': '戶外・奇幻遺跡 · Fantasy',
  'outdoor_other': '戶外・其他 · Other outdoor',
};

final _expandedSceneCategories = <String, String>{
  for (final scene in expandedScenes) scene.id: scene.category,
};

/// Older scene tags keep their stored IDs and are classified only for display.
String sceneCategoryFor(String id, String english, {required bool indoor}) {
  final added = _expandedSceneCategories[id];
  if (added != null) return added;
  final text = english.toLowerCase();
  bool contains(String pattern) => RegExp(pattern).hasMatch(text);
  if (indoor) {
    if (contains(
        r'\b(cafe|restaurant|shop|store|mall|bakery|market|tea house|arcade|bar)\b'))
      return 'commerce';
    if (contains(
        r'\b(school|classroom|office|laboratory|workshop|studio|library|computer|hospital|gym|dojo|training|pool|rink|arena|hall|university)\b'))
      return 'work';
    if (contains(
        r'\b(museum|theater|theatre|temple|shrine|castle|palace|ballroom|planetarium|concert|tatami|ryokan|traditional)\b'))
      return 'culture';
    if (contains(
        r'\b(bedroom|bathroom|living room|kitchen|apartment|dormitory|hotel|home|house|closet|laundry|room|corridor|hallway)\b'))
      return 'home';
    return 'indoor_other';
  }
  if (contains(
      r'\b(beach|sea|ocean|coast|shore|river|lake|waterfall|harbor|harbour|port|island|pool|water)\b'))
    return 'water';
  if (contains(
      r'\b(forest|woodland|mountain|cliff|cave|valley|jungle|snow|desert|rock|bamboo|trail|woods)\b'))
    return 'wilds';
  if (contains(
      r'\b(garden|field|farm|countryside|orchard|park|village|flower|blossom|meadow)\b'))
    return 'countryside';
  if (contains(
      r'\b(ruins|ruin|magic|magical|fantasy|floating|temple|castle|shrine|palace)\b'))
    return 'fantasy_outside';
  if (contains(
      r'\b(city|street|alley|road|rooftop|urban|station|bridge|building|town|plaza|square|sidewalk|train|school)\b'))
    return 'streets';
  return 'outdoor_other';
}
