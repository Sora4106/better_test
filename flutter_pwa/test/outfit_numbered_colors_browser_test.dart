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
  testWidgets(
      'outfit colour slots recolour only the selected person and persist',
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
        {'detailed': true},
        {'detailed': true},
      ],
      'personSelectedIds': {
        '0': ['outfit_phrase_eastern_fantasy_festival_red_white'],
        '1': ['outfit_phrase_eastern_fantasy_festival_red_white'],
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
    final category = find.widgetWithText(ChoiceChip, '幻想／東方');
    tester.widget<ChoiceChip>(category).onSelected!(true);
    await tester.pumpAndSettle();
    final first = find.byKey(
        const ValueKey('outfit-color:0:eastern_fantasy_festival_red_white:0'));
    expect(first, findsOneWidget);
    expect(tester.widget<ActionChip>(first).label, isA<Text>());
    tester.widget<ActionChip>(first).onPressed!();
    await tester.pumpAndSettle();
    final blue = find.byWidgetPredicate(
        (widget) => widget is Tooltip && widget.message == '藍色 · blue object');
    expect(blue, findsOneWidget);
    final blueChip =
        find.descendant(of: blue, matching: find.byType(FilterChip));
    tester.widget<FilterChip>(blueChip).onSelected!(true);
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    final state = jsonDecode(
            html.window.localStorage['betterwaifu_prompt_builder_state_v1']!)
        as Map<String, dynamic>;
    final slots = state['personSlots'] as List;
    expect(slots[0]['outfitReferenceColorOverrides'], {
      'eastern_fantasy_festival_red_white': {'red': 'blue'},
    });
    expect(slots[1]['outfitReferenceColorOverrides'], isEmpty);
    await tester.tap(find.byIcon(Icons.vertical_align_bottom).last);
    await tester.pumpAndSettle();
    await openEnglishPreview(tester);
    String output() => tester
        .widget<TextField>(find.byWidgetPredicate((widget) =>
            widget is TextField && widget.readOnly && widget.maxLines == 14))
        .controller!
        .text;
    expect(output(), contains('blue trim'));
    expect(output(), contains('blue ribbon sandals'));
    expect(output(), contains('red trim'));
    expect(output(), contains('deep red waist sash'));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    app.main();
    await enterImageWorkspace(tester);
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.vertical_align_bottom).last);
    await tester.pumpAndSettle();
    await openEnglishPreview(tester);
    expect(output(), contains('blue trim'));
    expect(output(), contains('red trim'));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
