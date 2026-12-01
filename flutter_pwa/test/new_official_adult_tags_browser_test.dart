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
  testWidgets('official additions are searchable, gated and preserve clothing visibility',
      (tester) async {
    final oldHandler = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exceptionAsString().startsWith(
          'ListTile background color or ink splashes may be invisible.')) return;
      debugPrint(details.exceptionAsString());
      oldHandler?.call(details);
    };
    addTearDown(() => FlutterError.onError = oldHandler);
    await tester.binding.setSurfaceSize(const Size(1440, 1050));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    html.window.localStorage['betterwaifu_prompt_builder_state_v1'] = jsonEncode({
      'personSlots': [{'detailed': true}],
      'personSelectedIds': {'0': ['clothing_skirt', 'pose_head_chin_raised']},
      'selectedIds': ['scene_bedroom'],
      'customScene': 'floating observatory',
      'showAdult': false,
      'stepLayoutVersion': 7,
    });
    app.main();
    await enterImageWorkspace(tester);
    final search = find.byWidgetPredicate((widget) =>
        widget is TextField &&
        widget.decoration?.hintText == '搜尋中英文標籤、姿勢套件、服裝套裝…');
    Future<Finder> findTag(String term) async {
      await tester.enterText(search, term);
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pumpAndSettle();
      return find.ancestor(
        of: find.byWidgetPredicate((widget) =>
            widget is Text && (widget.data?.endsWith('  ·  $term') ?? false)),
        matching: find.byType(FilterChip),
      );
    }
    expect(await findTag('skirt around ankles'), findsNothing);
    expect(await findTag('assisted paizuri'), findsNothing);
    expect(await findTag('tickling machine'), findsNothing);
    expect(await findTag('lifting covers'), findsOneWidget);
    expect(await findTag('clothes in front'), findsOneWidget);
    tester.widget<Switch>(find.byKey(const ValueKey('image-adult-switch')))
        .onChanged!(true);
    await tester.pumpAndSettle();
    const terms = [
      'skirt around ankles', 'pajamas pull', 'robe slip', 'strap lift',
      'untied bikini top', 'clothes in front', 'lifting covers',
      'assisted paizuri', 'breast enlargement pump', 'tickling machine',
    ];
    for (final term in terms) {
      final chip = await findTag(term);
      expect(chip, findsOneWidget, reason: term);
      tester.widget<FilterChip>(chip).onSelected!(true);
      await tester.pumpAndSettle();
    }
    await tester.enterText(search, '');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    await openEnglishPreview(tester);
    String output() => tester.widget<TextField>(find.byWidgetPredicate((widget) =>
        widget is TextField && widget.readOnly && widget.maxLines == 14))
        .controller!.text;
    for (final term in terms) {
      expect(output(), contains(term), reason: term);
    }
    expect(output(), contains('floating observatory'));
    final skirt = find.byWidgetPredicate((widget) =>
        widget is ClothingVisibilityButton && widget.part == 'skirt');
    expect(skirt, findsOneWidget);
    tester.widget<ClothingVisibilityButton>(skirt).onPressed();
    await tester.pumpAndSettle();
    expect(output(), isNot(contains('skirt around ankles')));
    expect(output(), contains('pajamas pull'));
    tester.widget<ClothingVisibilityButton>(skirt).onPressed();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    expect(output(), contains('skirt around ankles'));
    final saved = jsonDecode(html.window.localStorage[
        'betterwaifu_prompt_builder_state_v1']!) as Map;
    expect(saved['personSelectedIds']['0'], containsAll([
      'clothing_skirt', 'pose_head_chin_raised',
      'clothing_scope_skirt_wear_around_ankles',
    ]));
    expect(saved['customScene'], 'floating observatory');
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    app.main();
    await enterImageWorkspace(tester);
    tester.widget<FilledButton>(
        find.byKey(const ValueKey('home-navigation-step-3'))).onPressed!();
    await tester.pumpAndSettle();
    final wearGroup = find.widgetWithText(ChoiceChip, '裙子穿脫／暴露');
    expect(wearGroup, findsOneWidget);
    tester.widget<ChoiceChip>(wearGroup).onSelected!(true);
    await tester.pumpAndSettle();
    expect(find.widgetWithText(
        FilterChip, '裙子褪到腳踝  ·  skirt around ankles'), findsOneWidget);
    await openEnglishPreview(tester);
    for (final term in terms) {
      expect(output(), contains(term), reason: term);
    }
    expect(output(), contains('floating observatory'));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
