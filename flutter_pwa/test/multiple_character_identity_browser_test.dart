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
  testWidgets('selected characters appear without poses and survive reload',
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
          'mode': '動漫角色',
          'characterId': 'date_a_live_tohka',
          'animeTag': 'date_a_live'
        },
        {'detailed': true, 'mode': '原創'},
        {'detailed': false, 'gender': '男性'},
      ],
      'selectedIds': ['scene_bedroom'],
      'stepLayoutVersion': 7,
    });
    app.main();
    await enterImageWorkspace(tester);
    tester
        .widget<FilledButton>(
            find.byKey(const ValueKey('home-navigation-step-1')))
        .onPressed!();
    await tester.pumpAndSettle();
    final qierna = find.widgetWithText(ChoiceChip, '琪爾娜 · Qierna（內建）');
    expect(qierna, findsOneWidget);
    tester.widget<ChoiceChip>(qierna).onSelected!(true);
    await tester.pumpAndSettle();
    final saved = jsonDecode(html.window.localStorage[key]!) as Map;
    expect(saved['personSlots'][1]['originalCharacterEn'], 'Qierna');

    Future<String> output() async {
      await openEnglishPreview(tester);
      return tester
          .widget<TextField>(find.byWidgetPredicate(
              (w) => w is TextField && w.readOnly && w.maxLines == 14))
          .controller!
          .text;
    }

    final text = await output();
    expect(text, contains('(1girl, yatogami tohka, date a live'));
    expect(text.toLowerCase(), isNot(contains('qierna')));
    expect(text, contains('white catgirl'));
    expect(text, contains('cat ears'));
    expect(RegExp(r'\(1girl\b').allMatches(text).length, 2);
    expect(text, contains('1boy'));
    expect(text, contains('bedroom'));
    expect(text, isNot(contains('standing')));
    await tester.pumpWidget(const SizedBox.shrink());
    app.main();
    await enterImageWorkspace(tester);
    final restored = await output();
    expect(restored.toLowerCase(), isNot(contains('qierna')));
    expect(restored, contains('white catgirl'));
    expect(RegExp(r'\(1girl\b').allMatches(restored).length, 2);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
