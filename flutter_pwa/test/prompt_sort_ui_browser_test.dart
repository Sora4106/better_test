@TestOn('browser')
library;

// ignore: deprecated_member_use
import 'dart:html' as html;
// ignore: deprecated_member_use
import 'dart:js' as js;
import 'dart:convert';
import 'package:betterwaifu_prompt_builder/main.dart' as app;
import 'package:betterwaifu_prompt_builder/prompt_sort_engine.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'support/english_preview.dart';
import 'support/workspace_choice.dart';

void main() {
  testWidgets('sorting is opt-in, preserves people and persists settings',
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
      'personSlots': [
        {
          'detailed': true,
          'originalTraits': 'blue eyes, winking, one eye closed'
        },
        {'detailed': true, 'originalTraits': 'black hair'},
      ],
      'personSelectedIds': {
        '0': ['clothing_shirt'],
        '1': ['clothing_skirt']
      },
      'sharedPoseExtra': 'holding hands',
      'extraPositive': 'full body, upper body, strange custom token',
      'stepLayoutVersion': 7,
    });
    Map saved() => jsonDecode(html.window.localStorage[key]!) as Map;
    app.main();
    await enterImageWorkspace(tester);
    await openEnglishPreview(tester);
    String output() => tester
        .widget<TextField>(find.byWidgetPredicate(
            (w) => w is TextField && w.readOnly && w.maxLines == 14))
        .controller!
        .text;
    final original = output();
    js.context.callMethod('eval', [
      "Object.defineProperty(navigator, 'clipboard', {configurable:true, value:null}); document.execCommand = function() { window.__bwSortCopied = document.activeElement.value; return true; };"
    ]);
    final sortButtons = ['general', 'clothing', 'composition'];
    for (final value in sortButtons) {
      expect(find.byKey(ValueKey('prompt-sort-mode-$value')), findsOneWidget);
    }
    // Selecting a visible button enables sorting without opening the organizer.
    tester.widget<ChoiceChip>(find.byKey(
        const ValueKey('prompt-sort-mode-clothing'))).onSelected!(true);
    await tester.pumpAndSettle();
    expect(saved()['autoSortPrompt'], isTrue);
    expect(saved()['promptSortMode'], 'clothing');
    final panel = find.text('標籤分類與排序 · Tag organizer');
    await tester.ensureVisible(panel);
    await tester.pumpAndSettle();
    await tester.tap(panel);
    await tester.pumpAndSettle();
    final auto = find.byKey(const ValueKey('prompt-auto-sort'));
    expect(tester.widget<SwitchListTile>(auto).value, isTrue);
    expect(find.textContaining('可能衝突'), findsWidgets);
    expect(original, contains('strange custom token'));
    final blocked = find.byKey(const ValueKey('prompt-blocked-tags'));
    await tester.enterText(blocked, 'black hair');
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();
    expect(find.textContaining('禁用詞 black hair'), findsWidgets);
    final sorted = output();
    expect(sorted, contains('blue eyes'));
    expect(sorted, contains('black hair'));
    expect(sorted, contains('shirt'));
    expect(sorted, contains('skirt'));
    expect(sorted, contains('holding hands'));
    expect(sorted, contains('strange custom token'));
    expect(sorted, isNot(contains(':1.')));
    final people = splitPromptGroups(sorted)
        .where((part) => part.startsWith('(1girl,'))
        .toList();
    expect(people, hasLength(2), reason: sorted);
    expect(people[0], contains('shirt'));
    expect(people[0], isNot(contains('skirt')));
    expect(people[1], contains('skirt'));
    expect(people[1], isNot(contains('shirt')));
    expect(people.every((person) => !person.contains('holding hands')), isTrue);
    final results = <String>{};
    for (final value in sortButtons) {
      final mode = find.byKey(ValueKey('prompt-sort-mode-$value'));
      tester.widget<ChoiceChip>(mode).onSelected!(true);
      await tester.pumpAndSettle();
      expect(saved()['promptSortMode'], value);
      expect(tester.widget<ChoiceChip>(mode).selected, isTrue);
      final expected = output();
      results.add(expected);
      tester.widget<IconButton>(find.byKey(
          const ValueKey('bottom-copy-positive'))).onPressed!();
      await tester.pump();
      expect(js.context['__bwSortCopied'], expected);
    }
    expect(results.length, greaterThan(1));
    final preserve = find.byKey(const ValueKey('prompt-preserve-order'));
    tester.widget<SwitchListTile>(preserve).onChanged!(true);
    await tester.pumpAndSettle();
    expect(output(), original);
    tester.widget<ChoiceChip>(find.byKey(
        const ValueKey('prompt-sort-mode-clothing'))).onSelected!(true);
    await tester.pumpAndSettle();
    expect(tester.widget<SwitchListTile>(preserve).value, isFalse);
    expect(tester.widget<ChoiceChip>(find.byKey(
        const ValueKey('prompt-sort-mode-clothing'))).selected, isTrue);
    tester.widget<SwitchListTile>(auto).onChanged!(false);
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pumpAndSettle();
    expect(output(), original);
    expect(saved()['sortBlockedByModel']['wai_v17'], 'black hair');
    expect(saved()['personSelectedIds']['0'], contains('clothing_shirt'));
    expect(saved()['personSelectedIds']['1'], contains('clothing_skirt'));
    expect(saved()['sharedPoseExtra'], 'holding hands');
    await tester.pumpWidget(const SizedBox.shrink());
    app.main();
    await enterImageWorkspace(tester);
    await openEnglishPreview(tester);
    expect(output(), original);
    expect(saved()['sortBlockedTags'], 'black hair');
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
