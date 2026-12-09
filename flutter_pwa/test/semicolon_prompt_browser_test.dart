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
  testWidgets('manual semicolons become commas without breaking weights', (tester) async {
    final oldHandler = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exceptionAsString().startsWith('ListTile background color or ink splashes may be invisible.')) return;
      debugPrint(details.toString());
      oldHandler?.call(details);
    };
    addTearDown(() => FlutterError.onError = oldHandler);
    await tester.binding.setSurfaceSize(const Size(1440, 1050));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    html.window.localStorage['betterwaifu_prompt_builder_state_v1'] = jsonEncode({
      'personSlots': [{
        'detailed': true,
        'clothingExtraPositive': '(lace dress;red ribbon:1.15)；boots',
        'poseExtraPositive': '(sitting:0.75); waving',
      }],
      'extraPositive': '(blue eyes;soft light:1.35)；colorful',
      'sharedPoseExtra': 'holding hands；standing together',
      'stepLayoutVersion': 7,
    });
    app.main();
    await enterImageWorkspace(tester);
    await openEnglishPreview(tester);
    final output = tester.widget<TextField>(find.byWidgetPredicate((w) =>
        w is TextField && w.readOnly && w.maxLines == 14)).controller!.text;
    expect(output, contains('(lace dress, red ribbon:1.15)'));
    expect(output, contains('(blue eyes, soft light:1.35)'));
    expect(output, contains('(sitting:0.75)'));
    for (final term in ['boots', 'waving', 'colorful', 'holding hands', 'standing together']) {
      expect(output, contains(term));
    }
    expect(output, isNot(contains(';')));
    expect(output, isNot(contains('；')));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
