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
  testWidgets('celestial locations and hair actions are composable and scoped',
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
      'personSlots': [{'detailed': true}, {'detailed': true}],
      'personSelectedIds': {
        '0': ['trait_black_hair', 'hair_twintails'],
        '1': ['pose_standing']
      },
      'selectedIds': ['scene_bedroom'],
      'stepLayoutVersion': 7,
    });
    Map saved() => jsonDecode(html.window.localStorage[key]!) as Map;
    app.main();
    await enterImageWorkspace(tester);
    final search = find.byWidgetPredicate((w) => w is TextField &&
        w.decoration?.hintText == '搜尋中英文標籤、姿勢套件、服裝套裝…');
    Future<void> select(String query, String en) async {
      await tester.enterText(search, query);
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pumpAndSettle();
      final chip = find.ancestor(
        of: find.byWidgetPredicate((w) => w is Text &&
            (w.data?.endsWith('  ·  $en') ?? false)),
        matching: find.byType(FilterChip),
      );
      expect(chip, findsOneWidget, reason: query);
      tester.widget<FilterChip>(chip).onSelected!(true);
      await tester.pumpAndSettle();
    }
    await select('天國／天堂', 'heaven');
    await select('天界審判庭', 'heavenly judgment hall');
    await select('正在綁頭髮', 'tying hair');
    await select('正在整理頭髮', 'adjusting hair');
    await select('嘴巴含著髮圈', 'hair tie in mouth');
    await select('手拿髮圈', 'holding hair tie');
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    expect(saved()['selectedIds'], containsAll([
      'scene_bedroom', 'scene_expanded_heaven',
      'scene_expanded_heavenly_judgment_hall'
    ]));
    expect(saved()['personSelectedIds']['0'], containsAll([
      'trait_black_hair', 'hair_twintails', 'action_tying_hair',
      'action_adjusting_hair', 'action_hair_tie_in_mouth', 'action_holding_hair_tie'
    ]));
    expect(saved()['personSelectedIds']['1'], contains('pose_standing'));
    expect(saved()['personSelectedIds']['1'], isNot(contains('action_tying_hair')));
    await tester.enterText(search, '');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    await openEnglishPreview(tester);
    final output = tester.widget<TextField>(find.byWidgetPredicate((w) =>
        w is TextField && w.readOnly && w.maxLines == 14)).controller!.text;
    for (final term in ['heaven', 'heavenly judgment hall', 'tying hair',
      'adjusting hair', 'hair tie in mouth', 'holding hair tie', 'black hair']) {
      expect(output, contains(term));
    }
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
