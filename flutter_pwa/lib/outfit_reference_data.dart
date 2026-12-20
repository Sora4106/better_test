/// Built-in outfit references for users who want a complete, reusable starting
/// point instead of designing every garment dimension from scratch.
///
/// Garment nouns and the most important construction words intentionally use
/// the same English forms as the existing Danbooru-oriented clothing catalog.
/// Colors, materials and styling words remain separate here so the app can
/// resolve them back to ordinary selectable tags and compose one prompt phrase
/// per garment.
class OutfitPiecePresetData {
  const OutfitPiecePresetData({
    required this.scope,
    required this.garment,
    this.mainColor,
    this.secondaryColor,
    this.detailColor,
    this.cut,
    this.fit,
    this.length,
    this.styles = const <String>[],
    this.materials = const <String>[],
    this.details = const <String>[],
    this.patterns = const <String>[],
  });

  final String scope;
  final String garment;
  final String? mainColor;
  final String? secondaryColor;
  final String? detailColor;
  final String? cut;
  final String? fit;
  final String? length;
  final List<String> styles;
  final List<String> materials;
  final List<String> details;
  final List<String> patterns;
}

/// A complete phrase that accompanies a reference outfit without being exposed
/// as an ordinary, reusable character trait.  This is used for class-specific
/// identity, official-design, and canonical-head-description blocks whose
/// wording must stay together with the outfit that introduced them.
class OutfitReferenceContextPhraseData {
  const OutfitReferenceContextPhraseData({
    required this.id,
    required this.group,
    required this.zh,
    required this.en,
  });

  final String id;
  final String group;
  final String zh;
  final String en;
}

/// One ordered fragment of a unified outfit phrase.  Multiple fragments can
/// share the same [id]; they are then controlled by the same visible toggle
/// while still retaining their original prompt order when rendered.
///
/// This is used by class outfits whose canonical look is best applied as one
/// phrase, but whose coat, lower body, footwear, or accessories may still need
/// to be temporarily omitted by the user.
class OutfitUnifiedPhraseSectionData {
  const OutfitUnifiedPhraseSectionData({
    required this.id,
    required this.zh,
    required this.en,
  });

  /// Stable logical section key, such as `upper` or `footwear`.
  final String id;

  /// Short label shown on the outfit card.
  final String zh;

  /// Ordered prompt fragment emitted when this section is enabled.
  final String en;
}

/// A mutually exclusive visual variant for a complete outfit phrase.
///
/// Unlike ordinary colour tags, a variant replaces the full prompt fragment so
/// a preset can keep tightly related items (hood, mittens, shorts, socks and
/// slippers) in one coherent palette instead of combining two colourways.
class OutfitReferenceVariantData {
  const OutfitReferenceVariantData({
    required this.id,
    required this.name,
    required this.palette,
    required this.description,
    required this.en,
  });

  /// Stable identifier within the owning outfit preset.
  final String id;

  /// Short Chinese label displayed as a selectable chip on the outfit card.
  final String name;

  /// Human-readable palette summary.
  final String palette;

  /// Short explanation displayed when this colourway is selected.
  final String description;

  /// Complete replacement prompt phrase for the colourway.
  final String en;
}

class OutfitReferencePresetData {
  const OutfitReferencePresetData({
    required this.id,
    required this.category,
    required this.name,
    required this.palette,
    required this.description,
    required this.pieces,
    this.mainStyle,
    this.subStyle,
    this.mood,
    this.occasion,
    this.featureTags = const <String>[],
    this.contextPhrases = const <OutfitReferenceContextPhraseData>[],
    this.legacyFeatureTagsForMigration = const <String>[],
    this.detailTags = const <String>[],
    this.detailTagIds = const <String>[],
    this.unifiedPhraseZh,
    this.unifiedPhraseEn,
    this.unifiedPhraseSections = const <OutfitUnifiedPhraseSectionData>[],
    this.variants = const <OutfitReferenceVariantData>[],
    this.equipmentTagIds = const <String>[],
    this.ownerCharacterTags = const <String>[],
    this.ownerCharacterLabel = '',
    this.recommendedPrompt,
    this.optionalNegativeTags = const <String>[],
  });

  final String id;
  final String category;
  final String name;
  final String palette;
  final String description;
  final List<OutfitPiecePresetData> pieces;
  final String? mainStyle;
  final String? subStyle;
  final String? mood;
  final String? occasion;

  /// Optional non-clothing traits that belong to the complete look, such as
  /// coloured animal ears or a tail. They remain editable after applying.
  final List<String> featureTags;

  /// Complete class/canonical-character phrase blocks that are selected with
  /// this reference only. They are deliberately separate from [featureTags]
  /// so a job-specific hairstyle or facial profile cannot leak into another
  /// job for the same character.
  final List<OutfitReferenceContextPhraseData> contextPhrases;

  /// Obsolete ordinary feature tags previously applied by this reference.
  /// Runtime restore uses this only to replace old saved selections with
  /// [contextPhrases]; new references never emit these separately.
  final List<String> legacyFeatureTagsForMigration;

  /// Optional outfit-specific descriptions. These are kept in the clothing
  /// block of a template (rather than becoming general positive tags), which
  /// is useful for class outfits with signature coats, ornaments, or trims.
  final List<String> detailTags;

  /// Optional raw [CatalogTagData.id] values for outfit details. Runtime picker
  /// IDs are namespaced separately, so consumers must resolve these as catalog
  /// IDs rather than treating them as a rendered [TagItem.id]. Use this when a
  /// visual phrase is intentionally shared by more than one reference, so
  /// applying a template never resolves the phrase to another outfit's tag by
  /// accident.
  final List<String> detailTagIds;

  /// A complete outfit phrase that is emitted as one clothing block.  It is
  /// useful for canonical character outfits whose silhouette should remain
  /// intact instead of being rebuilt from individually editable garments.
  /// When present, [pieces] is intentionally empty and the app only exposes
  /// full-body wear / exposure controls for the selected outfit.
  final String? unifiedPhraseZh;
  final String? unifiedPhraseEn;

  /// Optional ordered, independently hideable portions of [unifiedPhraseEn].
  /// If omitted, the canonical phrase keeps its original all-or-nothing
  /// behaviour.  Repeated section IDs intentionally form one UI control.
  final List<OutfitUnifiedPhraseSectionData> unifiedPhraseSections;

  /// Optional full-phrase colourways for a unified outfit.  Exactly one of
  /// these or the original unified phrase can be active for a person.
  final List<OutfitReferenceVariantData> variants;

  /// Optional equipment shown beside this outfit reference.  These store raw
  /// [CatalogTagData.id] values and are deliberately not applied by default,
  /// so a user can choose between the outfit alone and the outfit with its
  /// associated weapon or equipment.
  final List<String> equipmentTagIds;

  /// Source character tags used for attribution and deciding whether to apply
  /// the original character's optional appearance. Every person may use the
  /// outfit itself; an empty list means it has no specific source character.
  final List<String> ownerCharacterTags;

  /// A short Chinese name used when explaining a character-specific preset.
  final String ownerCharacterLabel;

  /// A complete copy-ready prompt reference supplied by a canonical source
  /// profile. The normal builder still emits only selected tags; this remains
  /// available for validation and preview without flattening the selection.
  final String? recommendedPrompt;

  /// Non-forced guardrails for visual problems common to this specific
  /// reference. They are stored with the profile and never auto-added.
  final List<String> optionalNegativeTags;

  /// Existing 25ji Kanade references were grouped before character ownership
  /// metadata existed. Keep that category compatible while treating it as the
  /// character-specific collection it has always represented.
  List<String> get requiredCharacterTags {
    if (ownerCharacterTags.isNotEmpty) return ownerCharacterTags;
    return category == '25時・奏'
        ? const <String>['yoisaki_kanade']
        : const <String>[];
  }

  String get requiredCharacterLabel {
    if (ownerCharacterLabel.isNotEmpty) return ownerCharacterLabel;
    return category == '25時・奏' ? '宵崎奏' : '';
  }

  bool get isCharacterSpecific => requiredCharacterTags.isNotEmpty;

  bool get usesUnifiedPhrase =>
      unifiedPhraseEn != null && unifiedPhraseEn!.trim().isNotEmpty;

  String get combinationId => 'builtin_outfit_reference_$id';
}

