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
  testWidgets('count labels use 6+ and group tags across prompt modes',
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
    html.window.localStorage[key] = jsonEncode({
      'groupPromptWithParentheses': false,
      'personSlots': [
        for (var i = 0; i < 5; i++) {'detailed': false, 'gender': '女性'},
        for (var i = 0; i < 2; i++) {'detailed': false, 'gender': '男性'},
        {'detailed': false, 'gender': '其他/異種'},
      ],
      'extraPositive': 'multiple girls',
      'stepLayoutVersion': 7,
    });
    app.main();
    await enterImageWorkspace(tester);
    await openEnglishPreview(tester);
    String output() => tester
        .widget<TextField>(find.byWidgetPredicate(
            (w) => w is TextField && w.readOnly && w.maxLines == 14))
        .controller!
        .text;
    expect(output(), contains('5girls'));
    expect(output(), contains('2boys'));
    expect(output(), contains('1other'));
    expect(RegExp(r'\bmultiple girls\b').allMatches(output()).length, 1);
    expect(output(), contains('multiple boys'));
    expect(RegExp(r'\bsolo\b').allMatches(output()), isEmpty);

    tester
        .widget<FilledButton>(
            find.byKey(const ValueKey('top-navigation-step-1')))
        .onPressed!();
    await tester.pumpAndSettle();
    final add = find.byWidgetPredicate(
        (w) => w is IconButton && w.tooltip == '增加人物（最多 10 人）');
    tester.widget<IconButton>(add).onPressed!();
    await tester.pumpAndSettle();
    tester.widget<IconButton>(add).onPressed!();
    await tester.pumpAndSettle();
    await openEnglishPreview(tester);
    expect(output(), contains('6+girls'));
    expect(output(), isNot(contains('7girls')));
    expect(output(), contains('2boys'));
    expect(output(), contains('1other'));
    final toggle = find.byKey(const ValueKey('prompt-group-parentheses'));
    tester.widget<SwitchListTile>(toggle).onChanged!(true);
    await tester.pumpAndSettle();
    expect(output(), contains('6+girls'));
    expect(output(), isNot(contains('7girls')));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
