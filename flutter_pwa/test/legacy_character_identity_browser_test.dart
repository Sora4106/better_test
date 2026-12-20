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
  testWidgets('old original names stay saved while only traits are emitted',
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
        {
          'detailed': true,
          'originalCharacterZh': '小月',
          'originalCharacterEn': 'Luna',
          'originalCharacterTag': 'lunar heroine',
          'originalTraits': 'black catgirl, demon girl, pale skin'
        },
        {
          'detailed': false,
          'mode': '動漫角色',
          'characterId': 'date_a_live_shido',
          'animeTag': 'date_a_live',
          'gender': '男性'
        },
        {'detailed': false, 'gender': '女性'},
        {'detailed': false, 'gender': '女性'},
        {
          'detailed': true,
          'originalCharacterZh': '測試角色',
          'originalCharacterEn': 'Devicat',
          'originalTraits': 'devicat, blue eyes',
        },
      ],
      'stepLayoutVersion': 7,
    });
    app.main();
    await enterImageWorkspace(tester);
    await openEnglishPreview(tester);
    final text = tester
        .widget<TextField>(find.byWidgetPredicate(
            (w) => w is TextField && w.readOnly && w.maxLines == 14))
        .controller!
        .text
        .toLowerCase();
    expect(text, contains('(1girl, black catgirl, demon girl, pale skin)'),
        reason: text);
    expect(text, isNot(contains('luna')), reason: text);
    expect(text, isNot(contains('lunar heroine')), reason: text);
    expect(text, isNot(contains('小月')), reason: text);
    expect(RegExp(r'\bdevicat\b').allMatches(text).length, 1, reason: text);
    expect(text, contains('blue eyes'), reason: text);
    expect(text, contains('(1boy, itsuka shidou, date a live)'), reason: text);
    expect(text, contains('2girls'), reason: text);
    final saved = jsonDecode(
            html.window.localStorage['betterwaifu_prompt_builder_state_v1']!)
        as Map;
    expect(saved['personSlots'][0]['originalCharacterZh'], '小月');
    expect(saved['personSlots'][0]['originalCharacterEn'], 'Luna');
    expect(saved['personSlots'][0]['originalCharacterTag'], 'lunar heroine');
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