const outfitReferencePresets = <OutfitReferencePresetData>[
  OutfitReferencePresetData(
    id: 'gift_ribbon_full_body_outfit',
    category: '甜美／浪漫',
    name: '禮物綁帶・全身緞帶服裝 · Full-body Gift Ribbon Outfit',
    palette: '紅色',
    description: '禮物緞帶由頭飾、上身、手臂、腰間延伸至下身與雙腳，各部位可分別隱藏。',
    pieces: [],
    unifiedPhraseZh: '禮物綁帶・全身緞帶服裝',
    unifiedPhraseEn: 'gift ribbon outfit, gift-wrapped clothing, red satin ribbon hair bow, red ribbon headpiece, red satin ribbons crossing over the torso, red ribbon-wrapped bodice, red satin ribbons wrapped around the arms, red ribbon ties at the wrists, red ribbon waist sash, large red gift bow at the waist, red ribbon wrapping around the hips, overlapping red satin ribbons at the hips, red satin ribbons wrapped around the legs, red ribbon ties at the ankles, red satin ribbons wrapped around the feet, red ribbon ties at the feet',
    unifiedPhraseSections: [
      OutfitUnifiedPhraseSectionData(id: 'silhouette', zh: '禮物綁帶整體風格', en: 'gift ribbon outfit, gift-wrapped clothing'),
      OutfitUnifiedPhraseSectionData(id: 'headwear', zh: '禮物緞帶頭飾', en: 'red satin ribbon hair bow, red ribbon headpiece'),
      OutfitUnifiedPhraseSectionData(id: 'upper', zh: '上身禮物綁帶', en: 'red satin ribbons crossing over the torso, red ribbon-wrapped bodice'),
      OutfitUnifiedPhraseSectionData(id: 'sleeves', zh: '手臂禮物綁帶', en: 'red satin ribbons wrapped around the arms, red ribbon ties at the wrists'),
      OutfitUnifiedPhraseSectionData(id: 'waist', zh: '腰間緞帶與禮物蝴蝶結', en: 'red ribbon waist sash, large red gift bow at the waist'),
      OutfitUnifiedPhraseSectionData(id: 'lower', zh: '下身禮物綁帶', en: 'red ribbon wrapping around the hips, overlapping red satin ribbons at the hips'),
      OutfitUnifiedPhraseSectionData(id: 'legwear', zh: '腿部禮物綁帶', en: 'red satin ribbons wrapped around the legs, red ribbon ties at the ankles'),
      OutfitUnifiedPhraseSectionData(id: 'footwear', zh: '腳部禮物綁帶', en: 'red satin ribbons wrapped around the feet, red ribbon ties at the feet'),
    ],
  ),
  OutfitReferencePresetData(
    id: 'date_a_live_kotori_elohim_gibor',
    category: '約會大作戰・角色服裝',
    name: '五河琴里・神威靈裝五番 · Kotori Astral Dress',
    palette: '白、深紅、黑、金與淡粉',
    description: '白與深紅的和風靈裝，含寬大振袖、黑色腰帶、頭飾與紅色鞋履。',
    pieces: [],
    ownerCharacterTags: ['itsuka kotori'],
    ownerCharacterLabel: '五河琴里',
    unifiedPhraseZh: '五河琴里・神威靈裝五番',
    unifiedPhraseEn: 'kotori itsuka astral dress, date a live, elohim gibor, official spirit outfit, white Japanese-inspired spirit dress, white and deep crimson red color scheme, black decorative accents, traditional fantasy ceremonial outfit, white off-shoulder upper garment, exposed shoulders, wide open neckline, white overlapping fabric across chest, delicate black and red edging along neckline, simple fitted white upper bodice, smooth white fabric across chest, minimal chest decorations, extremely wide white furisode sleeves, oversized flowing sleeves, enormous hanging sleeve panels, dramatic loose sleeves, extended white fabric flowing from both arms, deep crimson red inner sleeve lining, black and red sleeve edging, soft layered fabric, wide open sleeve ends, wide black obi-style waist sash, deep crimson red waist wrap, black fabric crossing around waist, large black ribbon-like sash panels hanging down from waist, two large flat circular black ornaments hanging symmetrically from front waist, thick golden concentric ring patterns on both circular ornaments, red decorative fabric beneath waist ornaments, long black and red hanging waist ribbons, white flowing layered lower garment, open-front white kimono skirt, two large separated white front skirt panels, visible legs between front skirt panels, long white fabric extending outward from waist, wide flowing side panels, deep crimson red inner fabric layers, soft pale pink underside, dramatic billowing white skirt panels, irregular pointed fabric ends, golden decorative details near fabric edges, long flowing ceremonial fabric, large black hair ribbon bows on both sides of head, oversized black ribbon loops, long black ribbon tails, two smooth curved white horn-shaped hair ornaments, solid ivory white horn decorations, black and white contrasting head accessories, white decorative ankle wraps, white feather-like ankle ornaments, red traditional Japanese inspired footwear, red sandal straps, red and white footwear, detailed layered fabric, elaborate official costume design, flowing ceremonial garment',
    unifiedPhraseSections: [
      OutfitUnifiedPhraseSectionData(id: 'silhouette', zh: '靈裝整體風格', en: 'kotori itsuka astral dress, date a live, elohim gibor, official spirit outfit, white Japanese-inspired spirit dress, white and deep crimson red color scheme, black decorative accents, traditional fantasy ceremonial outfit'),
      OutfitUnifiedPhraseSectionData(id: 'upper', zh: '露肩白色上衣', en: 'white off-shoulder upper garment, exposed shoulders, wide open neckline, white overlapping fabric across chest, delicate black and red edging along neckline, simple fitted white upper bodice, smooth white fabric across chest, minimal chest decorations'),
      OutfitUnifiedPhraseSectionData(id: 'sleeves', zh: '白色寬振袖', en: 'extremely wide white furisode sleeves, oversized flowing sleeves, enormous hanging sleeve panels, dramatic loose sleeves, extended white fabric flowing from both arms, deep crimson red inner sleeve lining, black and red sleeve edging, soft layered fabric, wide open sleeve ends'),
      OutfitUnifiedPhraseSectionData(id: 'waist', zh: '黑紅腰帶與金環腰飾', en: 'wide black obi-style waist sash, deep crimson red waist wrap, black fabric crossing around waist, large black ribbon-like sash panels hanging down from waist, two large flat circular black ornaments hanging symmetrically from front waist, thick golden concentric ring patterns on both circular ornaments, red decorative fabric beneath waist ornaments, long black and red hanging waist ribbons'),
      OutfitUnifiedPhraseSectionData(id: 'lower', zh: '層疊白色和服裙', en: 'white flowing layered lower garment, open-front white kimono skirt, two large separated white front skirt panels, visible legs between front skirt panels, long white fabric extending outward from waist, wide flowing side panels, deep crimson red inner fabric layers, soft pale pink underside, dramatic billowing white skirt panels, irregular pointed fabric ends, golden decorative details near fabric edges, long flowing ceremonial fabric'),
      OutfitUnifiedPhraseSectionData(id: 'headwear', zh: '黑蝴蝶結與白色角形頭飾', en: 'large black hair ribbon bows on both sides of head, oversized black ribbon loops, long black ribbon tails, two smooth curved white horn-shaped hair ornaments, solid ivory white horn decorations, black and white contrasting head accessories'),
      OutfitUnifiedPhraseSectionData(id: 'legwear', zh: '白色腳踝綁帶與羽飾', en: 'white decorative ankle wraps, white feather-like ankle ornaments'),
      OutfitUnifiedPhraseSectionData(id: 'footwear', zh: '紅白和風鞋履', en: 'red traditional Japanese inspired footwear, red sandal straps, red and white footwear'),
      OutfitUnifiedPhraseSectionData(id: 'silhouette', zh: '靈裝整體風格', en: 'detailed layered fabric, elaborate official costume design, flowing ceremonial garment'),
    ],
  ),
  OutfitReferencePresetData(
    id: 'date_a_live_yoshino_hermit',
    category: '約會大作戰・角色服裝',
    name: '四糸乃・隱居者兔耳靈裝 · Yoshino Hermit Astral Dress',
    palette: '綠、白、米色、粉紅與金',
    description: '寬鬆兔耳帽外套、層疊內裙與綠靴；四糸奈手偶可另外選用。',
    pieces: [],
    ownerCharacterTags: ['yoshino (date a live)'],
    ownerCharacterLabel: '四糸乃',
    equipmentTagIds: ['object_yoshinon_puppet'],
    unifiedPhraseZh: '四糸乃・綠色兔耳靈裝',
    unifiedPhraseEn: 'rabbit-themed fantasy outfit, classic hermit astral dress, oversized green hooded coat, green and white color scheme, soft beige and pastel pink accents, large green rabbit-ear hood, oversized hood covering upper head, two long floppy rabbit ears attached to hood, soft beige inner rabbit ears, decorative pink circular patches near rabbit ear tips, pink cross-shaped stitching on ear patches, decorative stitching along rabbit ears, cream zigzag patterned hood border, white frilled lining around hood opening, layered cream fabric trim, long oversized green coat, loose-fitting green outer coat, wide long sleeves, large bell-shaped sleeves, gathered upper sleeves, cream geometric embroidery along sleeve cuffs, decorative brown ribbon lacing on upper sleeves, scalloped white frills beneath sleeve cuffs, large golden front buttons, vertical front button arrangement, open-front coat, green coat panels falling along sides of dress, decorative side pockets, pink circular ornaments on pockets, cream geometric border patterns along coat hem, white pointed lace trim beneath coat edges, symmetrical coat design, white frilled inner dress, pale icy blue and white dress fabric, layered white ruffled dress, soft gathered dress front, decorative vertical white frills, delicate lace details, white scalloped fabric layers, softly flared knee-length skirt, tiered skirt ruffles, delicate wavy skirt hem, flowing layered skirt folds, pastel pink ribbon lacing at upper chest, crossed pink ribbon decoration, pink satin ribbon bow at neckline, round golden ornament at center of neckline, decorative pink ribbon details, white hanging hood cords with decorative ends, green knee-high boots, soft green boot fabric, wide decorative boot cuffs, cream white boot trim, pink ribbon bows near boot tops, decorative green boot lacing, small golden ornaments attached to boot ribbons, rounded boot toes, comfortable flat boot soles, fluffy white rabbit-tail decoration attached to back of coat, pink ribbon bow on rabbit tail, rabbit-themed hooded clothing, charming fantasy coat design, detailed fabric folds',
    unifiedPhraseSections: [
      OutfitUnifiedPhraseSectionData(id: 'outerwear', zh: '兔耳靈裝外套', en: 'rabbit-themed fantasy outfit, classic hermit astral dress'),
      OutfitUnifiedPhraseSectionData(id: 'headwear', zh: '兔耳帽兜', en: 'oversized green hooded coat'),
      OutfitUnifiedPhraseSectionData(id: 'outerwear', zh: '兔耳靈裝外套', en: 'green and white color scheme, soft beige and pastel pink accents'),
      OutfitUnifiedPhraseSectionData(id: 'headwear', zh: '兔耳帽兜', en: 'large green rabbit-ear hood, oversized hood covering upper head, two long floppy rabbit ears attached to hood, soft beige inner rabbit ears, decorative pink circular patches near rabbit ear tips, pink cross-shaped stitching on ear patches, decorative stitching along rabbit ears, cream zigzag patterned hood border, white frilled lining around hood opening, layered cream fabric trim'),
      OutfitUnifiedPhraseSectionData(id: 'outerwear', zh: '兔耳靈裝外套', en: 'long oversized green coat, loose-fitting green outer coat'),
      OutfitUnifiedPhraseSectionData(id: 'sleeves', zh: '寬袖與袖口', en: 'wide long sleeves, large bell-shaped sleeves, gathered upper sleeves, cream geometric embroidery along sleeve cuffs, decorative brown ribbon lacing on upper sleeves, scalloped white frills beneath sleeve cuffs'),
      OutfitUnifiedPhraseSectionData(id: 'outerwear', zh: '兔耳靈裝外套', en: 'large golden front buttons, vertical front button arrangement, open-front coat, green coat panels falling along sides of dress, decorative side pockets, pink circular ornaments on pockets, cream geometric border patterns along coat hem, white pointed lace trim beneath coat edges, symmetrical coat design'),
      OutfitUnifiedPhraseSectionData(id: 'lower', zh: '白色荷葉內裙', en: 'white frilled inner dress, pale icy blue and white dress fabric, layered white ruffled dress, soft gathered dress front, decorative vertical white frills, delicate lace details, white scalloped fabric layers, softly flared knee-length skirt, tiered skirt ruffles, delicate wavy skirt hem, flowing layered skirt folds'),
      OutfitUnifiedPhraseSectionData(id: 'accessory', zh: '粉色緞帶與裝飾', en: 'pastel pink ribbon lacing at upper chest, crossed pink ribbon decoration, pink satin ribbon bow at neckline, round golden ornament at center of neckline, decorative pink ribbon details'),
      OutfitUnifiedPhraseSectionData(id: 'headwear', zh: '兔耳帽兜', en: 'white hanging hood cords with decorative ends'),
      OutfitUnifiedPhraseSectionData(id: 'footwear', zh: '綠色長靴', en: 'green knee-high boots, soft green boot fabric, wide decorative boot cuffs, cream white boot trim, pink ribbon bows near boot tops, decorative green boot lacing, small golden ornaments attached to boot ribbons, rounded boot toes, comfortable flat boot soles'),
      OutfitUnifiedPhraseSectionData(id: 'accessory', zh: '粉色緞帶與裝飾', en: 'fluffy white rabbit-tail decoration attached to back of coat, pink ribbon bow on rabbit tail'),
      OutfitUnifiedPhraseSectionData(id: 'headwear', zh: '兔耳帽兜', en: 'rabbit-themed hooded clothing'),
      OutfitUnifiedPhraseSectionData(id: 'outerwear', zh: '兔耳靈裝外套', en: 'charming fantasy coat design, detailed fabric folds'),
    ],
  ),
  OutfitReferencePresetData(
    id: 'white_gold_cleric_blue_ribbon',
    category: '幻想／神官',
    name: '白金藍緞帶神官服 · White and Gold Cleric',
    palette: '白色 × 金色 × 藍色',
    description: '白色長袍與及膝白裙，搭配喇叭長袖、金邊、藍色頸帶與白鞋。',
    pieces: [],
    unifiedPhraseZh: '白金藍緞帶神官服',
    unifiedPhraseEn: 'white robe, cleric, long sleeves, bell sleeves, gold trim, blue ribbon, neck ribbon, gold clasp, white skirt, knee-length skirt, white shoes',
    unifiedPhraseSections: [
      OutfitUnifiedPhraseSectionData(id: 'upper', zh: '白色長袍', en: 'white robe, cleric'),
      OutfitUnifiedPhraseSectionData(id: 'sleeves', zh: '喇叭長袖', en: 'long sleeves, bell sleeves'),
      OutfitUnifiedPhraseSectionData(id: 'upper', zh: '白色長袍', en: 'gold trim'),
      OutfitUnifiedPhraseSectionData(id: 'accessory', zh: '藍色頸帶與金扣', en: 'blue ribbon, neck ribbon, gold clasp'),
      OutfitUnifiedPhraseSectionData(id: 'lower', zh: '及膝白裙', en: 'white skirt, knee-length skirt'),
      OutfitUnifiedPhraseSectionData(id: 'footwear', zh: '白鞋', en: 'white shoes'),
    ],
  ),
  OutfitReferencePresetData(
    id: 'eastern_fantasy_festival_red_white',
    category: '幻想／東方',
    name: '紅白東方幻想祭典服 · Red and White Festival',
    palette: '白色 × 深紅 × 金色',
    description: '白色和風上衣搭配寬袖、紅色腰帶與層疊紅白裙，配有花飾、白襪和紅帶涼鞋。',
    pieces: [],
    unifiedPhraseZh: '紅白東方幻想祭典服',
    unifiedPhraseEn: 'eastern fantasy outfit, red and white fantasy dress, festival-inspired costume, white kimono-style top, wide detached sleeves, red trim, gold embroidery, deep red waist sash, large decorative bow, gold waist ornament, layered red skirt, white inner skirt, asymmetrical hem, floral ornaments, red flower hair accessory, gold hair decoration, white stockings, red ribbon sandals, traditional-inspired shoes',
    unifiedPhraseSections: [
      OutfitUnifiedPhraseSectionData(id: 'silhouette', zh: '整體風格', en: 'eastern fantasy outfit, festival-inspired costume'),
      OutfitUnifiedPhraseSectionData(id: 'upper', zh: '和風上衣', en: 'red and white fantasy dress, white kimono-style top, red trim, gold embroidery'),
      OutfitUnifiedPhraseSectionData(id: 'sleeves', zh: '寬袖', en: 'wide detached sleeves'),
      OutfitUnifiedPhraseSectionData(id: 'waist', zh: '腰帶與腰飾', en: 'deep red waist sash, large decorative bow, gold waist ornament'),
      OutfitUnifiedPhraseSectionData(id: 'lower', zh: '紅白層疊裙', en: 'layered red skirt, white inner skirt, asymmetrical hem'),
      OutfitUnifiedPhraseSectionData(id: 'headwear', zh: '花朵與頭飾', en: 'floral ornaments, red flower hair accessory, gold hair decoration'),
      OutfitUnifiedPhraseSectionData(id: 'legwear', zh: '白色長襪', en: 'white stockings'),
      OutfitUnifiedPhraseSectionData(id: 'footwear', zh: '紅帶涼鞋', en: 'red ribbon sandals, traditional-inspired shoes'),
    ],
  ),
  // 日常／正式 -------------------------------------------------------------
  OutfitReferencePresetData(
    id: 'romantic_summer_sundress',
    category: '日常／正式',
    name: '粉白蕾絲夏日洋裝',
    palette: '淺粉紅 × 白色',
    description: '輕盈棉質背心裙，以白色蕾絲和小花圖案增加清爽甜美感。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'onepiece',
        garment: 'sundress',
        mainColor: 'light pink',
        secondaryColor: 'white',
        fit: 'fitted',
        length: 'above knee',
        materials: ['cotton'],
        details: ['lace trim', 'bow'],
        patterns: ['floral print'],
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'sandals',
        mainColor: 'white',
        secondaryColor: 'light pink',
      ),
    ],
    mainStyle: 'feminine',
    subStyle: 'romantic feminine style',
    mood: 'romantic mood',
    occasion: 'date outfit',
  ),
  OutfitReferencePresetData(
    id: 'navy_academy_uniform',
    category: '日常／正式',
    name: '海軍藍白正式外套套裝',
    palette: '海軍藍 × 白色',
    description: '端正的西裝外套套裝，以白色滾邊、百褶與緞帶形成清楚層次。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'costume',
        garment: 'formal blazer outfit',
        mainColor: 'navy',
        secondaryColor: 'white',
        materials: ['cotton'],
        details: ['pleats', 'ribbon', 'piping'],
        patterns: ['solid color'],
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'loafers',
        mainColor: 'brown',
        secondaryColor: 'navy',
      ),
    ],
    mainStyle: 'preppy',
    subStyle: 'classic elegant style',
    mood: 'innocent mood',
    occasion: 'daytime formal outfit',
  ),
  OutfitReferencePresetData(
    id: 'cream_cafe_knit',
    category: '日常／正式',
    name: '奶油咖啡針織套裝',
    palette: '奶油色 × 咖啡色 × 米色',
    description: '溫暖針織上衣搭配及膝 A 字裙，適合咖啡廳或秋季日常場景。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'top',
        garment: 'knit top',
        mainColor: 'cream',
        secondaryColor: 'coffee',
        fit: 'regular fit',
        length: 'waist length',
        materials: ['knit'],
        details: ['buttons'],
        patterns: ['solid color'],
      ),
      OutfitPiecePresetData(
        scope: 'skirt',
        garment: 'a-line skirt',
        mainColor: 'beige',
        secondaryColor: 'coffee',
        cut: 'natural waist',
        fit: 'regular fit',
        length: 'knee length',
        materials: ['wool'],
        details: ['pleats'],
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'loafers',
        mainColor: 'brown',
        secondaryColor: 'cream',
      ),
    ],
    mainStyle: 'casual',
    subStyle: 'smart casual style',
    mood: 'sweet mood',
    occasion: 'cafe outfit',
  ),
  OutfitReferencePresetData(
    id: 'sky_blue_pleated_school',
    category: '日常／正式',
    name: '白天藍清爽百褶穿搭',
    palette: '白色 × 天藍色',
    description: '白色女式襯衫搭天藍百褶裙，配短襪與瑪莉珍鞋，乾淨明亮。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'top',
        garment: 'blouse',
        mainColor: 'white',
        secondaryColor: 'sky blue',
        cut: 'short sleeves',
        fit: 'fitted',
        length: 'waist length',
        materials: ['cotton'],
        details: ['bow'],
      ),
      OutfitPiecePresetData(
        scope: 'skirt',
        garment: 'pleated skirt',
        mainColor: 'sky blue',
        secondaryColor: 'white',
        cut: 'high-waisted',
        length: 'above knee',
        materials: ['cotton'],
        details: ['pleats'],
      ),
      OutfitPiecePresetData(
        scope: 'socks',
        garment: 'socks',
        mainColor: 'white',
        secondaryColor: 'sky blue',
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'mary janes',
        mainColor: 'white',
        secondaryColor: 'sky blue',
      ),
    ],
    mainStyle: 'charming',
    subStyle: 'sweet feminine style',
    mood: 'innocent mood',
    occasion: 'daytime formal outfit',
  ),
  OutfitReferencePresetData(
    id: 'sage_shirt_dress',
    category: '日常／正式',
    name: '鼠尾草綠襯衫裙',
    palette: '鼠尾草綠 × 奶油色',
    description: '自然色調的及膝襯衫裙，以腰帶與鈕扣維持俐落輪廓。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'onepiece',
        garment: 'shirt dress',
        mainColor: 'sage green',
        secondaryColor: 'cream',
        fit: 'regular fit',
        length: 'knee length',
        materials: ['linen'],
        details: ['belt', 'buttons'],
        patterns: ['solid color'],
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'flats',
        mainColor: 'cream',
        secondaryColor: 'sage green',
      ),
    ],
    mainStyle: 'minimalist',
    subStyle: 'relaxed casual style',
    mood: 'elegant mood',
    occasion: 'daily outfit',
  ),
  OutfitReferencePresetData(
    id: 'charcoal_office',
    category: '日常／正式',
    name: '象牙白炭灰辦公穿搭',
    palette: '象牙白 × 炭灰色 × 黑色',
    description: '絲質襯衫、鉛筆裙與西裝外套組成成熟但不過度正式的辦公造型。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'top',
        garment: 'blouse',
        mainColor: 'ivory',
        secondaryColor: 'charcoal',
        cut: 'long sleeves',
        fit: 'fitted',
        materials: ['silk'],
      ),
      OutfitPiecePresetData(
        scope: 'skirt',
        garment: 'pencil skirt',
        mainColor: 'charcoal',
        secondaryColor: 'ivory',
        cut: 'high-waisted',
        fit: 'tailored fit',
        length: 'knee length',
        materials: ['wool'],
      ),
      OutfitPiecePresetData(
        scope: 'outerwear',
        garment: 'blazer',
        mainColor: 'gray',
        secondaryColor: 'black',
        fit: 'regular fit',
        length: 'hip length',
        details: ['buttons'],
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'pumps',
        mainColor: 'black',
      ),
    ],
    mainStyle: 'elegant',
    subStyle: 'smart casual style',
    mood: 'mature mood',
    occasion: 'office outfit',
  ),

  // 優雅／正式 -------------------------------------------------------------
  OutfitReferencePresetData(
    id: 'victorian_gothic_gown',
    category: '優雅／正式',
    name: '黑紅維多利亞哥德晚禮服',
    palette: '黑色 × 深紅色',
    description: '黑色天鵝絨長禮服以深紅蕾絲、荷葉邊與玫瑰圖案營造華麗哥德感。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'onepiece',
        garment: 'evening gown',
        mainColor: 'black',
        secondaryColor: 'dark red',
        fit: 'fitted',
        length: 'floor length',
        materials: ['velvet', 'lace'],
        details: ['lace trim', 'frills', 'ruffles'],
        patterns: ['rose print'],
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'platform heels',
        mainColor: 'black',
        secondaryColor: 'dark red',
      ),
    ],
    mainStyle: 'goth fashion',
    subStyle: 'Victorian gothic style',
    mood: 'dark mood',
    occasion: 'formal event outfit',
  ),
  OutfitReferencePresetData(
    id: 'midnight_starlight_ball_gown',
    category: '優雅／正式',
    name: '午夜藍銀色星光舞會禮服',
    palette: '午夜藍 × 銀色',
    description: '午夜藍緞面舞會禮服，以銀色亮片和星形圖案呈現夜空層次。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'onepiece',
        garment: 'ball gown',
        mainColor: 'midnight blue',
        secondaryColor: 'silver',
        fit: 'fitted',
        length: 'floor length',
        materials: ['satin', 'organza'],
        details: ['sequins'],
        patterns: ['star pattern'],
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'stiletto heels',
        mainColor: 'silver',
        secondaryColor: 'navy',
      ),
    ],
    mainStyle: 'elegant',
    subStyle: 'classic elegant style',
    mood: 'luxurious mood',
    occasion: 'formal event outfit',
  ),
  OutfitReferencePresetData(
    id: 'burgundy_cocktail_dress',
    category: '優雅／正式',
    name: '酒紅金邊雞尾酒洋裝',
    palette: '酒紅色 × 金色',
    description: '修身酒紅緞面洋裝，以金色抓皺與腰帶細節呈現派對質感。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'onepiece',
        garment: 'cocktail dress',
        mainColor: 'burgundy',
        secondaryColor: 'gold',
        cut: 'one-shoulder',
        fit: 'tailored fit',
        length: 'knee length',
        materials: ['satin'],
        details: ['ruched', 'belt'],
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'pumps',
        mainColor: 'black',
        secondaryColor: 'gold',
      ),
    ],
    mainStyle: 'elegant',
    subStyle: 'glamorous sexy style',
    mood: 'mature mood',
    occasion: 'party outfit',
  ),
  OutfitReferencePresetData(
    id: 'ivory_rose_gold_guest_dress',
    category: '優雅／正式',
    name: '象牙白玫瑰金婚宴洋裝',
    palette: '象牙白 × 玫瑰金',
    description: '象牙白雪紡中長洋裝，搭配玫瑰金花卉刺繡，適合婚宴賓客服裝。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'onepiece',
        garment: 'dress',
        mainColor: 'ivory',
        secondaryColor: 'rose gold',
        cut: 'one-shoulder',
        fit: 'regular fit',
        length: 'midi',
        materials: ['chiffon'],
        details: ['floral embroidery'],
        patterns: ['floral print'],
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'ankle strap heels',
        mainColor: 'ivory',
        secondaryColor: 'rose gold',
      ),
    ],
    mainStyle: 'feminine',
    subStyle: 'classic elegant style',
    mood: 'romantic mood',
    occasion: 'wedding guest outfit',
  ),
  OutfitReferencePresetData(
    id: 'emerald_slit_gown',
    category: '優雅／正式',
    name: '翡翠綠黑邊開衩晚禮服',
    palette: '翡翠綠 × 黑色',
    description: '翡翠綠絲質修身禮服，以黑色高開衩邊線拉長整體比例。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'onepiece',
        garment: 'evening gown',
        mainColor: 'emerald green',
        secondaryColor: 'black',
        fit: 'fitted',
        length: 'floor length',
        materials: ['silk'],
        details: ['high slit', 'draped'],
        patterns: ['solid color'],
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'stiletto heels',
        mainColor: 'black',
        secondaryColor: 'emerald green',
      ),
    ],
    mainStyle: 'elegant',
    subStyle: 'glamorous sexy style',
    mood: 'luxurious mood',
    occasion: 'formal event outfit',
  ),
  OutfitReferencePresetData(
    id: 'lavender_princess_gown',
    category: '優雅／正式',
    name: '薰衣草銀邊公主舞會禮服',
    palette: '薰衣草紫 × 銀色',
    description: '歐根紗與薄紗堆疊的公主禮服，加入銀色珍珠與荷葉邊。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'onepiece',
        garment: 'ball gown',
        mainColor: 'lavender',
        secondaryColor: 'silver',
        cut: 'off-shoulder',
        fit: 'fitted',
        length: 'floor length',
        materials: ['organza', 'tulle'],
        details: ['ruffles', 'pearls'],
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'high heels',
        mainColor: 'silver',
        secondaryColor: 'lavender',
      ),
    ],
    mainStyle: 'fantasy',
    subStyle: 'princess fantasy style',
    mood: 'luxurious mood',
    occasion: 'formal event outfit',
  ),

  // 甜美／浪漫 -------------------------------------------------------------
  OutfitReferencePresetData(
    id: 'pink_blue_maid',
    category: '甜美／浪漫',
    name: '粉藍蝴蝶結女僕裝',
    palette: '粉紅色 × 粉彩藍',
    description: '粉色女僕裝以粉彩藍蝴蝶結、褶邊和蕾絲增加糖果般的層次。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'costume',
        garment: 'maid',
        mainColor: 'pink',
        secondaryColor: 'pastel blue',
        materials: ['cotton', 'lace'],
        details: ['bow', 'frills', 'lace trim'],
        patterns: ['two-tone'],
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'mary janes',
        mainColor: 'pastel blue',
        secondaryColor: 'pink',
      ),
    ],
    mainStyle: 'charming',
    subStyle: 'sweet feminine style',
    mood: 'playful mood',
    occasion: 'cafe outfit',
  ),
  OutfitReferencePresetData(
    id: 'sakura_yukata',
    category: '甜美／浪漫',
    name: '白粉櫻花浴衣',
    palette: '白色 × 粉紅色',
    description: '白色浴衣配粉色腰帶與櫻花圖案，保留輕柔的日式夏祭氣氛。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'costume',
        garment: 'yukata',
        mainColor: 'white',
        secondaryColor: 'pink',
        materials: ['cotton'],
        details: ['belt', 'ribbon'],
        patterns: ['cherry blossom print'],
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'zouri',
        mainColor: 'brown',
        secondaryColor: 'pink',
      ),
    ],
    mainStyle: 'feminine',
    subStyle: 'romantic feminine style',
    mood: 'sweet mood',
    occasion: 'casual outing outfit',
  ),
  OutfitReferencePresetData(
    id: 'lilac_ruffle_dress',
    category: '甜美／浪漫',
    name: '淡紫奶油荷葉邊洋裝',
    palette: '淡紫色 × 奶油色',
    description: '淡紫雪紡短洋裝加上奶油色荷葉邊，柔和且不會過度繁複。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'onepiece',
        garment: 'dress',
        mainColor: 'lilac',
        secondaryColor: 'cream',
        fit: 'regular fit',
        length: 'above knee',
        materials: ['chiffon'],
        details: ['ruffles', 'bow'],
        patterns: ['solid color'],
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'ankle boots',
        mainColor: 'cream',
        secondaryColor: 'lilac',
      ),
    ],
    mainStyle: 'charming',
    subStyle: 'sweet feminine style',
    mood: 'sweet mood',
    occasion: 'date outfit',
  ),
  OutfitReferencePresetData(
    id: 'mint_slip_dress',
    category: '甜美／浪漫',
    name: '薄荷綠白邊吊帶洋裝',
    palette: '薄荷綠 × 白色',
    description: '薄荷綠緞面吊帶洋裝配白色蕾絲，呈現清爽而細緻的約會造型。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'onepiece',
        garment: 'slip dress',
        mainColor: 'mint green',
        secondaryColor: 'white',
        fit: 'fitted',
        length: 'midi',
        materials: ['satin'],
        details: ['lace trim'],
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'strappy sandals',
        mainColor: 'white',
        secondaryColor: 'mint green',
      ),
    ],
    mainStyle: 'feminine',
    subStyle: 'romantic feminine style',
    mood: 'romantic mood',
    occasion: 'date outfit',
  ),
  OutfitReferencePresetData(
    id: 'peach_tiered_set',
    category: '甜美／浪漫',
    name: '蜜桃象牙白蛋糕裙穿搭',
    palette: '蜜桃色 × 象牙白',
    description: '象牙白泡泡袖襯衫搭蜜桃色分層裙，以蝴蝶結和荷葉邊連結上下身。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'top',
        garment: 'blouse',
        mainColor: 'ivory',
        secondaryColor: 'peach',
        cut: 'puffy sleeves',
        fit: 'fitted',
        materials: ['cotton'],
        details: ['bow'],
      ),
      OutfitPiecePresetData(
        scope: 'skirt',
        garment: 'tiered skirt',
        mainColor: 'peach',
        secondaryColor: 'ivory',
        cut: 'high-waisted',
        length: 'midi',
        materials: ['chiffon'],
        details: ['ruffles', 'layered'],
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'mary janes',
        mainColor: 'ivory',
        secondaryColor: 'peach',
      ),
    ],
    mainStyle: 'charming',
    subStyle: 'romantic feminine style',
    mood: 'sweet mood',
    occasion: 'cafe outfit',
  ),
  OutfitReferencePresetData(
    id: 'aqua_sailor_uniform',
    category: '甜美／浪漫',
    name: '水藍白邊水手服',
    palette: '水藍色 × 白色',
    description: '水藍水手風套裝以白色百褶、緞帶與條紋整理成明亮活潑的造型。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'costume',
        garment: 'sailor-style outfit',
        mainColor: 'aqua',
        secondaryColor: 'white',
        materials: ['cotton'],
        details: ['pleats', 'ribbon'],
        patterns: ['striped'],
      ),
      OutfitPiecePresetData(
        scope: 'socks',
        garment: 'socks',
        mainColor: 'white',
        secondaryColor: 'aqua',
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'loafers',
        mainColor: 'white',
        secondaryColor: 'aqua',
      ),
    ],
    mainStyle: 'preppy',
    subStyle: 'sweet feminine style',
    mood: 'playful mood',
    occasion: 'daytime formal outfit',
  ),

  // 街頭／運動 -------------------------------------------------------------
  OutfitReferencePresetData(
    id: 'purple_cyber_techwear',
    category: '街頭／運動',
    name: '黑紫賽博龐克機能穿搭',
    palette: '黑色 × 紫色',
    description: '短版上衣、工裝褲與戰鬥靴以網眼、綁帶和鏈條建立機能層次。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'top',
        garment: 'crop top',
        mainColor: 'black',
        secondaryColor: 'purple',
        cut: 'sleeveless',
        fit: 'fitted',
        length: 'cropped',
        materials: ['mesh'],
        details: ['straps', 'cutout'],
      ),
      OutfitPiecePresetData(
        scope: 'pants',
        garment: 'cargo pants',
        mainColor: 'black',
        secondaryColor: 'purple',
        fit: 'loose fit',
        length: 'full length',
        materials: ['leather'],
        details: ['straps', 'chains'],
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'combat boots',
        mainColor: 'black',
        secondaryColor: 'purple',
        details: ['buckles'],
      ),
    ],
    mainStyle: 'futuristic',
    subStyle: 'cyberpunk style',
    mood: 'cool mood',
    occasion: 'casual outing outfit',
  ),
  OutfitReferencePresetData(
    id: 'pink_basketball_set',
    category: '街頭／運動',
    name: '白粉籃球運動穿搭',
    palette: '白色 × 粉紅色',
    description: '白色籃球球衣搭粉色運動短褲與球鞋，使用網眼和撞色滾邊。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'top',
        garment: 'basketball jersey',
        mainColor: 'white',
        secondaryColor: 'pink',
        cut: 'sleeveless',
        fit: 'loose fit',
        length: 'hip length',
        materials: ['mesh'],
        patterns: ['color block'],
      ),
      OutfitPiecePresetData(
        scope: 'shorts',
        garment: 'sports shorts',
        mainColor: 'pink',
        secondaryColor: 'white',
        fit: 'regular fit',
        length: 'upper-thigh length',
        materials: ['mesh'],
        patterns: ['striped'],
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'basketball shoes',
        mainColor: 'white',
        secondaryColor: 'pink',
      ),
    ],
    mainStyle: 'sportswear',
    subStyle: 'athleisure style',
    mood: 'sporty mood',
    occasion: 'sports outfit',
  ),
  OutfitReferencePresetData(
    id: 'navy_red_tracksuit',
    category: '街頭／運動',
    name: '海軍藍紅邊運動套裝',
    palette: '海軍藍 × 紅色 × 白色',
    description: '海軍藍運動外套與長褲以紅色邊線統一，再用白紅跑鞋提亮。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'outerwear',
        garment: 'track jacket',
        mainColor: 'navy',
        secondaryColor: 'red',
        fit: 'regular fit',
        length: 'hip length',
        materials: ['cotton'],
        details: ['zipper'],
        patterns: ['striped'],
      ),
      OutfitPiecePresetData(
        scope: 'pants',
        garment: 'sweatpants',
        mainColor: 'navy',
        secondaryColor: 'red',
        fit: 'relaxed fit',
        length: 'full length',
        materials: ['cotton'],
        patterns: ['striped'],
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'running shoes',
        mainColor: 'white',
        secondaryColor: 'red',
      ),
    ],
    mainStyle: 'sportswear',
    subStyle: 'athleisure style',
    mood: 'sporty mood',
    occasion: 'gym outfit',
  ),
  OutfitReferencePresetData(
    id: 'gray_orange_streetwear',
    category: '街頭／運動',
    name: '灰橘街頭連帽穿搭',
    palette: '灰色 × 橘色 × 黑色',
    description: '灰色寬鬆連帽上衣搭黑色工裝褲，以橘色滾邊增加街頭辨識度。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'top',
        garment: 'hoodie',
        mainColor: 'light gray',
        secondaryColor: 'orange',
        fit: 'oversized',
        length: 'hip length',
        materials: ['cotton'],
        details: ['zipper'],
      ),
      OutfitPiecePresetData(
        scope: 'pants',
        garment: 'cargo pants',
        mainColor: 'black',
        secondaryColor: 'orange',
        fit: 'loose fit',
        length: 'full length',
        materials: ['cotton'],
        details: ['straps'],
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'sneakers',
        mainColor: 'gray',
        secondaryColor: 'orange',
      ),
    ],
    mainStyle: 'streetwear',
    subStyle: 'urban streetwear style',
    mood: 'cool mood',
    occasion: 'casual outing outfit',
  ),
  OutfitReferencePresetData(
    id: 'denim_y2k',
    category: '街頭／運動',
    name: '丹寧白色 Y2K 穿搭',
    palette: '白色 × 藍色',
    description: '白色短版上衣搭丹寧短褲與短版牛仔外套，保留輕快復古比例。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'top',
        garment: 'crop top',
        mainColor: 'white',
        secondaryColor: 'pastel blue',
        cut: 'short sleeves',
        fit: 'fitted',
        length: 'cropped',
        materials: ['cotton'],
      ),
      OutfitPiecePresetData(
        scope: 'shorts',
        garment: 'denim shorts',
        mainColor: 'blue',
        secondaryColor: 'white',
        cut: 'high-waisted',
        fit: 'tailored fit',
        length: 'upper-thigh length',
        materials: ['denim'],
      ),
      OutfitPiecePresetData(
        scope: 'outerwear',
        garment: 'denim jacket',
        mainColor: 'blue',
        secondaryColor: 'white',
        fit: 'regular fit',
        length: 'cropped',
        materials: ['denim'],
        details: ['buttons'],
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'sneakers',
        mainColor: 'white',
        secondaryColor: 'blue',
      ),
    ],
    mainStyle: 'streetwear',
    subStyle: 'Y2K fashion',
    mood: 'playful mood',
    occasion: 'casual outing outfit',
  ),
  OutfitReferencePresetData(
    id: 'black_red_punk_leather',
    category: '街頭／運動',
    name: '黑紅龐克皮革穿搭',
    palette: '黑色 × 紅色',
    description: '皮革馬甲、皮褲、短版皮夾克和厚底靴，以紅色繫帶與鏈條貫穿全身。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'top',
        garment: 'corset top',
        mainColor: 'black',
        secondaryColor: 'red',
        fit: 'fitted',
        materials: ['leather'],
        details: ['lace-up'],
      ),
      OutfitPiecePresetData(
        scope: 'pants',
        garment: 'leather pants',
        mainColor: 'black',
        secondaryColor: 'red',
        fit: 'tailored fit',
        length: 'full length',
        materials: ['leather'],
        details: ['zipper', 'chains'],
      ),
      OutfitPiecePresetData(
        scope: 'outerwear',
        garment: 'leather jacket',
        mainColor: 'black',
        secondaryColor: 'red',
        fit: 'fitted',
        length: 'cropped',
        materials: ['leather'],
        details: ['zipper'],
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'platform boots',
        mainColor: 'black',
        secondaryColor: 'red',
        details: ['buckles'],
      ),
    ],
    mainStyle: 'punk',
    subStyle: 'urban streetwear style',
    mood: 'tough mood',
    occasion: 'party outfit',
  ),

  // 奇幻／特色 -------------------------------------------------------------
  OutfitReferencePresetData(
    id: 'purple_witch_dress',
    category: '奇幻／特色',
    name: '黑紫星紋女巫洋裝',
    palette: '黑色 × 紫色',
    description: '黑色天鵝絨長洋裝加入紫色蕾絲與星形圖案，適合作為女巫造型基底。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'onepiece',
        garment: 'dress',
        mainColor: 'black',
        secondaryColor: 'purple',
        fit: 'fitted',
        length: 'maxi',
        materials: ['velvet'],
        details: ['lace trim', 'ruffles'],
        patterns: ['star pattern'],
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'ankle boots',
        mainColor: 'black',
        secondaryColor: 'purple',
      ),
    ],
    mainStyle: 'fantasy',
    subStyle: 'witch fantasy style',
    mood: 'mysterious mood',
    occasion: 'party outfit',
  ),
  OutfitReferencePresetData(
    id: 'midnight_ninja',
    category: '奇幻／特色',
    name: '深藍銀邊女忍者套裝',
    palette: '午夜藍 × 銀色 × 黑色',
    description: '午夜藍忍者套裝以銀色綁帶和網眼材質增加層次，搭配黑色分趾靴。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'costume',
        garment: 'ninja outfit',
        mainColor: 'midnight blue',
        secondaryColor: 'silver',
        materials: ['cotton', 'mesh'],
        details: ['straps', 'belt'],
        patterns: ['two-tone'],
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'tabi boots',
        mainColor: 'black',
        secondaryColor: 'midnight blue',
      ),
    ],
    mainStyle: 'fantasy',
    subStyle: 'techwear style',
    mood: 'tough mood',
    occasion: 'outdoor outfit',
  ),
  OutfitReferencePresetData(
    id: 'burgundy_steampunk',
    category: '奇幻／特色',
    name: '酒紅黑蒸汽龐克連身裝',
    palette: '酒紅色 × 黑色 × 棕色',
    description: '酒紅連身褲搭黑色皮革、扣環與鏈條，再以棕色踝靴完成蒸汽龐克輪廓。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'onepiece',
        garment: 'jumpsuit',
        mainColor: 'burgundy',
        secondaryColor: 'black',
        fit: 'fitted',
        materials: ['leather'],
        details: ['buckles', 'chains', 'belt'],
        patterns: ['color block'],
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'ankle boots',
        mainColor: 'brown',
        secondaryColor: 'burgundy',
        details: ['buckles'],
      ),
    ],
    mainStyle: 'vintage',
    subStyle: 'steampunk style',
    mood: 'mysterious mood',
    occasion: 'party outfit',
  ),
  OutfitReferencePresetData(
    id: 'black_gold_gothic_maid',
    category: '奇幻／特色',
    name: '黑金哥德女僕裝',
    palette: '黑色 × 金色',
    description: '黑色女僕裝以金色蕾絲、褶邊與蝴蝶結強化華麗哥德氣氛。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'costume',
        garment: 'maid',
        mainColor: 'black',
        secondaryColor: 'gold',
        materials: ['velvet', 'lace'],
        details: ['lace trim', 'frills', 'bow'],
        patterns: ['solid color'],
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'platform shoes',
        mainColor: 'black',
        secondaryColor: 'gold',
      ),
    ],
    mainStyle: 'goth fashion',
    subStyle: 'romantic gothic style',
    mood: 'luxurious mood',
    occasion: 'party outfit',
  ),
  OutfitReferencePresetData(
    id: 'white_navy_kyudo',
    category: '奇幻／特色',
    name: '白海軍藍弓道服',
    palette: '白色 × 海軍藍 × 棕色',
    description: '白色弓道服搭海軍藍百褶與腰帶，配分趾襪及棕色草履。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'costume',
        garment: 'kyudo uniform',
        mainColor: 'white',
        secondaryColor: 'navy',
        materials: ['cotton'],
        details: ['pleats', 'belt'],
        patterns: ['solid color'],
      ),
      OutfitPiecePresetData(
        scope: 'socks',
        garment: 'socks',
        mainColor: 'white',
        secondaryColor: 'navy',
        styles: ['tabi socks'],
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'zouri',
        mainColor: 'brown',
        secondaryColor: 'navy',
      ),
    ],
    mainStyle: 'elegant',
    subStyle: 'classic elegant style',
    mood: 'formal mood',
    occasion: 'sports outfit',
  ),
  OutfitReferencePresetData(
    id: 'ivory_rose_gold_wedding',
    category: '奇幻／特色',
    name: '象牙白玫瑰金婚紗',
    palette: '象牙白 × 玫瑰金',
    description: '象牙白婚紗以玫瑰金刺繡、珍珠和蕾絲收邊，作為正式婚禮造型。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'costume',
        garment: 'wedding dress',
        mainColor: 'ivory',
        secondaryColor: 'rose gold',
        materials: ['satin', 'tulle'],
        details: ['lace trim', 'floral embroidery', 'pearls'],
        patterns: ['floral print'],
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'pumps',
        mainColor: 'ivory',
        secondaryColor: 'rose gold',
      ),
    ],
    mainStyle: 'elegant',
    subStyle: 'princess fantasy style',
    mood: 'romantic mood',
    occasion: 'formal event outfit',
  ),
  // 25時・奏：暗色短裙／及膝禮服與薄紗 ---------------------------------------
  OutfitReferencePresetData(
    id: 'kanade_black_violet_lace_mini',
    category: '25時・奏',
    name: '奏・黑紫蕾絲短禮服',
    palette: '黑色 × 紫色 × 銀色',
    description: '黑紫天鵝絨短禮服，搭配小禮帽頭飾、覆面薄紗與銀色滾邊，保留安靜神祕的舞台感。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'onepiece',
        garment: 'cocktail dress',
        mainColor: 'black',
        secondaryColor: 'purple',
        cut: 'off-shoulder',
        fit: 'fitted',
        length: 'mini',
        materials: ['velvet'],
        details: ['lace trim', 'frills', 'ribbon'],
        patterns: ['solid color'],
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'fascinator',
        mainColor: 'black',
        secondaryColor: 'purple',
        details: ['lace trim'],
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'veil attached to hat',
        mainColor: 'black',
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'ankle strap heels',
        mainColor: 'black',
        secondaryColor: 'silver',
      ),
    ],
    mainStyle: 'goth fashion',
    subStyle: 'romantic gothic style',
    mood: 'mysterious mood',
    occasion: 'formal event outfit',
  ),
  OutfitReferencePresetData(
    id: 'kanade_midnight_satin_knee_veil',
    category: '25時・奏',
    name: '奏・午夜藍緞面及膝禮服',
    palette: '午夜藍 × 銀色 × 黑色',
    description: '午夜藍緞面及膝洋裝，以銀色蕾絲邊、寬簷帽與黑色覆面薄紗帶出夜色儀式感。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'onepiece',
        garment: 'dress',
        mainColor: 'midnight blue',
        secondaryColor: 'silver',
        cut: 'one-shoulder',
        fit: 'fitted',
        length: 'knee length',
        materials: ['satin'],
        details: ['lace trim', 'draped'],
        patterns: ['solid color'],
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'wide-brim hat',
        mainColor: 'midnight blue',
        secondaryColor: 'silver',
        details: ['ribbon'],
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'veil attached to hat',
        mainColor: 'black',
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'pumps',
        mainColor: 'black',
        secondaryColor: 'silver',
      ),
    ],
    mainStyle: 'elegant',
    subStyle: 'dark gothic style',
    mood: 'mysterious mood',
    occasion: 'formal event outfit',
  ),
  OutfitReferencePresetData(
    id: 'kanade_charcoal_victorian_knee',
    category: '25時・奏',
    name: '奏・炭灰維多利亞及膝禮服',
    palette: '炭灰色 × 深紅色 × 黑色',
    description: '炭灰天鵝絨及膝禮服配深紅蕾絲、帽飾與薄紗，加入低調荷葉邊與復古哥德輪廓。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'onepiece',
        garment: 'dress',
        mainColor: 'charcoal',
        secondaryColor: 'dark red',
        cut: 'off-shoulder',
        fit: 'fitted',
        length: 'knee length',
        materials: ['velvet'],
        details: ['ruffles', 'lace trim', 'bow'],
        patterns: ['solid color'],
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'fascinator',
        mainColor: 'charcoal',
        secondaryColor: 'dark red',
        details: ['feather trim'],
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'veil attached to hat',
        mainColor: 'black',
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'platform heels',
        mainColor: 'black',
        secondaryColor: 'dark red',
      ),
    ],
    mainStyle: 'goth fashion',
    subStyle: 'Victorian gothic style',
    mood: 'mysterious mood',
    occasion: 'formal event outfit',
  ),
  OutfitReferencePresetData(
    id: 'kanade_burgundy_black_cocktail_veil',
    category: '25時・奏',
    name: '奏・酒紅黑邊短禮服',
    palette: '酒紅色 × 黑色 × 金色',
    description: '酒紅色合身短禮服搭黑色蕾絲邊、黑色高頂禮帽與覆面薄紗，適合舞台或晚間活動。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'onepiece',
        garment: 'cocktail dress',
        mainColor: 'burgundy',
        secondaryColor: 'black',
        fit: 'fitted',
        length: 'mini',
        materials: ['satin'],
        details: ['lace trim', 'belt', 'bow'],
        patterns: ['solid color'],
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'top hat',
        mainColor: 'black',
        secondaryColor: 'burgundy',
        details: ['ribbon'],
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'veil attached to hat',
        mainColor: 'black',
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'stiletto heels',
        mainColor: 'black',
        secondaryColor: 'burgundy',
      ),
    ],
    mainStyle: 'goth fashion',
    subStyle: 'romantic gothic style',
    mood: 'mysterious mood',
    occasion: 'party outfit',
  ),
  // 25時・奏：柔和配色套裝。避免輸出 cute，改以甜美、優雅與柔和色彩表現。
  OutfitReferencePresetData(
    id: 'kanade_lavender_knit_ribbon',
    category: '25時・奏',
    name: '薰衣草奶油針織蝴蝶結裙裝',
    palette: '薰衣草紫 × 奶油色 × 象牙白',
    description: '薰衣草紫合身針織短洋裝，以奶油色蕾絲與蝴蝶結收邊，搭配象牙白長襪與後腦大蝴蝶結。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'onepiece',
        garment: 'knit dress',
        mainColor: 'lavender',
        secondaryColor: 'cream',
        fit: 'fitted',
        length: 'above knee',
        materials: ['knit'],
        details: ['lace trim', 'bow'],
        patterns: ['solid color'],
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'large bow on back of head',
        mainColor: 'ivory',
        secondaryColor: 'lavender',
      ),
      OutfitPiecePresetData(
        scope: 'socks',
        garment: 'thighhighs',
        mainColor: 'ivory',
        secondaryColor: 'lavender',
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'mary janes',
        mainColor: 'lavender',
        secondaryColor: 'cream',
      ),
    ],
    mainStyle: 'feminine',
    subStyle: 'sweet feminine style',
    mood: 'sweet mood',
    occasion: 'date outfit',
  ),
  OutfitReferencePresetData(
    id: 'kanade_blush_tea_sundress',
    category: '25時・奏',
    name: '淡粉象牙茶會洋裝',
    palette: '淡粉紅 × 象牙白 × 玫瑰色',
    description: '淡粉紅棉質太陽洋裝搭象牙白荷葉與蕾絲邊，加入玫瑰色髮飾，適合柔和的下午茶氛圍。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'onepiece',
        garment: 'sundress',
        mainColor: 'light pink',
        secondaryColor: 'ivory',
        fit: 'fitted',
        length: 'above knee',
        materials: ['cotton'],
        details: ['ruffles', 'lace trim', 'bow'],
        patterns: ['floral print'],
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'hair bow',
        mainColor: 'rose',
        secondaryColor: 'ivory',
      ),
      OutfitPiecePresetData(
        scope: 'socks',
        garment: 'kneehighs',
        mainColor: 'ivory',
        secondaryColor: 'light pink',
        details: ['lace trim'],
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'ballet flats',
        mainColor: 'rose',
        secondaryColor: 'ivory',
      ),
    ],
    mainStyle: 'charming',
    subStyle: 'romantic feminine style',
    mood: 'sweet mood',
    occasion: 'cafe outfit',
  ),
  OutfitReferencePresetData(
    id: 'kanade_pastel_blue_layered',
    category: '25時・奏',
    name: '粉彩藍白分層裙裝',
    palette: '粉彩藍 × 白色 × 深藍',
    description: '粉彩藍雪紡襯衫搭白色分層中裙，以深藍蝴蝶結和瑪莉珍鞋收束，保留清爽而精緻的輪廓。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'top',
        garment: 'collared blouse',
        mainColor: 'pastel blue',
        secondaryColor: 'white',
        cut: 'long sleeves',
        fit: 'fitted',
        length: 'waist length',
        materials: ['chiffon'],
        details: ['ruffles', 'lace trim', 'ribbon'],
        patterns: ['solid color'],
      ),
      OutfitPiecePresetData(
        scope: 'skirt',
        garment: 'tiered skirt',
        mainColor: 'white',
        secondaryColor: 'pastel blue',
        cut: 'high-waisted',
        fit: 'regular fit',
        length: 'midi',
        materials: ['chiffon'],
        details: ['layered', 'ribbon'],
        patterns: ['solid color'],
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'large bow on back of head',
        mainColor: 'navy',
        secondaryColor: 'pastel blue',
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'mary janes',
        mainColor: 'navy',
        secondaryColor: 'pastel blue',
      ),
    ],
    mainStyle: 'feminine',
    subStyle: 'classic elegant style',
    mood: 'elegant mood',
    occasion: 'date outfit',
  ),
  OutfitReferencePresetData(
    id: 'kanade_mint_wrap_dress',
    category: '25時・奏',
    name: '薄荷綠奶油裹身洋裝',
    palette: '薄荷綠 × 奶油色 × 金色',
    description: '薄荷綠裹身洋裝以奶油色腰帶和荷葉邊增添層次，金色小配件讓整體更有柔和光澤。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'onepiece',
        garment: 'wrap dress',
        mainColor: 'mint green',
        secondaryColor: 'cream',
        cut: 'off-shoulder',
        fit: 'fitted',
        length: 'knee length',
        materials: ['satin'],
        details: ['ruffles', 'belt', 'bow'],
        patterns: ['solid color'],
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'hair flower',
        mainColor: 'cream',
        secondaryColor: 'gold',
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'sandals',
        mainColor: 'cream',
        secondaryColor: 'mint green',
      ),
    ],
    mainStyle: 'feminine',
    subStyle: 'romantic feminine style',
    mood: 'sweet mood',
    occasion: 'casual outing outfit',
  ),
  OutfitReferencePresetData(
    id: 'kanade_peach_cardigan_pleats',
    category: '25時・奏',
    name: '蜜桃粉米色開襟百褶套裝',
    palette: '蜜桃粉 × 米色 × 玫瑰色',
    description: '蜜桃粉針織開襟上衣搭米色百褶及膝裙，以玫瑰色髮帶與樂福鞋完成安靜甜美的日常穿搭。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'top',
        garment: 'cardigan',
        mainColor: 'peach',
        secondaryColor: 'cream',
        cut: 'long sleeves',
        fit: 'regular fit',
        length: 'waist length',
        materials: ['knit'],
        details: ['buttons', 'bow'],
        patterns: ['solid color'],
      ),
      OutfitPiecePresetData(
        scope: 'skirt',
        garment: 'pleated skirt',
        mainColor: 'beige',
        secondaryColor: 'rose',
        cut: 'high-waisted',
        fit: 'regular fit',
        length: 'knee length',
        materials: ['wool'],
        details: ['pleats', 'ribbon'],
        patterns: ['solid color'],
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'hair ribbon',
        mainColor: 'rose',
        secondaryColor: 'peach',
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'loafers',
        mainColor: 'rose',
        secondaryColor: 'cream',
      ),
    ],
    mainStyle: 'casual',
    subStyle: 'sweet feminine style',
    mood: 'sweet mood',
    occasion: 'cafe outfit',
  ),
  OutfitReferencePresetData(
    id: 'kanade_lemon_tulle_midi',
    category: '25時・奏',
    name: '淡黃白色薄紗中長禮服',
    palette: '淡黃 × 白色 × 金色',
    description: '淡黃色薄紗中長洋裝以白色蕾絲與緞帶勾勒，金色髮飾與低跟鞋增添溫柔的正式感。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'onepiece',
        garment: 'dress',
        mainColor: 'light yellow',
        secondaryColor: 'white',
        cut: 'one-shoulder',
        fit: 'fitted',
        length: 'midi',
        materials: ['tulle'],
        details: ['lace trim', 'ribbon', 'layered'],
        patterns: ['solid color'],
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'hair ornament',
        mainColor: 'gold',
        secondaryColor: 'light yellow',
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'kitten heels',
        mainColor: 'white',
        secondaryColor: 'gold',
      ),
    ],
    mainStyle: 'elegant',
    subStyle: 'princess fantasy style',
    mood: 'elegant mood',
    occasion: 'formal event outfit',
  ),
  OutfitReferencePresetData(
    id: 'kanade_rose_ivory_cocktail',
    category: '25時・奏',
    name: '玫瑰象牙蕾絲雞尾酒禮服',
    palette: '玫瑰色 × 象牙白 × 銀色',
    description: '玫瑰色合身雞尾酒洋裝以象牙白蕾絲、荷葉與銀色蝴蝶結點綴，適合室內約會或舞台活動。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'onepiece',
        garment: 'cocktail dress',
        mainColor: 'rose',
        secondaryColor: 'ivory',
        cut: 'off-shoulder',
        fit: 'fitted',
        length: 'mini',
        materials: ['satin'],
        details: ['lace trim', 'frills', 'bow'],
        patterns: ['solid color'],
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'large bow on back of head',
        mainColor: 'ivory',
        secondaryColor: 'silver',
      ),
      OutfitPiecePresetData(
        scope: 'socks',
        garment: 'kneehighs',
        mainColor: 'ivory',
        secondaryColor: 'rose',
        details: ['lace trim'],
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'pumps',
        mainColor: 'rose',
        secondaryColor: 'silver',
      ),
    ],
    mainStyle: 'charming',
    subStyle: 'romantic feminine style',
    mood: 'romantic mood',
    occasion: 'date outfit',
  ),
  OutfitReferencePresetData(
    id: 'kanade_powder_blue_shirt_dress',
    category: '25時・奏',
    name: '粉藍白色襯衫裙套裝',
    palette: '粉藍 × 白色 × 深藍',
    description: '粉藍襯衫洋裝以白色蕾絲、深藍腰帶和後腦蝴蝶結整理出乾淨的分層感。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'onepiece',
        garment: 'shirt dress',
        mainColor: 'powder blue',
        secondaryColor: 'white',
        fit: 'regular fit',
        length: 'knee length',
        materials: ['cotton'],
        details: ['lace trim', 'belt', 'buttons'],
        patterns: ['solid color'],
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'large bow on back of head',
        mainColor: 'navy',
        secondaryColor: 'powder blue',
      ),
      OutfitPiecePresetData(
        scope: 'socks',
        garment: 'socks',
        mainColor: 'white',
        secondaryColor: 'powder blue',
        details: ['ruffles'],
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'ankle boots',
        mainColor: 'navy',
        secondaryColor: 'powder blue',
      ),
    ],
    mainStyle: 'feminine',
    subStyle: 'classic elegant style',
    mood: 'elegant mood',
    occasion: 'daily outfit',
  ),
  OutfitReferencePresetData(
    id: 'kanade_cream_lilac_ball_gown',
    category: '25時・奏',
    name: '奶油淡紫蝴蝶結舞會禮服',
    palette: '奶油色 × 淡紫色 × 銀色',
    description: '奶油色舞會禮服搭淡紫色緞帶、蕾絲與分層薄紗，銀色頭飾維持精緻且柔和的舞台感。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'onepiece',
        garment: 'ball gown',
        mainColor: 'cream',
        secondaryColor: 'lilac',
        fit: 'fitted',
        length: 'floor length',
        materials: ['satin', 'tulle'],
        details: ['lace trim', 'ribbon', 'layered'],
        patterns: ['solid color'],
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'tiara',
        mainColor: 'silver',
        secondaryColor: 'lilac',
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'pumps',
        mainColor: 'cream',
        secondaryColor: 'silver',
      ),
    ],
    mainStyle: 'elegant',
    subStyle: 'princess fantasy style',
    mood: 'romantic mood',
    occasion: 'formal event outfit',
  ),
  OutfitReferencePresetData(
    id: 'kanade_sky_navy_chiffon',
    category: '25時・奏',
    name: '天藍深藍雪紡層次裙裝',
    palette: '天藍 × 深藍 × 白色',
    description: '天藍雪紡露肩洋裝以深藍蝴蝶結、白色蕾絲邊與分層裙襬搭配，呈現輕盈而安靜的配色。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'onepiece',
        garment: 'dress',
        mainColor: 'sky blue',
        secondaryColor: 'navy',
        cut: 'off-shoulder',
        fit: 'fitted',
        length: 'midi',
        materials: ['chiffon'],
        details: ['lace trim', 'ribbon', 'layered'],
        patterns: ['solid color'],
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'hair bow',
        mainColor: 'navy',
        secondaryColor: 'white',
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'sandals',
        mainColor: 'white',
        secondaryColor: 'navy',
      ),
    ],
    mainStyle: 'feminine',
    subStyle: 'romantic feminine style',
    mood: 'sweet mood',
    occasion: 'casual outing outfit',
  ),
  // 華麗人偶風 -------------------------------------------------------------
  OutfitReferencePresetData(
    id: 'ornate_doll_ivory_gold_court_gown',
    category: '華麗人偶風',
    name: '象牙金色宮廷人偶禮服',
    palette: '象牙白 × 金色 × 奶油色',
    description: '象牙白緞面舞會禮服疊加奶油薄紗，以金色蕾絲、珍珠與皇冠組成華麗宮廷人偶造型。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'onepiece',
        garment: 'ball gown',
        mainColor: 'ivory',
        secondaryColor: 'gold',
        detailColor: 'gold',
        fit: 'fitted',
        length: 'floor length',
        materials: ['satin', 'tulle'],
        details: ['lace trim', 'pearls', 'layered', 'bow'],
        patterns: ['floral print'],
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'tiara',
        mainColor: 'gold',
        secondaryColor: 'ivory',
      ),
      OutfitPiecePresetData(
        scope: 'socks',
        garment: 'thighhighs',
        mainColor: 'ivory',
        secondaryColor: 'gold',
        details: ['lace trim'],
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'mary janes',
        mainColor: 'gold',
        secondaryColor: 'ivory',
      ),
    ],
    mainStyle: 'elegant',
    subStyle: 'ornate doll fashion',
    mood: 'luxurious mood',
    occasion: 'formal event outfit',
  ),
  OutfitReferencePresetData(
    id: 'ornate_doll_black_burgundy_gothic',
    category: '華麗人偶風',
    name: '黑酒紅哥德人偶洋裝',
    palette: '黑色 × 酒紅色 × 銀色',
    description: '黑色天鵝絨及膝洋裝配酒紅蕾絲、束腰綁帶與銀色珠飾，搭小禮帽形成暗色哥德人偶造型。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'onepiece',
        garment: 'dress',
        mainColor: 'black',
        secondaryColor: 'burgundy',
        detailColor: 'silver',
        cut: 'off-shoulder',
        fit: 'fitted',
        length: 'knee length',
        materials: ['velvet', 'lace'],
        details: ['frills', 'lace trim', 'corset lacing', 'beading'],
        patterns: ['rose print'],
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'fascinator',
        mainColor: 'black',
        secondaryColor: 'burgundy',
      ),
      OutfitPiecePresetData(
        scope: 'socks',
        garment: 'over-kneehighs',
        mainColor: 'black',
        secondaryColor: 'burgundy',
        details: ['ribbon'],
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'platform shoes',
        mainColor: 'black',
        secondaryColor: 'burgundy',
      ),
    ],
    mainStyle: 'goth fashion',
    subStyle: 'ornate doll fashion',
    mood: 'mysterious mood',
    occasion: 'party outfit',
  ),
  OutfitReferencePresetData(
    id: 'ornate_doll_powder_blue_silver_porcelain',
    category: '華麗人偶風',
    name: '粉藍銀色瓷偶裙裝',
    palette: '粉藍 × 白色 × 銀色',
    description: '粉藍歐根紗中長洋裝以白色荷葉蕾絲、銀色珠飾和大型髮蝴蝶結塑造精緻瓷偶感。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'onepiece',
        garment: 'dress',
        mainColor: 'powder blue',
        secondaryColor: 'white',
        detailColor: 'silver',
        cut: 'one-shoulder',
        fit: 'fitted',
        length: 'midi',
        materials: ['organza', 'lace'],
        details: ['ruffles', 'lace trim', 'beading', 'layered'],
        patterns: ['solid color'],
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'large bow on back of head',
        mainColor: 'powder blue',
        secondaryColor: 'silver',
      ),
      OutfitPiecePresetData(
        scope: 'socks',
        garment: 'kneehighs',
        mainColor: 'white',
        secondaryColor: 'powder blue',
        details: ['ruffles'],
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'mary janes',
        mainColor: 'silver',
        secondaryColor: 'powder blue',
      ),
    ],
    mainStyle: 'feminine',
    subStyle: 'ornate doll fashion',
    mood: 'elegant mood',
    occasion: 'formal event outfit',
  ),
  OutfitReferencePresetData(
    id: 'ornate_doll_emerald_black_clockwork',
    category: '華麗人偶風',
    name: '翡翠黑金發條人偶禮服',
    palette: '翡翠綠 × 黑色 × 金色',
    description: '翡翠綠天鵝絨晚禮服搭黑色分層裙襬、金色扣環鏈條與小高帽，呈現華麗發條人偶氣息。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'onepiece',
        garment: 'evening gown',
        mainColor: 'emerald green',
        secondaryColor: 'black',
        detailColor: 'gold',
        cut: 'high-waisted',
        fit: 'tailored fit',
        length: 'floor length',
        materials: ['velvet', 'satin'],
        details: ['layered', 'buckles', 'chains', 'piping'],
        patterns: ['solid color'],
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'top hat',
        mainColor: 'black',
        secondaryColor: 'gold',
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'choker',
        mainColor: 'emerald green',
        secondaryColor: 'gold',
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'lace-up boots',
        mainColor: 'black',
        secondaryColor: 'gold',
      ),
    ],
    mainStyle: 'fantasy',
    subStyle: 'ornate doll fashion',
    mood: 'luxurious mood',
    occasion: 'party outfit',
  ),
  OutfitReferencePresetData(
    id: 'ornate_doll_rose_cream_lace',
    category: '華麗人偶風',
    name: '玫瑰粉奶油蕾絲人偶洋裝',
    palette: '玫瑰粉 × 奶油色 × 金色',
    description: '玫瑰粉絲質雞尾酒洋裝配奶油蕾絲、金色花卉刺繡與多層荷葉邊，搭頭飾與蝴蝶結鞋完成浪漫人偶造型。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'onepiece',
        garment: 'cocktail dress',
        mainColor: 'rose',
        secondaryColor: 'cream',
        detailColor: 'gold',
        cut: 'natural waist',
        fit: 'fitted',
        length: 'knee length',
        materials: ['silk', 'lace'],
        details: ['ruffles', 'floral embroidery', 'bow', 'layered'],
        patterns: ['floral print'],
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'headdress',
        mainColor: 'cream',
        secondaryColor: 'rose',
      ),
      OutfitPiecePresetData(
        scope: 'socks',
        garment: 'thighhighs',
        mainColor: 'cream',
        secondaryColor: 'rose',
        details: ['lace trim', 'bow'],
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'kitten heels',
        mainColor: 'rose',
        secondaryColor: 'gold',
      ),
    ],
    mainStyle: 'elegant',
    subStyle: 'ornate doll fashion',
    mood: 'romantic mood',
    occasion: 'date outfit',
  ),
  // 拉拉・萬聖節 -----------------------------------------------------------
  OutfitReferencePresetData(
    id: 'lala_halloween_black_red_pumpkin_witch',
    category: '拉拉・萬聖節',
    name: '拉拉・黑紅銀飾南瓜魔女',
    palette: '黑色 × 紅色 × 銀色',
    description: '黑紅天鵝絨迷你魔女洋裝搭連褲襪、銀飾與南瓜髮飾；適合作為拉拉的萬聖節南瓜主題造型。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'onepiece',
        garment: 'dress',
        mainColor: 'black',
        secondaryColor: 'red',
        detailColor: 'silver',
        cut: 'off-shoulder',
        fit: 'fitted',
        length: 'mini',
        materials: ['velvet', 'lace'],
        details: ['frills', 'lace trim', 'corset lacing', 'ribbon'],
        patterns: ['pumpkin print'],
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'witch hat',
        mainColor: 'black',
        secondaryColor: 'red',
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'pumpkin hair ornament',
        mainColor: 'red',
        secondaryColor: 'silver',
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'silver jewelry',
      ),
      OutfitPiecePresetData(
        scope: 'socks',
        garment: 'pantyhose',
        mainColor: 'black',
        secondaryColor: 'red',
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'platform shoes',
        mainColor: 'black',
        secondaryColor: 'silver',
      ),
    ],
    detailTags: ['pumpkin costume'],
    mainStyle: 'goth fashion',
    mood: 'mysterious mood',
    occasion: 'party outfit',
    ownerCharacterTags: ['lala_satalin_deviluke'],
    ownerCharacterLabel: '拉拉・撒塔琳・戴比路克',
  ),
  OutfitReferencePresetData(
    id: 'lala_halloween_crimson_vampire_miniskirt',
    category: '拉拉・萬聖節',
    name: '拉拉・黑紅吸血鬼哥德短裙',
    palette: '黑色 × 深紅色 × 銀色',
    description: '黑紅蕾絲上衣與迷你裙搭配連褲襪、銀飾和蝙蝠髮飾，呈現萬聖節吸血鬼哥德裝。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'top',
        garment: 'blouse',
        mainColor: 'black',
        secondaryColor: 'red',
        detailColor: 'silver',
        cut: 'off-shoulder',
        fit: 'fitted',
        length: 'waist length',
        materials: ['satin', 'lace'],
        details: ['lace trim', 'corset lacing', 'ribbon'],
      ),
      OutfitPiecePresetData(
        scope: 'skirt',
        garment: 'pleated skirt',
        mainColor: 'black',
        secondaryColor: 'red',
        detailColor: 'silver',
        fit: 'fitted',
        length: 'mini',
        materials: ['velvet', 'lace'],
        details: ['frills', 'lace trim', 'chains'],
        patterns: ['rose print'],
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'choker',
        mainColor: 'black',
        secondaryColor: 'silver',
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'bat hair ornament',
        mainColor: 'red',
        secondaryColor: 'silver',
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'silver jewelry',
      ),
      OutfitPiecePresetData(
        scope: 'socks',
        garment: 'pantyhose',
        mainColor: 'black',
        secondaryColor: 'red',
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'ankle strap heels',
        mainColor: 'black',
        secondaryColor: 'silver',
      ),
    ],
    detailTags: ['vampire costume'],
    mainStyle: 'goth fashion',
    mood: 'mysterious mood',
    occasion: 'party outfit',
    ownerCharacterTags: ['lala_satalin_deviluke'],
    ownerCharacterLabel: '拉拉・撒塔琳・戴比路克',
  ),
  OutfitReferencePresetData(
    id: 'lala_halloween_bandaged_mummy_miniskirt',
    category: '拉拉・萬聖節',
    name: '拉拉・黑紅繃帶木乃伊短裙',
    palette: '黑色 × 紅色 × 銀色',
    description: '黑紅貼身迷你裙裝疊加手臂、手腕與腿部繃帶，搭銀飾與厚底鞋的萬聖節木乃伊造型。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'top',
        garment: 'blouse',
        mainColor: 'black',
        secondaryColor: 'red',
        detailColor: 'silver',
        fit: 'fitted',
        length: 'waist length',
        materials: ['velvet'],
        details: ['straps', 'cutout', 'lace-up'],
      ),
      OutfitPiecePresetData(
        scope: 'skirt',
        garment: 'pleated skirt',
        mainColor: 'black',
        secondaryColor: 'red',
        detailColor: 'silver',
        fit: 'fitted',
        length: 'mini',
        materials: ['velvet'],
        details: ['frills', 'straps', 'chains'],
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'bandages',
        mainColor: 'black',
        secondaryColor: 'red',
      ),
      OutfitPiecePresetData(scope: 'accessory', garment: 'bandaged arm'),
      OutfitPiecePresetData(scope: 'accessory', garment: 'bandaged wrist'),
      OutfitPiecePresetData(scope: 'accessory', garment: 'bandaged leg'),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'pumpkin brooch',
        mainColor: 'red',
        secondaryColor: 'silver',
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'silver jewelry',
      ),
      OutfitPiecePresetData(
        scope: 'socks',
        garment: 'pantyhose',
        mainColor: 'black',
        secondaryColor: 'red',
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'lace-up boots',
        mainColor: 'black',
        secondaryColor: 'silver',
      ),
    ],
    detailTags: ['mummy costume'],
    mainStyle: 'goth fashion',
    mood: 'mysterious mood',
    occasion: 'party outfit',
    ownerCharacterTags: ['lala_satalin_deviluke'],
    ownerCharacterLabel: '拉拉・撒塔琳・戴比路克',
  ),
  OutfitReferencePresetData(
    id: 'lala_halloween_pumpkin_gothic_doll',
    category: '拉拉・萬聖節',
    name: '拉拉・黑紅南瓜哥德人偶',
    palette: '黑色 × 紅色 × 銀色',
    description: '黑紅天鵝絨迷你人偶裙以南瓜圖案、南瓜帽與銀飾點綴，搭配連褲襪和瑪莉珍鞋。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'onepiece',
        garment: 'cocktail dress',
        mainColor: 'black',
        secondaryColor: 'red',
        detailColor: 'silver',
        fit: 'fitted',
        length: 'mini',
        materials: ['velvet', 'lace'],
        details: ['ruffles', 'lace trim', 'bow', 'beading'],
        patterns: ['pumpkin print'],
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'pumpkin hat',
        mainColor: 'black',
        secondaryColor: 'red',
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'pumpkin earrings',
        mainColor: 'silver',
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'silver jewelry',
      ),
      OutfitPiecePresetData(
        scope: 'socks',
        garment: 'pantyhose',
        mainColor: 'black',
        secondaryColor: 'red',
        details: ['lace trim'],
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'mary janes',
        mainColor: 'black',
        secondaryColor: 'red',
      ),
    ],
    detailTags: ['pumpkin costume'],
    mainStyle: 'goth fashion',
    mood: 'mysterious mood',
    occasion: 'party outfit',
    ownerCharacterTags: ['lala_satalin_deviluke'],
    ownerCharacterLabel: '拉拉・撒塔琳・戴比路克',
  ),
  OutfitReferencePresetData(
    id: 'lala_halloween_spiderweb_gothic_witch',
    category: '拉拉・萬聖節',
    name: '拉拉・黑紅蛛網哥德魔女',
    palette: '黑色 × 紅色 × 銀色',
    description: '黑紅蛛網蕾絲上衣與迷你裙搭連褲襪、銀飾、巫師帽與蝙蝠髮飾的萬聖節哥德魔女造型。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'top',
        garment: 'blouse',
        mainColor: 'black',
        secondaryColor: 'red',
        detailColor: 'silver',
        cut: 'off-shoulder',
        fit: 'fitted',
        length: 'waist length',
        materials: ['lace', 'velvet'],
        details: ['frills', 'lace trim', 'ribbon'],
        patterns: ['spider web print'],
      ),
      OutfitPiecePresetData(
        scope: 'skirt',
        garment: 'pleated skirt',
        mainColor: 'black',
        secondaryColor: 'red',
        detailColor: 'silver',
        fit: 'fitted',
        length: 'mini',
        materials: ['velvet', 'lace'],
        details: ['frills', 'lace trim', 'chains'],
        patterns: ['spider web print'],
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'witch hat',
        mainColor: 'black',
        secondaryColor: 'red',
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'bat hair ornament',
        mainColor: 'black',
        secondaryColor: 'silver',
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'silver jewelry',
      ),
      OutfitPiecePresetData(
        scope: 'socks',
        garment: 'pantyhose',
        mainColor: 'black',
        secondaryColor: 'red',
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'platform shoes',
        mainColor: 'black',
        secondaryColor: 'silver',
      ),
    ],
    detailTags: ['halloween costume'],
    mainStyle: 'goth fashion',
    mood: 'mysterious mood',
    occasion: 'party outfit',
    ownerCharacterTags: ['lala_satalin_deviluke'],
    ownerCharacterLabel: '拉拉・撒塔琳・戴比路克',
  ),
  // 金色闇・萬聖節 ---------------------------------------------------------
  OutfitReferencePresetData(
    id: 'yami_halloween_black_gold_bandaged_mummy_miniskirt',
    category: '金色闇・萬聖節',
    name: '金色闇・黑金繃帶木乃伊短裙',
    palette: '黑色 × 金色 × 銀色',
    description: '以拉拉黑紅繃帶木乃伊短裙為基礎，改成黑金貼身迷你裙裝、金色繃帶與銀飾，適合金色闇的萬聖節造型。',
    pieces: [
      OutfitPiecePresetData(
        scope: 'top',
        garment: 'blouse',
        mainColor: 'black',
        secondaryColor: 'gold',
        detailColor: 'silver',
        fit: 'fitted',
        length: 'waist length',
        materials: ['velvet'],
        details: ['straps', 'cutout', 'lace-up'],
      ),
      OutfitPiecePresetData(
        scope: 'skirt',
        garment: 'pleated skirt',
        mainColor: 'black',
        secondaryColor: 'gold',
        detailColor: 'silver',
        fit: 'fitted',
        length: 'mini',
        materials: ['velvet'],
        details: ['frills', 'straps', 'chains'],
      ),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'bandages',
        mainColor: 'black',
        secondaryColor: 'gold',
      ),
      OutfitPiecePresetData(scope: 'accessory', garment: 'bandaged arm'),
      OutfitPiecePresetData(scope: 'accessory', garment: 'bandaged wrist'),
      OutfitPiecePresetData(scope: 'accessory', garment: 'bandaged leg'),
      OutfitPiecePresetData(
        scope: 'accessory',
        garment: 'pumpkin brooch',
        mainColor: 'gold',
        secondaryColor: 'silver',
      ),
      OutfitPiecePresetData(scope: 'accessory', garment: 'silver jewelry'),
      OutfitPiecePresetData(
        scope: 'socks',
        garment: 'pantyhose',
        mainColor: 'black',
        secondaryColor: 'gold',
      ),
      OutfitPiecePresetData(
        scope: 'shoes',
        garment: 'lace-up boots',
        mainColor: 'black',
        secondaryColor: 'silver',
      ),
    ],
    detailTags: ['mummy costume'],
    mainStyle: 'goth fashion',
    mood: 'mysterious mood',
    occasion: 'party outfit',
    ownerCharacterTags: ['konjiki no yami'],
    ownerCharacterLabel: '金色闇',
  ),
  // 大圖書館的牧羊人 ---------------------------------------------------------
  // These character-specific looks are deliberately kept as ordered unified
  // phrases.  Each visible section may be disabled after applying, so users
  // can retain the canonical silhouette while removing an outer layer, socks,
  // shoes, or an accessory without breaking the remaining outfit.
  OutfitReferencePresetData(
    id: 'daitoshokan_fujimiya_sakuya_cream_sage_homewear',
    category: '大圖書館・藤宮朔夜',
    name: '藤宮朔夜・奶油綠居家睡裙',
    palette: '奶油色 × 白色 × 鼠尾草綠',
    description: '奶油色蕾絲睡裙、淡鼠尾草綠針織開襟衫與室內拖鞋的柔和居家造型；可單獨取消睡裙、外套、襪子、鞋子或胸前飾帶。',
    pieces: const <OutfitPiecePresetData>[],
    unifiedPhraseZh: '藤宮朔夜・奶油綠居家睡裙',
    unifiedPhraseEn:
        'sleepwear, loungewear, cream nightgown, white soft pajama dress, high soft neckline, lace-trimmed neckline, frilled chest trim, long sleeves, soft cuffs, light sage-green chest ribbon, small bow detail, light sage-green knit cardigan, loose home cardigan, soft layered hem, frilled hem, cream thighhigh socks, brown house slippers',
    unifiedPhraseSections: const <OutfitUnifiedPhraseSectionData>[
      OutfitUnifiedPhraseSectionData(
        id: 'silhouette',
        zh: '睡裙輪廓',
        en: 'sleepwear, loungewear, cream nightgown, white soft pajama dress, soft layered hem, frilled hem',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'upper',
        zh: '領口／袖口／外套',
        en: 'high soft neckline, lace-trimmed neckline, frilled chest trim, long sleeves, soft cuffs, light sage-green knit cardigan, loose home cardigan',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'accessory',
        zh: '胸前飾帶',
        en: 'light sage-green ribbon at the chest, small bow detail',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'legwear',
        zh: '襪類',
        en: 'cream thighhigh socks',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'footwear',
        zh: '室內鞋',
        en: 'brown house slippers',
      ),
    ],
    ownerCharacterTags: ['fujimiya sakuya'],
    ownerCharacterLabel: '藤宮朔夜',
  ),
  OutfitReferencePresetData(
    id: 'daitoshokan_toki_nozomi_pink_plaid_blazer',
    category: '大圖書館・土岐野乃美',
    name: '土岐野乃美・粉紅紅格紋正裝裙',
    palette: '白色 × 粉紅色 × 紅色 × 黑色',
    description: '白襯衫、淡粉邊正式西裝外套、紅格紋領帶與百褶裙，搭配黑色長襪的整齊正裝造型；各部位可獨立關閉。',
    pieces: const <OutfitPiecePresetData>[],
    unifiedPhraseZh: '土岐野乃美・粉紅紅格紋正裝裙',
    unifiedPhraseEn:
        'formal blazer outfit, white collared shirt, white dress shirt, light pink-trimmed blazer, contrast piping, fitted blazer, red plaid necktie, red checkered tie, red plaid pleated skirt, red checkered skirt, black thighhighs',
    unifiedPhraseSections: const <OutfitUnifiedPhraseSectionData>[
      OutfitUnifiedPhraseSectionData(
        id: 'upper',
        zh: '襯衫與西裝外套',
        en: 'formal blazer outfit, white collared shirt, white dress shirt, light pink-trimmed blazer, contrast piping, fitted blazer',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'accessory',
        zh: '頸部領帶',
        en: 'red plaid necktie, red checkered tie',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'lower',
        zh: '紅格紋百褶裙',
        en: 'red plaid pleated skirt, red checkered skirt',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'legwear',
        zh: '黑色長襪',
        en: 'black thighhighs',
      ),
    ],
    ownerCharacterTags: ['toki nozomi'],
    ownerCharacterLabel: '土岐野乃美',
  ),
  OutfitReferencePresetData(
    id: 'daitoshokan_suzuki_kana_blue_white_waitress',
    category: '大圖書館・鈴木佳奈',
    name: '鈴木佳奈・藍白餐廳服務制服',
    palette: '白色 × 深藍色 × 淺藍色 × 深棕色',
    description: '藍白荷葉領上衣、格紋領結、深藍腰身、百褶裙與白色圍裙的餐廳服務造型；可分別保留或移除每個服裝區域。',
    pieces: const <OutfitPiecePresetData>[],
    unifiedPhraseZh: '鈴木佳奈・藍白餐廳服務制服',
    unifiedPhraseEn:
        'restaurant waitress outfit, elegant restaurant uniform, blue and white uniform, white frilled blouse, high frilled collar, frilled collar edge, frilled front trim, slightly puffed sleeves, frilled sleeve openings, blue ribbon details at sleeve openings, large blue plaid bowtie at the neck, blue checkered neck ribbon, dark fitted waist corset, dark navy corset, front-laced corset, structured waist panel, subtle gold decorative details, blue flared skirt, deep blue pleated skirt, softly flared skirt silhouette, white frilled skirt trim, white waist apron, white restaurant apron, frilled apron edge, deep navy over-knee stockings, dark brown mary jane shoes, single instep strap, polished leather shoes',
    unifiedPhraseSections: const <OutfitUnifiedPhraseSectionData>[
      OutfitUnifiedPhraseSectionData(
        id: 'upper',
        zh: '荷葉領上衣與袖口',
        en: 'restaurant waitress outfit, elegant restaurant uniform, blue and white uniform, white frilled blouse, high frilled collar, frilled collar edge, frilled front trim, slightly puffed sleeves, frilled sleeve openings, blue ribbon details at sleeve openings',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'accessory',
        zh: '領結與腰身裝飾',
        en: 'large blue plaid bowtie at the neck, blue checkered neck ribbon, dark fitted waist corset, dark navy corset, front-laced corset, structured waist panel, subtle gold decorative details',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'lower',
        zh: '藍色百褶裙與圍裙',
        en: 'blue flared skirt, deep blue pleated skirt, softly flared skirt silhouette, white frilled skirt trim, white waist apron, white restaurant apron, frilled apron edge',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'legwear',
        zh: '深藍過膝襪',
        en: 'deep navy over-knee stockings',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'footwear',
        zh: '深棕瑪莉珍鞋',
        en: 'dark brown mary jane shoes, single instep strap, polished leather shoes',
      ),
    ],
    ownerCharacterTags: ['suzuki kana'],
    ownerCharacterLabel: '鈴木佳奈',
  ),
  // 嬉野紗弓實 ---------------------------------------------------------------
  // These references intentionally use unified, independently removable
  // sections. This keeps each coordinated look together while allowing the
  // wearer to remove a hat, outer layer, legwear, or shoes afterwards.
  OutfitReferencePresetData(
    id: 'daitoshokan_ureshino_sayumi_pink_beret_spring_floral',
    category: '大圖書館・嬉野紗弓實',
    name: '嬉野紗弓實・粉紅貝雷春日花裙',
    palette: '柔粉色 × 象牙白 × 淺粉紅 × 棕色',
    description: '粉紅貝雷、奶油麻花針織開襟衫、白色荷葉領上衣與粉紅花卉傘裙的春日休閒造型；各部位皆可單獨關閉。',
    pieces: const <OutfitPiecePresetData>[],
    unifiedPhraseZh: '嬉野紗弓實・粉紅貝雷春日花裙',
    unifiedPhraseEn:
        'soft pink beret, small ribbon on beret, spring casual outfit, soft feminine casual outfit, cream cable-knit cardigan, ivory cardigan, buttoned knit cardigan, white frilled blouse, frilled collar, pink ribbon bow at the neck, pink floral skirt, light pink flared skirt, floral print skirt, white frilled skirt hem, white ankle socks, frilled ankle socks, brown loafers, rounded toe shoes',
    unifiedPhraseSections: const <OutfitUnifiedPhraseSectionData>[
      OutfitUnifiedPhraseSectionData(
        id: 'headwear',
        zh: '粉紅貝雷與緞帶',
        en: 'soft pink beret, small ribbon on beret',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'upper',
        zh: '針織開襟衫與荷葉領上衣',
        en: 'spring casual outfit, soft feminine casual outfit, cream cable-knit cardigan, ivory cardigan, buttoned knit cardigan, white frilled blouse, frilled collar',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'accessory',
        zh: '粉紅頸部蝴蝶結',
        en: 'pink ribbon bow at the neck',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'lower',
        zh: '粉紅花卉傘裙',
        en: 'pink floral skirt, light pink flared skirt, floral print skirt, white frilled skirt hem',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'legwear',
        zh: '白色荷葉邊短襪',
        en: 'white ankle socks, frilled ankle socks',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'footwear',
        zh: '棕色圓頭樂福鞋',
        en: 'brown loafers, rounded toe shoes',
      ),
    ],
    ownerCharacterTags: ['ureshino sayumi'],
    ownerCharacterLabel: '嬉野紗弓實',
  ),
  OutfitReferencePresetData(
    id: 'daitoshokan_ureshino_sayumi_straw_hat_summer_sundress',
    category: '大圖書館・嬉野紗弓實',
    name: '嬉野紗弓實・草帽綠緞帶白色夏日裙',
    palette: '白色 × 草綠色 × 花卉色彩',
    description: '寬簷花飾草帽、白色細肩帶夏日洋裝與綠色腰間蝴蝶結的清爽夏日造型；帽子、洋裝、腰飾與涼鞋可分別調整。',
    pieces: const <OutfitPiecePresetData>[],
    unifiedPhraseZh: '嬉野紗弓實・草帽綠緞帶白色夏日裙',
    unifiedPhraseEn:
        'wide-brim straw hat, straw sun hat, flower-decorated hat, green ribbon on hat, summer casual outfit, light summer dress, white sundress, white sleeveless dress, thin shoulder straps, frilled neckline, gathered bodice, green waist ribbon, large green bow at the waist, floral print, small green floral pattern, layered skirt, soft flared skirt, frilled skirt hem, white sandals, flower-decorated sandals, ankle strap sandals',
    unifiedPhraseSections: const <OutfitUnifiedPhraseSectionData>[
      OutfitUnifiedPhraseSectionData(
        id: 'headwear',
        zh: '花飾草帽與綠色緞帶',
        en: 'wide-brim straw hat, straw sun hat, flower-decorated hat, green ribbon on hat',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'upper',
        zh: '白色細肩帶洋裝上身',
        en: 'summer casual outfit, light summer dress, white sundress, white sleeveless dress, thin shoulder straps, frilled neckline, gathered bodice',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'accessory',
        zh: '綠色腰間蝴蝶結',
        en: 'green waist ribbon, large green bow at the waist',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'lower',
        zh: '花卉層次傘裙',
        en: 'floral print, small green floral pattern, layered skirt, soft flared skirt, frilled skirt hem',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'footwear',
        zh: '花飾繫帶涼鞋',
        en: 'white sandals, flower-decorated sandals, ankle strap sandals',
      ),
    ],
    ownerCharacterTags: ['ureshino sayumi'],
    ownerCharacterLabel: '嬉野紗弓實',
  ),
  OutfitReferencePresetData(
    id: 'daitoshokan_ureshino_sayumi_navy_beret_cafe_date',
    category: '大圖書館・嬉野紗弓實',
    name: '嬉野紗弓實・深藍貝雷咖啡約會裙',
    palette: '深藍色 × 白色 × 藍灰色 × 金色',
    description: '深藍貝雷、白荷葉領上衣、金扣短版針織外套與藍灰格紋百褶裙的咖啡約會造型；肩包、襪子與鞋履可獨立切換。',
    pieces: const <OutfitPiecePresetData>[],
    unifiedPhraseZh: '嬉野紗弓實・深藍貝雷咖啡約會裙',
    unifiedPhraseEn:
        'navy beret, dark blue beret, cafe date outfit, elegant casual outfit, classic feminine outfit, navy cropped cardigan, dark blue cropped cardigan, white piping, gold buttons, white frilled blouse, high frilled collar, navy ribbon bow at the neck, blue-gray plaid skirt, gray-blue pleated skirt, checkered skirt, navy shoulder bag, small structured handbag, white ankle socks, frilled ankle socks, navy mary jane shoes, ribbon strap shoes, rounded toe shoes',
    unifiedPhraseSections: const <OutfitUnifiedPhraseSectionData>[
      OutfitUnifiedPhraseSectionData(
        id: 'headwear',
        zh: '深藍貝雷帽',
        en: 'navy beret, dark blue beret',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'upper',
        zh: '金扣針織外套與荷葉領上衣',
        en: 'cafe date outfit, elegant casual outfit, classic feminine outfit, navy cropped cardigan, dark blue cropped cardigan, white piping, gold buttons, white frilled blouse, high frilled collar',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'accessory',
        zh: '深藍頸部蝴蝶結與肩包',
        en: 'navy ribbon bow at the neck, navy shoulder bag, small structured handbag',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'lower',
        zh: '藍灰格紋百褶裙',
        en: 'blue-gray plaid skirt, gray-blue pleated skirt, checkered skirt',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'legwear',
        zh: '白色荷葉邊短襪',
        en: 'white ankle socks, frilled ankle socks',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'footwear',
        zh: '深藍蝴蝶結瑪莉珍鞋',
        en: 'navy mary jane shoes, ribbon strap shoes, rounded toe shoes',
      ),
    ],
    ownerCharacterTags: ['ureshino sayumi'],
    ownerCharacterLabel: '嬉野紗弓實',
  ),
  OutfitReferencePresetData(
    id: 'daitoshokan_ureshino_sayumi_white_beret_red_plaid_daily',
    category: '大圖書館・嬉野紗弓實',
    name: '嬉野紗弓實・白貝雷深紅格紋日常裙',
    palette: '白色 × 淺米色 × 深紅色 × 黑色',
    description: '白色緞帶貝雷、淺米色開襟衫、白色荷葉上衣與深紅格紋百褶裙的端莊日常造型；可單獨移除帽子、領結、裙子、襪子或鞋子。',
    pieces: const <OutfitPiecePresetData>[],
    unifiedPhraseZh: '嬉野紗弓實・白貝雷深紅格紋日常裙',
    unifiedPhraseEn:
        'white beret, beret with ribbon, small white hat, casual outfit, neat feminine outfit, modest casual fashion, light beige cardigan, soft cream cardigan, white blouse, frilled blouse collar, frilled front trim, dark red ribbon, plaid ribbon bow, neck ribbon, pleated skirt, dark red plaid skirt, checkered skirt, black thighhighs, brown loafers, rounded toe shoes',
    unifiedPhraseSections: const <OutfitUnifiedPhraseSectionData>[
      OutfitUnifiedPhraseSectionData(
        id: 'headwear',
        zh: '白色緞帶貝雷帽',
        en: 'white beret, beret with ribbon, small white hat',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'upper',
        zh: '米色開襟衫與白色荷葉上衣',
        en: 'casual outfit, neat feminine outfit, modest casual fashion, light beige cardigan, soft cream cardigan, white blouse, frilled blouse collar, frilled front trim',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'accessory',
        zh: '深紅格紋頸部緞帶',
        en: 'dark red ribbon, plaid ribbon bow, neck ribbon',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'lower',
        zh: '深紅格紋百褶裙',
        en: 'pleated skirt, dark red plaid skirt, checkered skirt',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'legwear',
        zh: '黑色大腿襪',
        en: 'black thighhighs',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'footwear',
        zh: '棕色圓頭樂福鞋',
        en: 'brown loafers, rounded toe shoes',
      ),
    ],
    ownerCharacterTags: ['ureshino sayumi'],
    ownerCharacterLabel: '嬉野紗弓實',
  ),
  OutfitReferencePresetData(
    id: 'daitoshokan_ureshino_sayumi_white_beret_red_plaid_date',
    category: '大圖書館・嬉野紗弓實',
    name: '嬉野紗弓實・白貝雷深紅格紋約會裙',
    palette: '白色 × 奶油色 × 深紅色 × 黑色',
    description: '白貝雷、奶油針織開襟衫、頸部大蝴蝶結與深紅格紋傘裙的優雅約會搭配；服裝部位保留獨立開關。',
    pieces: const <OutfitPiecePresetData>[],
    unifiedPhraseZh: '嬉野紗弓實・白貝雷深紅格紋約會裙',
    unifiedPhraseEn:
        'white beret, beret with ribbon, small white hat, romantic date outfit, sweet feminine fashion, soft elegant outfit, off-white knit cardigan, cream cardigan, light blouse, frilled collar blouse, large ribbon bow at the neckline, dark red bow, above-knee pleated skirt, dark red plaid skirt, soft flared skirt, black thighhighs, semi-opaque black stockings, brown loafers, strap loafers',
    unifiedPhraseSections: const <OutfitUnifiedPhraseSectionData>[
      OutfitUnifiedPhraseSectionData(
        id: 'headwear',
        zh: '白色緞帶貝雷帽',
        en: 'white beret, beret with ribbon, small white hat',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'upper',
        zh: '奶油針織開襟衫與荷葉領上衣',
        en: 'romantic date outfit, sweet feminine fashion, soft elegant outfit, off-white knit cardigan, cream cardigan, light blouse, frilled collar blouse',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'accessory',
        zh: '深紅大蝴蝶結',
        en: 'large ribbon bow at the neckline, dark red bow',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'lower',
        zh: '深紅格紋傘裙',
        en: 'above-knee pleated skirt, dark red plaid skirt, soft flared skirt',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'legwear',
        zh: '半透明黑色長襪',
        en: 'black thighhighs, semi-opaque black stockings',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'footwear',
        zh: '棕色繫帶樂福鞋',
        en: 'brown loafers, strap loafers',
      ),
    ],
    ownerCharacterTags: ['ureshino sayumi'],
    ownerCharacterLabel: '嬉野紗弓實',
  ),
  OutfitReferencePresetData(
    id: 'daitoshokan_ureshino_sayumi_white_beret_red_plaid_winter',
    category: '大圖書館・嬉野紗弓實',
    name: '嬉野紗弓實・白貝雷深紅格紋冬日裙',
    palette: '白色 × 米色 × 深紅色 × 黑色 × 深棕色',
    description: '白貝雷、柔米色開襟衫、奶油長袖荷葉上衣與較長的深紅格紋層次裙，搭配不透明黑襪與深棕樂福鞋。',
    pieces: const <OutfitPiecePresetData>[],
    unifiedPhraseZh: '嬉野紗弓實・白貝雷深紅格紋冬日裙',
    unifiedPhraseEn:
        'white beret, beret with ribbon, small white hat, autumn winter outfit, layered casual outfit, warm feminine outfit, soft beige cardigan, long-sleeved cream blouse, high frilled collar, frilled blouse front, dark red neck ribbon, plaid ribbon bow, dark red plaid pleated skirt, slightly longer skirt, layered skirt silhouette, black thighhighs, opaque black stockings, dark brown loafers, classic loafers',
    unifiedPhraseSections: const <OutfitUnifiedPhraseSectionData>[
      OutfitUnifiedPhraseSectionData(
        id: 'headwear',
        zh: '白色緞帶貝雷帽',
        en: 'white beret, beret with ribbon, small white hat',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'upper',
        zh: '米色開襟衫與奶油長袖上衣',
        en: 'autumn winter outfit, layered casual outfit, warm feminine outfit, soft beige cardigan, long-sleeved cream blouse, high frilled collar, frilled blouse front',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'accessory',
        zh: '深紅格紋頸部緞帶',
        en: 'dark red neck ribbon, plaid ribbon bow',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'lower',
        zh: '較長的深紅格紋層次裙',
        en: 'dark red plaid pleated skirt, slightly longer skirt, layered skirt silhouette',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'legwear',
        zh: '不透明黑色長襪',
        en: 'black thighhighs, opaque black stockings',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'footwear',
        zh: '深棕經典樂福鞋',
        en: 'dark brown loafers, classic loafers',
      ),
    ],
    ownerCharacterTags: ['ureshino sayumi'],
    ownerCharacterLabel: '嬉野紗弓實',
  ),
  OutfitReferencePresetData(
    id: 'daitoshokan_ureshino_sayumi_white_beret_red_plaid_doll',
    category: '大圖書館・嬉野紗弓實',
    name: '嬉野紗弓實・白貝雷深紅格紋人偶裙',
    palette: '白色 × 奶油色 × 深紅色 × 黑色 × 棕色',
    description: '白貝雷、奶油荷葉上衣、大型深紅蝴蝶結與深紅格紋傘裙的人偶感經典搭配；每個服裝部位皆可自由保留或取消。',
    pieces: const <OutfitPiecePresetData>[],
    unifiedPhraseZh: '嬉野紗弓實・白貝雷深紅格紋人偶裙',
    unifiedPhraseEn:
        'white beret, beret with ribbon, small white hat, sweet doll-like outfit, sweet feminine fashion, soft classic outfit, cream blouse, frilled collar, frilled chest trim, ruffled blouse details, large dark red ribbon bow, plaid neck bow, dark red plaid pleated skirt, soft flared skirt, classic feminine skirt, black thighhighs, black stockings, brown loafers, polished loafers',
    unifiedPhraseSections: const <OutfitUnifiedPhraseSectionData>[
      OutfitUnifiedPhraseSectionData(
        id: 'headwear',
        zh: '白色緞帶貝雷帽',
        en: 'white beret, beret with ribbon, small white hat',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'upper',
        zh: '奶油荷葉上衣',
        en: 'sweet doll-like outfit, sweet feminine fashion, soft classic outfit, cream blouse, frilled collar, frilled chest trim, ruffled blouse details',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'accessory',
        zh: '大型深紅格紋蝴蝶結',
        en: 'large dark red ribbon bow, plaid neck bow',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'lower',
        zh: '深紅格紋人偶傘裙',
        en: 'dark red plaid pleated skirt, soft flared skirt, classic feminine skirt',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'legwear',
        zh: '黑色長襪',
        en: 'black thighhighs, black stockings',
      ),
      OutfitUnifiedPhraseSectionData(
        id: 'footwear',
        zh: '棕色亮面樂福鞋',
        en: 'brown loafers, polished loafers',
      ),
    ],
    ownerCharacterTags: ['ureshino sayumi'],
    ownerCharacterLabel: '嬉野紗弓實',
  ),
];
