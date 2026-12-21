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
  testWidgets('ungrouped mode keeps explicit weights and deduplicates solo',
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
      'groupPromptWithParentheses': false,
      'personSlots': [
        {
          'detailed': true,
          'hairPromptWeightEnabled': true,
          'hairPromptWeight': 1.2,
          'clothingPromptWeightByBlock': {'skirt': 1.25},
          'promptWeightEnabled': true,
          'personPromptWeight': 1.1,
        }
      ],
      'personSelectedIds': {
        '0': ['trait_blue_hair', 'clothing_skirt']
      },
      'extraPositive': 'solo, (soft light:1.15)',
      'stepLayoutVersion': 7,
    });
    app.main();
    await enterImageWorkspace(tester);
    await openEnglishPreview(tester);
    final text = tester
        .widget<TextField>(find.byWidgetPredicate(
            (w) => w is TextField && w.readOnly && w.maxLines == 14))
        .controller!
        .text;
    expect(RegExp(r'\bsolo\b').allMatches(text).length, 1, reason: text);
    expect(text, contains('1girl'), reason: text);
    expect(text, isNot(contains('(1girl')), reason: text);
    expect(text, contains('(blue hair:1.20)'), reason: text);
    expect(text, contains(':1.25)'), reason: text);
    expect(text, contains(':1.10)'), reason: text);
    expect(text, contains('(soft light:1.15)'), reason: text);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
