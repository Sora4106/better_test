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
  testWidgets('cleric outfit sections and animal part icons retain selections',
      (tester) async {
    final oldHandler = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exceptionAsString().startsWith(
          'ListTile background color or ink splashes may be invisible.')) return;
      debugPrint(details.toString());
      oldHandler?.call(details);
    };
    addTearDown(() => FlutterError.onError = oldHandler);
    await tester.binding.setSurfaceSize(const Size(1440, 1050));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    const key = 'betterwaifu_prompt_builder_state_v1';
    html.window.localStorage[key] = jsonEncode({
      'personSlots': [{'detailed': true}, {'detailed': true}],
      'personSelectedIds': {
        '0': ['catalog_face_cat_ears', 'trait_black_hair'],
        '1': ['pose_standing']
      },
      'stepLayoutVersion': 7,
    });
    Map saved() => jsonDecode(html.window.localStorage[key]!) as Map;
    app.main();
    await enterImageWorkspace(tester);
    final search = find.byWidgetPredicate((w) => w is TextField &&
        w.decoration?.hintText == '搜尋中英文標籤、姿勢套件、服裝套裝…');
    await tester.enterText(search, '白金藍緞帶神官服');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    final tile = find.widgetWithText(ListTile, '白金藍緞帶神官服 · White and Gold Cleric');
    expect(tile, findsOneWidget);
    tester.widget<ListTile>(tile).onTap!();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    expect(saved()['personSelectedIds']['0'],
        contains('outfit_phrase_white_gold_cleric_blue_ribbon'));
    await tester.enterText(search, '');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    await openEnglishPreview(tester);
    String output() => tester.widget<TextField>(find.byWidgetPredicate((w) =>
        w is TextField && w.readOnly && w.maxLines == 14)).controller!.text;
    expect(output(), contains('white robe, cleric, long sleeves, bell sleeves, gold trim, blue ribbon, neck ribbon, gold clasp, white skirt, knee-length skirt, white shoes'));
    final sleeves = find.byWidgetPredicate((w) =>
        w is ClothingVisibilityButton && w.label.contains('喇叭長袖'));
    expect(sleeves, findsOneWidget);
    tester.widget<ClothingVisibilityButton>(sleeves).onPressed();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    expect(output(), isNot(contains('long sleeves')));
    expect(output(), isNot(contains('bell sleeves')));
    expect(output(), contains('white robe'));
    expect(output(), contains('white skirt'));
    expect(saved()['personSelectedIds']['0'],
        contains('outfit_phrase_white_gold_cleric_blue_ribbon'));
    tester.widget<ClothingVisibilityButton>(sleeves).onPressed();
    await tester.pumpAndSettle();
    expect(output(), contains('long sleeves, bell sleeves'));
    for (final section in <(String, List<String>)>[
      ('白色長袍', ['white robe', 'gold trim']),
      ('藍色頸帶與金扣', ['blue ribbon', 'neck ribbon', 'gold clasp']),
      ('及膝白裙', ['white skirt', 'knee-length skirt']),
      ('白鞋', ['white shoes']),
    ]) {
      final button = find.byWidgetPredicate((w) =>
          w is ClothingVisibilityButton && w.label.contains(section.$1));
      expect(button, findsOneWidget);
      tester.widget<ClothingVisibilityButton>(button).onPressed();
      await tester.pumpAndSettle();
      for (final term in section.$2) {
        expect(output(), isNot(contains(term)));
      }
      tester.widget<ClothingVisibilityButton>(button).onPressed();
      await tester.pumpAndSettle();
      for (final term in section.$2) {
        expect(output(), contains(term));
      }
    }

    tester.widget<FilledButton>(
        find.byKey(const ValueKey('top-navigation-step-2'))).onPressed!();
    await tester.pumpAndSettle();
    final animalGroup = find.widgetWithText(ChoiceChip, '獸人／特殊角色特徵（含顏色）');
    expect(animalGroup, findsWidgets);
    tester.widget<ChoiceChip>(animalGroup.first).onSelected!(true);
    await tester.pumpAndSettle();
    final ear = find.byKey(const ValueKey('animal-part:0:catalog_face_cat_ears'));
    final paw = find.byKey(const ValueKey('animal-part:0:catalog_trait_cat_paws'));
    final foot = find.byKey(const ValueKey('animal-part:0:catalog_trait_cat_feet'));
    final tail = find.byKey(const ValueKey('animal-part:0:catalog_trait_cat_tail'));
    expect(ear, findsOneWidget);
    expect(paw, findsOneWidget);
    expect(foot, findsOneWidget);
    expect(tail, findsOneWidget);
    expect(find.byKey(const ValueKey('animal-part:0:catalog_reference_animal_trait_horse_ears')), findsOneWidget);
    expect(find.byKey(const ValueKey('animal-part:0:catalog_reference_animal_trait_snow_leopard_ears')), findsOneWidget);
    expect(tester.widget<IconButton>(ear).isSelected, isTrue);
    tester.widget<IconButton>(paw).onPressed!();
    await tester.pumpAndSettle();
    tester.widget<IconButton>(foot).onPressed!();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    expect(saved()['personSelectedIds']['0'], containsAll([
      'catalog_face_cat_ears', 'catalog_trait_cat_paws', 'catalog_trait_cat_feet',
      'outfit_phrase_white_gold_cleric_blue_ribbon', 'trait_black_hair'
    ]));
    expect(saved()['personSelectedIds']['1'], contains('pose_standing'));
    await tester.binding.setSurfaceSize(const Size(390, 844));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
