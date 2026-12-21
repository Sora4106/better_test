@TestOn('browser')
library;

// ignore: deprecated_member_use
import 'dart:html' as html;
import 'dart:convert';

import 'package:betterwaifu_prompt_builder/main.dart' as app;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'support/english_preview.dart';
import 'support/workspace_choice.dart';

void main() {
  testWidgets('solo and count tags follow the grouping switch and persist',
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
    html.window.localStorage[storageKey] = jsonEncode({
      'personSlots': [
        {'detailed': true, 'originalTraits': 'blue eyes'}
      ],
      'personSelectedIds': {
        '0': ['clothing_shirt', 'pose_standing']
      },
      'stepLayoutVersion': 7,
    });
    Map saved() => jsonDecode(html.window.localStorage[storageKey]!) as Map;
    app.main();
    await enterImageWorkspace(tester);
    await openEnglishPreview(tester);
    String output() => tester
        .widget<TextField>(find.byWidgetPredicate(
            (w) => w is TextField && w.readOnly && w.maxLines == 14))
        .controller!
        .text;
    expect(output(), contains('(1girl'));
    expect(RegExp(r'\bsolo\b').allMatches(output()).length, 1);
    final toggle = find.byKey(const ValueKey('prompt-group-parentheses'));
    expect(tester.widget<SwitchListTile>(toggle).value, isTrue);
    tester.widget<SwitchListTile>(toggle).onChanged!(false);
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();
    expect(output(), contains('1girl'));
    expect(output(), contains('blue eyes'));
    expect(output(), contains('shirt'));
    expect(output(), contains('standing'));
    expect(output(), isNot(contains('(')));
    expect(output(), isNot(contains(')')));
    expect(saved()['groupPromptWithParentheses'], isFalse);

    await tester.pumpWidget(const SizedBox.shrink());
    app.main();
    await enterImageWorkspace(tester);
    await openEnglishPreview(tester);
    expect(tester.widget<SwitchListTile>(toggle).value, isFalse);
    expect(RegExp(r'\bsolo\b').allMatches(output()).length, 1);
    expect(output(), isNot(contains('(')));

    tester
        .widget<FilledButton>(
            find.byKey(const ValueKey('top-navigation-step-1')))
        .onPressed!();
    await tester.pumpAndSettle();
    final add = find.byWidgetPredicate((w) =>
        w is IconButton && w.tooltip == '增加人物（最多 10 人）');
    tester.widget<IconButton>(add).onPressed!();
    await tester.pumpAndSettle();
    tester.widget<IconButton>(add).onPressed!();
    await tester.pumpAndSettle();
    for (final number in [2, 3]) {
      final card = find
          .ancestor(of: find.text('人物 $number'), matching: find.byType(Card))
          .first;
      final gender = find
          .descendant(
              of: card, matching: find.byType(DropdownButtonFormField<String>))
          .first;
      tester.widget<DropdownButtonFormField<String>>(gender).onChanged!('男性');
      await tester.pumpAndSettle();
    }
    await openEnglishPreview(tester);
    expect(output(), contains('1girl'));
    expect(output(), contains('2boys'));
    expect(output(), isNot(contains('1boy')));
    expect(RegExp(r'\bsolo\b').allMatches(output()), isEmpty);
    expect(output(), isNot(contains('(')));
    expect(saved()['personSlots'], hasLength(3));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
