@TestOn('browser')
library;

// ignore: deprecated_member_use
import 'dart:html' as html;
import 'dart:convert';

import 'package:betterwaifu_prompt_builder/main.dart' as app;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'support/workspace_choice.dart';
import 'support/english_preview.dart';

void main() {
  testWidgets('piece outfit colour slots update matching garment and trim',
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
    html.window.localStorage['betterwaifu_prompt_builder_state_v1'] =
        jsonEncode({
      'personSlots': [
        {'detailed': true}
      ],
      'personSelectedIds': {
        '0': [
          'clothing_sundress',
          'clothing_sandals',
          'clothing_shade_color_light_pink',
          'clothing_trim_color_white',
          'shoes_color_white',
          'shoes_trim_color_light_pink',
        ],
      },
      'personCombinationIds': {
        '0': ['builtin_outfit_reference_romantic_summer_sundress'],
      },
      'stepLayoutVersion': 7,
    });
    app.main();
    await enterImageWorkspace(tester);
    await tester.pumpAndSettle();
    final step = find.byKey(const ValueKey('home-navigation-step-3'));
    await tester.ensureVisible(step);
    await tester.tap(step);
    await tester.pumpAndSettle();
    final panel =
        find.byKey(const PageStorageKey<String>('outfit-reference-0'));
    await tester.ensureVisible(panel);
    await tester.pumpAndSettle();
    await tester.tap(panel);
    await tester.pumpAndSettle();
    final category = find.widgetWithText(ChoiceChip, '日常／正式');
    expect(category, findsOneWidget);
    tester.widget<ChoiceChip>(category).onSelected!(true);
    await tester.pumpAndSettle();

    Future<void> changeColor(int index, String tooltip) async {
      final chip = find
          .byKey(ValueKey('outfit-color:0:romantic_summer_sundress:$index'));
      expect(chip, findsOneWidget);
      tester.widget<ActionChip>(chip).onPressed!();
      await tester.pumpAndSettle();
      final color = find.byWidgetPredicate(
          (widget) => widget is Tooltip && widget.message == tooltip);
      expect(color, findsOneWidget);
      tester
          .widget<FilterChip>(
              find.descendant(of: color, matching: find.byType(FilterChip)))
          .onSelected!(true);
      await tester.pumpAndSettle();
    }

    await changeColor(0, '藍色 · blue object');
    await changeColor(1, '紅色 · red object');
    final outfitName = find.text('粉白蕾絲夏日洋裝');
    final card =
        find.ancestor(of: outfitName, matching: find.byType(Container)).first;
    final remove = find.descendant(
        of: card, matching: find.widgetWithText(FilledButton, '移除套裝'));
    expect(remove, findsOneWidget);
    tester.widget<FilledButton>(remove).onPressed!();
    await tester.pumpAndSettle();
    final apply = find.descendant(
        of: card, matching: find.widgetWithText(FilledButton, '套用'));
    expect(apply, findsOneWidget);
    expect(tester.widget<FilledButton>(apply).onPressed, isNotNull);
    tester.widget<FilledButton>(apply).onPressed!();
    await tester.pumpAndSettle();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.byIcon(Icons.vertical_align_bottom).last);
    await tester.pumpAndSettle();
    await openEnglishPreview(tester);
    final output = tester
        .widget<TextField>(find.byWidgetPredicate((widget) =>
            widget is TextField && widget.readOnly && widget.maxLines == 14))
        .controller!
        .text;
    expect(output, contains('blue sundress'));
    expect(output, contains('red trim'));
    expect(output, contains('red sandals'));
    expect(output, contains('blue trim'));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
