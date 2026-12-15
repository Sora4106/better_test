part of 'catalog_data.dart';

// The V anime's official character pages and published setting sheets are the
// reference for the core cast. Appearance phrases describe the usual design;
// costumes and equipment remain independently selectable.
CatalogCharacter _dateALiveCharacter(
  String id,
  String zh,
  String en,
  String tag,
  List<List<String>> features,
) =>
    CatalogCharacter(
      id: 'date_a_live_$id',
      animeZh: '約會大作戰',
      animeEn: 'Date A Live',
      animeTag: 'date_a_live',
      characterZh: zh,
      characterEn: en,
      characterTag: tag,
      traits: [
        for (var i = 0; i < features.length; i++)
          _trait('dal_${id}_$i', features[i][0], features[i][1]),
      ],
    );

final dateALiveCharacters = <CatalogCharacter>[
  _dateALiveCharacter('shido', '五河士道', 'Shido Itsuka', 'itsuka shidou', [
    ['藍色短髮', 'short blue hair'],
    ['棕色眼睛', 'brown eyes'],
  ]),
  _dateALiveCharacter('tohka', '夜刀神十香', 'Tohka Yatogami', 'yatogami tohka', [
    ['深紫色長髮', 'very long dark purple hair'],
    ['紫色眼睛', 'purple eyes'],
    ['齊瀏海', 'straight bangs'],
    ['長鬢髮', 'long sidelocks'],
  ]),
  _dateALiveCharacter(
      'origami', '鳶一折紙', 'Origami Tobiichi', 'tobiichi origami', [
    ['銀白色短髮', 'short silver hair'],
    ['短鮑伯髮', 'bob cut'],
    ['藍色眼睛', 'blue eyes'],
    ['髮夾', 'hairclip'],
  ]),
  _dateALiveCharacter('kotori', '五河琴里', 'Kotori Itsuka', 'itsuka kotori', [
    ['紅髮', 'red hair'],
    ['雙馬尾', 'twintails'],
    ['紅色眼睛', 'red eyes'],
    ['髮帶', 'hair ribbon'],
    ['呆毛', 'ahoge'],
    ['極長髮', 'very long hair'],
  ]),
  _dateALiveCharacter(
      'yoshino', '四糸乃', 'Yoshino Himekawa', 'yoshino (date a live)', [
    ['姬川四糸乃', 'himekawa yoshino'],
    ['藍色長髮', 'long blue hair'],
    ['柔和蔚藍髮', 'soft azure blue hair'],
    ['淺藍髮', 'light blue hair'],
    ['飄逸藍髮', 'flowing blue hair'],
    ['層次髮', 'layered hair'],
    ['柔和波浪髮', 'gently wavy hair'],
    ['柔捲髮尾', 'softly curled hair ends'],
    ['及肩側邊層次髮', 'shoulder-length side layers'],
    ['長臉側鬢髮', 'long face-framing sidelocks'],
    ['柔和不齊瀏海', 'soft uneven bangs'],
    ['細碎瀏海', 'wispy bangs'],
    ['不對稱瀏海', 'asymmetrical bangs'],
    ['眼間髮', 'hair between eyes'],
    ['額前細髮', 'delicate forehead hair strands'],
    ['柔順飄逸髮', 'smooth flowing hair'],
    ['淡青色髮絲挑染', 'subtle cyan hair highlights'],
    ['柔和藍髮漸層', 'soft blue hair gradient'],
    ['自然蓬鬆髮量', 'natural hair volume'],
    ['藍色大眼', 'large blue eyes'],
    ['清澈藍寶石色眼睛', 'clear sapphire blue eyes'],
    ['明亮蔚藍虹膜', 'bright azure irises'],
    ['精緻動畫眼睛', 'detailed anime eyes'],
    ['精緻藍色虹膜', 'detailed blue irises'],
    ['纖細睫毛', 'delicate eyelashes'],
    ['柔和眉毛', 'soft eyebrows'],
    ['白皙肌膚', 'fair skin'],
    ['平滑膚質', 'smooth complexion'],
    ['柔和圓臉', 'softly rounded face'],
    ['精緻下巴', 'delicate chin'],
    ['自然粉唇', 'natural pink lips'],
    ['精緻五官', 'delicate facial features'],
  ]),
  _dateALiveCharacter('kurumi', '時崎狂三', 'Kurumi Tokisaki', 'tokisaki kurumi', [
    ['黑色長髮', 'long black hair'],
    ['不對稱雙馬尾', 'asymmetrical twintails'],
    ['紅色右眼', 'red right eye'],
    ['金色時鐘左眼', 'golden clock left eye'],
    ['頭髮遮住左眼', 'hair over left eye'],
  ]),
  _dateALiveCharacter('kaguya', '八舞耶俱矢', 'Kaguya Yamai', 'yamai kaguya', [
    ['橘色長髮', 'long orange hair'],
    ['藍色眼睛', 'blue eyes'],
    ['盤起的編髮', 'braided updo'],
  ]),
  _dateALiveCharacter('yuzuru', '八舞夕弦', 'Yuzuru Yamai', 'yamai yuzuru', [
    ['橘色長髮', 'long orange hair'],
    ['藍色眼睛', 'blue eyes'],
    ['側辮', 'side braid'],
  ]),
  _dateALiveCharacter('miku', '誘宵美九', 'Miku Izayoi', 'izayoi miku', [
    ['淡靛紫色長髮', 'long light indigo hair'],
    ['銀色眼睛', 'silver eyes'],
    ['花形髮飾', 'flower hair ornament'],
  ]),
  _dateALiveCharacter('natsumi', '七罪', 'Natsumi', 'natsumi (date a live)', [
    ['綠色長髮', 'long green hair'],
    ['綠色眼睛', 'green eyes'],
  ]),
  _dateALiveCharacter('nia', '本條二亞', 'Nia Honjou', 'honjou nia', [
    ['灰色短髮', 'short gray hair'],
    ['藍綠色眼睛', 'turquoise eyes'],
  ]),
  _dateALiveCharacter(
      'mukuro', '星宮六喰', 'Mukuro Hoshimiya', 'hoshimiya mukuro', [
    ['金色極長髮', 'very long blonde hair'],
    ['琥珀色眼睛', 'amber eyes'],
    ['長辮子', 'long braid'],
  ]),
  _dateALiveCharacter('mio', '崇宮澪', 'Mio Takamiya', 'takamiya mio', [
    ['淡藍色長髮', 'long pale blue hair'],
    ['藍色眼睛', 'blue eyes'],
  ]),
  _dateALiveCharacter('reine', '村雨令音', 'Reine Murasame', 'murasame reine', [
    ['淡藍色長髮', 'long pale blue hair'],
    ['側馬尾', 'side ponytail'],
    ['藍色眼睛', 'blue eyes'],
    ['慵懶睡眼', 'sleepy eyes'],
  ]),
  _dateALiveCharacter(
      'ellen', '艾蓮・米拉・梅瑟斯', 'Ellen Mira Mathers', 'ellen mira mathers', [
    ['淡金色長髮', 'long light blonde hair'],
    ['紫色眼睛', 'purple eyes'],
  ]),
  _dateALiveCharacter('mana', '崇宮真那', 'Mana Takamiya', 'takamiya mana', [
    ['藍色長髮', 'long blue hair'],
    ['馬尾', 'ponytail'],
    ['棕色眼睛', 'brown eyes'],
    ['左眼下的痣', 'mole under left eye'],
  ]),
  _dateALiveCharacter('ryouko', '日下部燎子', 'Ryouko Kusakabe', 'kusakabe ryouko', [
    ['黑色長髮', 'long black hair'],
    ['馬尾', 'ponytail'],
    ['黑色眼睛', 'black eyes'],
  ]),
  _dateALiveCharacter('westcott', '艾薩克・雷・佩勒姆・威斯考特', 'Isaac Ray Pelham Westcott',
      'isaac ray pelham westcott', [
    ['深灰金髮', 'dark ash blond hair'],
    ['灰藍色眼睛', 'dull blue eyes'],
    ['銳利眼神', 'sharp eyes'],
    ['蒼白肌膚', 'pale skin'],
  ]),
  _dateALiveCharacter('mayuri', '萬由里', 'Mayuri', 'mayuri (date a live)', [
    ['金色長髮', 'long blonde hair'],
    ['側馬尾', 'side ponytail'],
    ['深粉色眼睛', 'deep pink eyes'],
  ]),
  _dateALiveCharacter('artemisia', '阿爾提米希亞・貝爾・阿修克羅夫特',
      'Artemisia Bell Ashcroft', 'artemisia bell ashcroft', [
    ['金色長髮', 'long blonde hair'],
    ['半編髮', 'partially braided hair'],
    ['藍色眼睛', 'blue eyes'],
  ]),
  _dateALiveCharacter('mikie', '岡峰美紀惠', 'Mikie Okamine', 'okamine mikie', [
    ['棕色髮', 'brown hair'],
    ['雙馬尾', 'twintails'],
    ['棕色眼睛', 'brown eyes'],
  ]),
  _dateALiveCharacter(
      'kannazuki', '神無月恭平', 'Kyouhei Kannazuki', 'kannazuki kyouhei', [
    ['金色長髮', 'long blonde hair'],
    ['淺棕色眼睛', 'light brown eyes'],
  ]),
];
