/// Local, opt-in suggestions. Values are English lookup keys, never free
/// text to append to the prompt. Missing or hidden tags are skipped by the UI.
const _rules = <(String, List<String>, List<String>)>[
  (
    '拍照',
    ['camera', 'photo', 'selfie', 'mirror'],
    ['taking picture', 'mirror selfie', 'lens flare', 'bokeh']
  ),
  (
    '節慶',
    ['festival', 'fireworks', 'yukata', 'christmas'],
    ['fireworks', 'string lights', 'bokeh', 'taking picture']
  ),
  (
    '雨天',
    ['rain', 'rainy', 'umbrella', 'wet'],
    ['water drop', 'refraction', 'bokeh']
  ),
  (
    '都市夜景',
    ['neon', 'city', 'street'],
    ['neon lights', 'light trail', 'lens flare']
  ),
  (
    '舞台',
    ['idol', 'concert', 'singing', 'stage'],
    ['stage lights', 'diffraction spikes', 'lens flare']
  ),
  (
    '貓系',
    [
      'catgirl',
      'cat ears',
      'cat tail',
      'cat paw',
      'paw pose',
      'cat-shaped pupils'
    ],
    [
      'single paw pose',
      'paw-shaped pupils',
      'hugging own tail',
      'paw print background'
    ]
  ),
  (
    '兔系',
    ['rabbit', 'bunny'],
    ['rabbit-shaped pupils', 'rabbit background', 'tehepero']
  ),
  (
    '水邊',
    ['water', 'pool', 'ocean', 'sea', 'beach', 'swimsuit', 'underwater'],
    ['caustics', 'refraction', 'eye reflection', 'sidelighting']
  ),
  (
    '星夜',
    ['night', 'moon', 'stars', 'starry', 'evening'],
    [
      'meteor shower',
      'milky way',
      'moonbeam',
      'dappled moonlight',
      'starry sky background',
      'crescent-shaped pupils'
    ]
  ),
  (
    '室內',
    ['window', 'bedroom', 'classroom', 'library', 'indoors', 'cafe'],
    ['window shadow', 'sidelighting', 'eye reflection']
  ),
  (
    '花園',
    ['flower', 'garden', 'forest', 'park', 'outdoors', 'sakura'],
    [
      'smelling flower',
      'sunbeam',
      'tree shade',
      'flower-shaped pupils',
      'floral background',
      'butterfly-shaped pupils'
    ]
  ),
  (
    '甜美',
    ['smile', 'blush', 'heart', 'pink', 'ribbon', 'frill', 'cute'],
    ['heart in mouth', 'tehepero', 'heart background', 'bow background']
  ),
  (
    '冬日',
    ['snow', 'winter', 'ice', 'scarf'],
    ['snowflake background', 'snowflake pupils', 'refraction']
  ),
  (
    '夢幻光影',
    ['angel', 'halo', 'fantasy', 'magic', 'wings', 'glowing'],
    [
      'sparkle background',
      'moonbeam',
      'subsurface scattering',
      'eye reflection'
    ]
  ),
  (
    '服裝細節',
    ['dress', 'skirt', 'lace', 'gown', 'kimono'],
    ['lace background', 'sidelighting', 'bow background']
  ),
  (
    '動態',
    ['running', 'jumping', 'flying', 'dancing'],
    ['floating hair', 'sunburst background', 'sidelighting']
  ),
  (
    '特寫',
    ['close-up', 'portrait', 'upper body', 'face'],
    ['eye reflection', 'sidelighting', 'head tilt', 'looking at viewer']
  ),
];

Map<String, String> smartPairings(Iterable<String> selected,
    {required int people}) {
  final phrases = selected.map((s) => s.toLowerCase().trim()).toSet();
  final words = ' ${phrases.join(" , ").replaceAll(RegExp(r"[^a-z-]+"), " ")} ';
  final result = <String, String>{};
  void suggest(String reason, List<String> tags) {
    for (final tag in tags) {
      if (!phrases.contains(tag)) result.putIfAbsent(tag, () => reason);
    }
  }

  for (final (topic, triggers, tags) in _rules) {
    if (triggers.any((trigger) => words.contains(' $trigger '))) {
      suggest(topic, tags);
    }
  }
  if (people > 1) {
    if (RegExp(r'\b(rain|rainy|umbrella)\b').hasMatch(words)) {
      suggest('雨天互動', ['shared umbrella']);
    }
    if (people == 3) suggest('三人互動', ['heart hands trio']);
    suggest('多人互動', [
      'surprise hug',
      "adjusting another's hair",
      'bunny ears prank',
      "head on another's shoulder",
      'sharing food',
      'facing another'
    ]);
  }
  if (result.isEmpty) {
    suggest('起步建議', [
      'smile',
      'looking at viewer',
      'head tilt',
      'sidelighting',
      'eye reflection',
      'sparkle background'
    ]);
  }
  return result;
}
