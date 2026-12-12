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
  testWidgets('garments, unscoped dimensions and manual text share one outfit',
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
        {
          'detailed': true,
          'clothingExtraPositive': 'white robe, (gold trim:1.15), blue ribbon',
          'clothingPromptWeightByBlock': {'skirt': 1.2},
          'poseExtraPositive': 'waving',
        },
        {'detailed': true, 'clothingExtraPositive': 'black jacket'},
      ],
      'personSelectedIds': {
        '0': ['clothing_skirt', 'catalog_taxonomy_costume_length_knee_length'],
        '1': ['trait_black_hair']
      },
      'stepLayoutVersion': 7,
    });
    app.main();
    await enterImageWorkspace(tester);
    await openEnglishPreview(tester);
    final output = tester.widget<TextField>(find.byWidgetPredicate((w) =>
        w is TextField && w.readOnly && w.maxLines == 14)).controller!.text;

    // Locate the smallest parenthesized block containing all three clothing
    // sources. It must be inside person 1, and exclude the pose/person 2.
    final stack = <int>[];
    final blocks = <String>[];
    for (var i = 0; i < output.length; i++) {
      if (i > 0 && output[i - 1] == r'\') continue;
      if (output[i] == '(') stack.add(i);
      if (output[i] == ')' && stack.isNotEmpty) {
        blocks.add(output.substring(stack.removeLast(), i + 1));
      }
    }
    final outfit = blocks.where((block) => block.contains('knee length') &&
        block.contains('skirt') && block.contains('white robe')).toList()
      ..sort((a, b) => a.length.compareTo(b.length));
    expect(outfit, isNotEmpty, reason: output);
    expect(outfit.first, contains('(gold trim:1.15)'));
    expect(outfit.first, contains('blue ribbon'));
    expect(outfit.first, contains(':1.20)'));
    expect(outfit.first, isNot(contains('1girl')));
    expect(outfit.first, isNot(contains('waving')));
    expect(outfit.first, isNot(contains('black jacket')));
    expect(output, contains('black jacket'));
    final saved = jsonDecode(html.window.localStorage[key]!) as Map;
    expect(saved['personSlots'][0]['clothingExtraPositive'],
        'white robe, (gold trim:1.15), blue ribbon');
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
