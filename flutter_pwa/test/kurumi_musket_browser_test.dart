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
  testWidgets('Kurumi musket composes both-hand pose and hides as a weapon',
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
      'personSlots': [
        {'detailed': true, 'originalCharacterEn': 'Original Hero'},
        {'detailed': true}
      ],
      'personSelectedIds': {
        '0': ['trait_black_hair', 'hair_twintails'],
        '1': ['pose_standing']
      },
      'selectedIds': ['scene_bedroom'],
      'stepLayoutVersion': 7,
    });
    Map saved() => jsonDecode(html.window.localStorage[key]!) as Map;
    app.main();
    await enterImageWorkspace(tester);
    final search = find.byWidgetPredicate((widget) => widget is TextField &&
        widget.decoration?.hintText == '搜尋中英文標籤、姿勢套件、服裝套裝…');
    Future<Finder> chip(String query, String english) async {
      await tester.enterText(search, query);
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pumpAndSettle();
      return find.ancestor(
        of: find.byWidgetPredicate((widget) => widget is Text &&
            (widget.data?.endsWith('  ·  $english') ?? false)),
        matching: find.byType(FilterChip),
      );
    }
    final hair = await chip('高雙長馬尾', 'long hair, high twintails');
    expect(hair, findsOneWidget);
    tester.widget<FilterChip>(hair).onSelected!(true);
    await tester.pumpAndSettle();
    final musket = await chip('狂三', 'kurumi-style ornate flintlock musket');
    expect(musket, findsOneWidget);
    tester.widget<FilterChip>(musket).onSelected!(true);
    await tester.pumpAndSettle();
    final both = await chip('雙手持已選武器', 'holding selected weapon with both hands');
    expect(both, findsOneWidget);
    tester.widget<FilterChip>(both).onSelected!(true);
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    expect(saved()['personSelectedIds']['0'], containsAll([
      'trait_black_hair', 'hair_twintails', 'hair_high_long_twintails',
      'object_kurumi_musket', 'action_both_hands_holding_weapon'
    ]));
    expect(saved()['personSelectedIds']['1'], contains('pose_standing'));
    await tester.enterText(search, '');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    await openEnglishPreview(tester);
    String output() => tester.widget<TextField>(find.byWidgetPredicate((widget) =>
        widget is TextField && widget.readOnly && widget.maxLines == 14))
        .controller!.text;
    const phrase = 'holding kurumi-style ornate flintlock musket with both hands';
    expect(output(), contains(phrase));
    expect(output(), contains('black hair'));
    expect(output(), contains('long hair'));
    expect(output(), contains('high twintails'));
    expect(saved()['personSlots'][0]['originalCharacterEn'], 'Original Hero');
    expect(output(), contains('bedroom'));
    final visibility = find.byWidgetPredicate((widget) =>
        widget is ClothingVisibilityButton && widget.part == 'weapon');
    expect(visibility, findsOneWidget);
    tester.widget<ClothingVisibilityButton>(visibility).onPressed();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    expect(output(), isNot(contains('flintlock musket')));
    expect(saved()['personSelectedIds']['0'], containsAll([
      'object_kurumi_musket', 'action_both_hands_holding_weapon'
    ]));
    tester.widget<ClothingVisibilityButton>(visibility).onPressed();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    expect(output(), contains(phrase));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
