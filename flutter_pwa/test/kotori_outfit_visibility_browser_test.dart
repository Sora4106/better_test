@TestOn('browser')
library;

// ignore: deprecated_member_use
import 'dart:html' as html;
import 'dart:convert';

import 'package:betterwaifu_prompt_builder/clothing_part_glyph.dart';
import 'package:betterwaifu_prompt_builder/main.dart' as app;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'support/english_preview.dart';
import 'support/workspace_choice.dart';

void main() {
  testWidgets('Kotori outfit hides and restores individual sections',
      (tester) async {
    final oldHandler = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exceptionAsString().startsWith(
          'ListTile background color or ink splashes may be invisible.'))
        return;
      oldHandler?.call(details);
    };
    addTearDown(() => FlutterError.onError = oldHandler);
    await tester.binding.setSurfaceSize(const Size(1440, 1050));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    const key = 'betterwaifu_prompt_builder_state_v1';
    const outfitId = 'date_a_live_kotori_elohim_gibor';
    html.window.localStorage[key] = jsonEncode({
      'personSlots': [
        {'detailed': true},
        {'detailed': true}
      ],
      'personSelectedIds': {
        '0': ['trait_long_hair'],
        '1': ['pose_standing']
      },
      'stepLayoutVersion': 7,
    });
    Map saved() => jsonDecode(html.window.localStorage[key]!) as Map;
    app.main();
    await enterImageWorkspace(tester);
    final search = find.byWidgetPredicate((w) =>
        w is TextField && w.decoration?.hintText == '搜尋中英文標籤、姿勢套件、服裝套裝…');
    await tester.enterText(search, '神威靈裝五番');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    final tile =
        find.widgetWithText(ListTile, '五河琴里・神威靈裝五番 · Kotori Astral Dress');
    expect(tile, findsOneWidget);
    tester.widget<ListTile>(tile).onTap!();
    await tester.pumpAndSettle();
    expect(
        saved()['personSelectedIds']['0'], contains('outfit_phrase_$outfitId'));
    expect(saved()['personSelectedIds']['1'], contains('pose_standing'));
    await tester.enterText(search, '');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    await openEnglishPreview(tester);
    String output() => tester
        .widget<TextField>(find.byWidgetPredicate(
            (w) => w is TextField && w.readOnly && w.maxLines == 14))
        .controller!
        .text;

    for (final part in <(String, String)>[
      ('露肩白色上衣', 'white off-shoulder upper garment'),
      ('白色寬振袖', 'extremely wide white furisode sleeves'),
      ('黑紅腰帶與金環腰飾', 'wide black obi-style waist sash'),
      ('層疊白色和服裙', 'open-front white kimono skirt'),
      ('黑蝴蝶結與白色角形頭飾', 'two smooth curved white horn-shaped hair ornaments'),
      ('白色腳踝綁帶與羽飾', 'white decorative ankle wraps'),
      ('紅白和風鞋履', 'red sandal straps'),
    ]) {
      final button = find.byWidgetPredicate(
          (w) => w is ClothingVisibilityButton && w.label.contains(part.$1));
      expect(button, findsOneWidget, reason: part.$1);
      expect(output(), contains(part.$2));
      tester.widget<ClothingVisibilityButton>(button).onPressed();
      await tester.pumpAndSettle();
      expect(output(), isNot(contains(part.$2)), reason: part.$1);
      expect(saved()['personSelectedIds']['0'],
          contains('outfit_phrase_$outfitId'));
      tester.widget<ClothingVisibilityButton>(button).onPressed();
      await tester.pumpAndSettle();
      expect(output(), contains(part.$2), reason: part.$1);
    }
    expect(saved()['personSelectedIds']['0'], contains('trait_long_hair'));
    expect(saved()['personSelectedIds']['1'], contains('pose_standing'));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
