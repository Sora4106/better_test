import 'pose_detail_translation.dart';

/// Converts the supplied pose-kit clauses into readable descriptions. Clauses
/// that are not covered stay in English instead of guessing a different pose.
String describeAttachedPose(String prompt) {
  final translated = <String>[];
  final untranslated = <String>[];
  for (final raw in prompt.split(',')) {
    final part = raw.trim();
    if (part.isEmpty) continue;
    final zh = _translatePoseClause(part.toLowerCase()) ??
        translatePoseDetail(part.toLowerCase());
    if (zh == null) {
      untranslated.add(part);
    } else if (!translated.contains(zh)) {
      translated.add(zh);
    }
  }
  final result = StringBuffer();
  if (translated.isNotEmpty) result.write('${translated.join('，')}。');
  if (untranslated.isNotEmpty) {
    result.write('其他細節（英文原文）：${untranslated.join('，')}。');
  }
  return result.toString();
}

/// Prefer concrete hand, body, leg and object details over camera direction
/// when constructing a compact title. The full description remains visible.
String summarizeAttachedPose(String prompt) {
  final parts = prompt.split(',').map((part) => part.trim()).toList();
  final choices = <({int index, int priority, String text})>[];
  for (var i = 0; i < parts.length; i++) {
    final part = parts[i].toLowerCase();
    final text = _translatePoseClause(part) ?? translatePoseDetail(part);
    if (text == null || text.isEmpty || text.length > 38) continue;
    if (const {
      'standing',
      'standing pose',
      'sitting',
      'seated',
      'kneeling',
      'lying',
      'standing confidently'
    }.contains(part)) continue;
    final priority = RegExp(
                r'\b(?:holding|hugging|clutching|hand|hands|palm|palms|finger|fingers|arm|arms|elbow|elbows|forearm|forearms|bird|cat|kitten|dog|puppy|pillow|cushion|plush)\b')
            .hasMatch(part)
        ? 0
        : RegExp(r'\b(?:sitting|kneeling|lying|standing|seated|cross-legged|reclining|walking|crouched|squatting|leaning|perching)\b')
                .hasMatch(part)
            ? 1
            : RegExp(r'\b(?:knee|knees|leg|legs|foot|feet|head|torso|gazing|looking)\b')
                    .hasMatch(part)
                ? 2
                : 3;
    choices.add((index: i, priority: priority, text: text));
  }
  choices.sort((a, b) {
    final byPriority = a.priority.compareTo(b.priority);
    return byPriority != 0 ? byPriority : a.index.compareTo(b.index);
  });
  return choices.map((choice) => choice.text).toSet().take(3).join('／');
}

String? _translatePoseClause(String value) {
  final exact = _poseClauses[value];
  if (exact != null) return exact;

  final hands =
      RegExp(r'^(one hand|other hand|both hands|hands) (?:is |are )?(.*)$')
          .firstMatch(value);
  if (hands != null) {
    final subject = const {
      'one hand': '一隻手',
      'other hand': '另一隻手',
      'both hands': '雙手',
      'hands': '雙手'
    }[hands.group(1)]!;
    final action = _handActions[hands.group(2)];
    if (action != null) return '$subject$action';
  }

  final matching = RegExp(
          r'^(one knee|other knee|knees|one leg|other leg|legs|one foot|other foot|feet) (.*)$')
      .firstMatch(value);
  if (matching != null) {
    final subject = const {
      'one knee': '一邊膝蓋',
      'other knee': '另一邊膝蓋',
      'knees': '雙膝',
      'one leg': '一條腿',
      'other leg': '另一條腿',
      'legs': '雙腿',
      'one foot': '一隻腳',
      'other foot': '另一隻腳',
      'feet': '雙腳',
    }[matching.group(1)]!;
    final action = _limbActions[matching.group(2)];
    if (action != null) return '$subject$action';
  }
  return null;
}

