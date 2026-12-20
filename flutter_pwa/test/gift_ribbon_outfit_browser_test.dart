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
  testWidgets('gift ribbons can be searched, recoloured and hidden by part',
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
    const storageKey = 'betterwaifu_prompt_builder_state_v1';
    const outfitId = 'gift_ribbon_full_body_outfit';
    html.window.localStorage[storageKey] = jsonEncode({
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
    Map saved() => jsonDecode(html.window.localStorage[storageKey]!) as Map;
    app.main();
    await enterImageWorkspace(tester);
    final search = find.byWidgetPredicate((w) =>
        w is TextField && w.decoration?.hintText == '搜尋中英文標籤、姿勢套件、服裝套裝…');
    await tester.enterText(search, '禮物綁帶');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    final tile = find.widgetWithText(
        ListTile, '禮物綁帶・全身緞帶服裝 · Full-body Gift Ribbon Outfit');
    expect(tile, findsOneWidget);
    tester.widget<ListTile>(tile).onTap!();
    await tester.pumpAndSettle();
    expect(
        saved()['personSelectedIds']['0'], contains('outfit_phrase_$outfitId'));
    await tester.enterText(search, '');
    await tester.pumpAndSettle();

    tester
        .widget<FilledButton>(
            find.byKey(const ValueKey('home-navigation-step-3')))
        .onPressed!();
    await tester.pumpAndSettle();
    final panel =
        find.byKey(const PageStorageKey<String>('outfit-reference-0'));
    await tester.ensureVisible(panel);
    await tester.tap(panel);
    await tester.pumpAndSettle();
    final category = find.widgetWithText(ChoiceChip, '甜美／浪漫');
    expect(category, findsOneWidget);
    tester.widget<ChoiceChip>(category).onSelected!(true);
    await tester.pumpAndSettle();
    final color = find
        .byKey(const ValueKey('outfit-color:0:gift_ribbon_full_body_outfit:0'));
    expect(color, findsOneWidget);
    tester.widget<ActionChip>(color).onPressed!();
    await tester.pumpAndSettle();
    final blue = find.byWidgetPredicate(
        (w) => w is Tooltip && w.message == '藍色 · blue object');
    expect(blue, findsOneWidget);
    tester
        .widget<FilterChip>(
            find.descendant(of: blue, matching: find.byType(FilterChip)))
        .onSelected!(true);
    await tester.pumpAndSettle();
    expect(saved()['personSlots'][0]['outfitReferenceColorOverrides'][outfitId],
        {'red': 'blue'});
    expect(saved()['personSlots'][1]['outfitReferenceColorOverrides'], isEmpty);
    await openEnglishPreview(tester);
    String output() => tester
        .widget<TextField>(find.byWidgetPredicate(
            (w) => w is TextField && w.readOnly && w.maxLines == 14))
        .controller!
        .text;
    expect(output(), contains('blue satin ribbons crossing over the torso'));
    expect(output(), contains('blue satin ribbons wrapped around the legs'));
    final arms = find.byWidgetPredicate(
        (w) => w is ClothingVisibilityButton && w.label.contains('手臂禮物綁帶'));
    expect(arms, findsOneWidget);
    tester.widget<ClothingVisibilityButton>(arms).onPressed();
    await tester.pumpAndSettle();
    expect(output(),
        isNot(contains('blue satin ribbons wrapped around the arms')));
    expect(output(), contains('blue satin ribbons wrapped around the legs'));
    expect(saved()['outfitReferenceHiddenSectionsByPerson']['0'][outfitId],
        contains('sleeves'));
    expect(saved()['personSelectedIds']['0'],
        containsAll(['trait_long_hair', 'outfit_phrase_$outfitId']));
    expect(saved()['personSelectedIds']['1'], contains('pose_standing'));
    tester.widget<ClothingVisibilityButton>(arms).onPressed();
    await tester.pumpAndSettle();
    expect(output(), contains('blue satin ribbons wrapped around the arms'));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