const _handActions = <String, String>{
  'on hip': '放在髖部',
  'at waist': '放在腰間',
  'on waist': '放在腰間',
  'on lap': '放在腿上',
  'in lap': '放在腿上',
  'on knee': '放在膝蓋上',
  'at cheek': '放在臉頰旁',
  'touching cheek': '輕碰臉頰',
  'touching hair': '輕碰頭髮',
  'in hair': '放在頭髮上',
  'behind back': '放到背後',
  'behind body': '撐在身後',
  'on floor': '撐在地上',
  'in pocket': '放進口袋',
  'waving': '揮手',
  'saluting': '敬禮',
  'on chest': '放在胸前',
  'on head': '放在頭上',
  'on hips': '叉腰',
  'resting on lap': '放在腿上',
  'resting near waist': '放在腰間',
  'relaxed at side': '自然垂在身旁',
  'resting on knees': '放在膝上',
  'beside hips': '放在髖部兩側',
  'behind head': '放在頭後',
  'clasped behind back': '在背後交握',
  'clasped in front of chest': '在胸前交握',
  'touching chin': '輕碰下巴',
  'on thigh': '放在大腿上',
  'resting on thigh': '放在大腿上',
  'on armrest': '放在扶手上',
  'on railing': '放在欄杆上',
  'on cheek': '放在臉頰上',
  'at collarbone': '放在鎖骨旁',
  'brushing hair': '撥弄頭髮',
  'on knees': '放在雙膝上',
  'on thighs': '放在雙腿上',
  'near face': '放在臉旁',
  'near cheek': '放在臉頰旁',
  'supporting body': '支撐身體',
  'on abdomen': '放在腹部',
  'under cheek': '放在臉頰下方',
  'on chair back': '放在椅背上',
  'holding drink': '拿著飲料',
  'resting on hip': '放在髖部',
  'near waist': '放在腰間',
  'lifting hair': '抬起頭髮',
  'brushing hair back': '將頭髮向後撥',
  'clasped in front': '在身前交握',
  'in pockets': '放進口袋',
  'resting beside hips': '放在髖部兩側',
};

const _limbActions = <String, String>{
  'bent': '彎曲',
  'slightly bent': '微彎',
  'bent slightly': '微彎',
  'close': '靠攏',
  'together': '併攏',
  'close together': '靠攏',
  'crossed': '交叉',
  'crossed at ankles': '在腳踝處交叉',
  'straight': '伸直',
  'extended': '伸直',
  'apart': '分開',
  'raised': '抬起',
  'up': '抬起',
  'forward': '往前伸',
  'on floor': '踩在地上',
  'flat on floor': '平放在地上',
  'bent inward': '向內彎曲',
  'relaxed': '放鬆',
  'folded to one side': '彎向一側',
  'extended forward': '往前伸直',
  'apart naturally': '自然分開',
  'crossed at knees': '在膝蓋處交叉',
  'crossed at calves': '在小腿處交叉',
  'hanging': '自然垂下',
  'flat': '平放',
  'tucked up': '收起',
  'slightly forward': '稍微往前',
  'on tiptoe': '踮起腳尖',
};

const _poseClauses = <String, String>{
  'front view': '正面視角',
  'side view': '側面視角',
  'back view': '背面視角',
  'three-quarter view': '斜側面視角',
  'three-quarter back view': '背後斜側面視角',
  'eye-level view': '平視',
  'high-angle view': '從上方俯視',
  'slightly high-angle view': '稍微俯視',
  'low-angle view': '從下方仰視',
  'slightly low-angle view': '稍微仰視',
  'top-down view': '從正上方俯視',
  'three-quarter overhead view': '從斜上方俯視',
  'standing': '站著',
  'standing pose': '站著',
  'standing confidently': '自信地站著',
  'sitting': '坐著',
  'seated': '坐著',
  'sitting upright': '坐直身體',
  'sitting tall': '坐直身體',
  'sitting sideways': '側坐',
  'sitting on floor': '坐在地上',
  'sitting on edge': '坐在邊緣',
  'sitting on heels': '坐在腳跟上',
  'sitting cross-legged': '盤腿坐著',
  'cross-legged': '盤腿坐著',
  'kneeling': '跪著',
  'kneeling upright': '挺直身體跪著',
  'lying on back': '仰躺',
  'lying on stomach': '趴著',
  'lying on side': '側躺',
  'lying diagonally': '身體斜躺',
  'reclining pose': '身體向後靠',
  'reclining on one elbow': '用一邊手肘撐著身體斜躺',
  'floor': '在地板上',
  'bed': '在床上',
  'chair': '在椅子旁',
  'sofa': '在沙發旁',
  'desk': '在書桌旁',
  'table': '在桌子旁',
  'bench': '在長椅旁',
  'armchair': '在扶手椅旁',
  'stool': '在凳子旁',
  'counter': '在櫃檯旁',
  'bar counter': '在吧台旁',
  'wall': '在牆邊',
  'window': '在窗邊',
  'windowsill': '在窗台旁',
  'rug': '在地毯上',
  'doorway': '在門口',
  'staircase': '在樓梯旁',
  'park bench': '在公園長椅旁',
  'head tilted': '歪頭',
  'head slightly tilted': '微微歪頭',
  'head tilted to one side': '頭歪向一側',
  'head turned toward viewer': '頭轉向觀者',
  'chin slightly lowered': '下巴微低',
  'chin slightly raised': '下巴微抬',
  'looking at viewer': '看向觀者',
  'looking back': '回頭看',
  'looking back over shoulder': '越過肩膀回頭看',
  'gaze up toward viewer': '抬眼看向觀者',
  'gentle smile': '溫柔微笑',
  'relaxed smile': '放鬆地微笑',
  'cheerful smile': '開心地微笑',
  'playful expression': '表情俏皮',
  'confident expression': '表情自信',
  'shoulders relaxed': '肩膀放鬆',
  'shoulders open': '肩膀打開',
  'shoulders back': '肩膀向後',
  'shoulders slightly raised': '肩膀微微抬起',
  'shoulders slightly pulled back': '肩膀稍微向後收',
  'torso straight': '上身挺直',
  'torso upright': '上身挺直',
  'torso slightly twisted': '上身微微轉動',
  'slight torso twist': '上身微微轉動',
  'torso leaning forward': '上身前傾',
  'torso leaning forward slightly': '上身微微前傾',
  'torso leaning slightly forward': '上身微微前傾',
  'slight forward lean': '上身微微前傾',
  'torso leaning back': '上身往後靠',
  'torso angled': '上身傾斜',
  'torso relaxed': '上身放鬆',
  'torso elongated': '伸展上身',
  'torso turned toward viewer': '上身轉向觀者',
  'back straight': '背部挺直',
  'hips shifted': '重心偏向一側',
  'hips shifted sideways': '臀部移向一側',
  'weight on one leg': '重心放在一條腿上',
  'weight shifted onto one leg': '重心放在一條腿上',
  'elbows outward': '手肘向外',
  'elbows bent': '手肘彎曲',
  'elbows tucked inward': '手肘向內收',
  'ankles together': '雙腳踝併攏',
  'ankles crossed': '雙腳踝交叉',
  'toes inward': '腳尖朝內',
  'toes pointed': '腳尖伸直',
  'feet staggered': '雙腳前後錯開',
  'one heel lifted': '一邊腳跟抬起',
  'one heel raised': '一邊腳跟抬起',
  'rear heel raised': '後腳腳跟抬起',
  'rear heel lifted': '後腳腳跟抬起',
  'one elbow on knee': '一邊手肘放在膝上',
  'cheek resting on hand': '用手托著臉頰',
  'chin in hands': '雙手托著下巴',
  'one hand waving near face': '一隻手在臉旁揮動',
  'one hand touching hair': '一隻手輕碰頭髮',
  'other arm relaxed at side': '另一隻手臂自然垂在身側',
  'both hands holding skirt sides lightly': '雙手輕輕提著裙子兩側',
  'knees bent to one side': '雙膝彎曲並朝向一側',
  'feet tucked behind': '雙腳收在身後',
  'hugging large pillow to chest': '把大抱枕抱在胸前',
  'chin resting on pillow': '下巴靠在抱枕上',
  'holding small cat in lap with both hands': '雙手抱著腿上的小貓',
  'small bird perched on index finger': '小鳥停在食指上',
  'other hand supporting wrist': '另一隻手托住手腕',
  'other at waist': '另一隻手放在腰間',
  'other in pocket': '另一隻手放進口袋',
  'other on thigh': '另一隻手放在大腿上',
  'front toe pointed': '前腳腳尖伸直',
  'front high-angle': '從正前方稍高處俯視',
  'front high-angle view': '從正前方稍高處俯視',
  'shoulders raised': '肩膀抬起',
  'shoulders raised slightly': '肩膀微微抬起',
  'shoulders squared': '肩膀擺正',
  'shoulders slightly forward': '肩膀稍微向前',
  'shoulders pulled back': '肩膀向後收',
  'shoulders down': '肩膀放下',
  'straight posture': '身體挺直',
  'torso slightly leaning forward': '上身微微前傾',
  'torso slightly leaning back': '上身微微後仰',
  'torso slightly forward': '上身微微前傾',
  'torso leaning sideways': '上身側傾',
  'torso twisted': '上身轉動',
  'torso turned slightly': '上身微轉',
  'torso twisting': '上身扭轉',
  'torso gently arched': '背部輕輕拱起',
  'torso gently curved': '上身輕輕彎曲',
  'torso stretched upward': '上身往上伸展',
  'torso twisted toward viewer': '上身轉向觀者',
  'looking over shoulder': '越過肩膀回頭看',
  'hips angled': '臀部斜向一側',
  'elbows wide': '手肘向外張開',
  'elbows inward': '手肘向內收',
  'other arm relaxed': '另一隻手臂放鬆',
  'other arm hanging naturally': '另一隻手臂自然垂下',
  'other arm back': '另一隻手臂向後',
  'chin resting on knees': '下巴靠在膝蓋上',
  'confident pose': '姿態自信',
  'cozy pose': '姿態舒適放鬆',
  'relaxed casual pose': '姿態自然放鬆',
  'sleepy pose': '姿態慵懶',
  'relaxed expression': '表情放鬆',
  'calm expression': '表情平靜',
  'hands clasped between knees': '雙手在雙膝之間交握',
  'arms around knees': '雙手環抱膝蓋',
  'knees hugged': '雙手抱膝',
  'one arm wrapped around legs': '一隻手臂環抱雙腿',
  'both knees bent': '雙膝彎曲',
  'sitting near edge': '坐在邊緣附近',
  'sitting on desk edge': '坐在書桌邊緣',
  'sitting on table edge': '坐在桌子邊緣',
  'reclining against pillows': '身體向後靠在枕頭上',
  'arms crossed': '雙手交叉抱胸',
  'arms loosely crossed': '雙臂輕鬆交叉',
  'arms behind back': '雙臂放到背後',
  'elbow resting on knee': '手肘放在膝上',
  'elbow on armrest': '手肘放在扶手上',
  'hands folded neatly': '雙手整齊交疊',
  'reclining': '身體向後靠',
  'one elbow down': '一邊手肘向下支撐身體',
  'overhead': '從正上方看',
  'sitting with one knee up': '坐著並抬起一邊膝蓋',
  'tatami room': '在榻榻米房間',
  'beanbag': '在懶骨頭座椅旁',
  'chaise lounge': '在貴妃椅旁',
  'hammock chair': '在吊椅旁',
  'window seat': '在窗邊座位',
  'rooftop': '在屋頂',
  'garden': '在花園',
  'station platform': '在車站月台',
  'outdoor path': '在戶外小徑',
  'ankles close': '雙腳踝靠攏',
  'feet offset': '雙腳前後錯開',
  'torso slightly curved': '上身微微彎曲',
  'shoulders angled': '肩膀斜向一側',
  'chest slightly forward': '胸部稍微向前',
  'chest open': '胸口打開',
  'chest lifted': '胸口抬起',
  'both hands lightly touching cheeks': '雙手輕碰臉頰',
  'legs shoulder-width apart': '雙腳與肩同寬',
  'one leg behind the other': '一條腿放在另一條腿後面',
  'heel raised': '腳跟抬起',
  'hands clasped behind lower back': '雙手在腰後交握',
  'chin raised slightly': '下巴微抬',
  'gentle torso twist': '上身輕輕轉動',
  'one leg crossed behind': '一條腿交叉放在身後',
  'toe touching floor': '腳尖輕觸地面',
  'sitting with knees hugged to chest': '坐著並將雙膝抱向胸前',
  'hands clasped at chest': '雙手在胸前交握',
  'both hands making peace signs beside face': '雙手在臉旁比 V',
  'hands clasped behind head': '雙手在頭後交握',
  'one arm above head': '一隻手臂舉過頭頂',
  'chin resting on hands': '雙手托著下巴',
  'one arm extended outward': '一隻手臂向外伸展',
  'knees bent together to one side': '雙膝併攏彎向一側',
  'one foot crossed over the other': '雙腳交叉',
  'one ankle crossed over the other': '雙腳踝交叉',
  'one elbow on armrest': '一邊手肘放在扶手上',
  'sitting centered': '坐在中央',
  'one arm along backrest': '一隻手臂沿著椅背放置',
  'one arm on armrest': '一隻手臂放在扶手上',
  'one leg crossed over the other': '雙腿交叉',
  'head resting on folded arms': '頭靠在交疊的雙臂上',
  'fingers near lips': '手指靠近嘴唇',
  'one elbow on counter': '一邊手肘放在櫃檯上',
  'lying on side with pillow hugged to chest': '側躺並把枕頭抱在胸前',
  'palms behind body against wall': '雙手在身後撐住牆面',
  'looking outside': '望向外面',
  'sitting on windowsill': '坐在窗台上',
  'stairs': '在樓梯旁',
  'one arm lifted overhead': '一隻手臂舉過頭頂',
};
