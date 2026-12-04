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
  testWidgets('three-point kneeling and one-hand actions stay with their person',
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
    html.window.localStorage['betterwaifu_prompt_builder_state_v1'] = jsonEncode({
      'personSlots': [
        {'detailed': true},
        {'detailed': true}
      ],
      'personSelectedIds': {
        '0': ['clothing_shirt'],
        '1': ['trait_long_hair']
      },
      'selectedIds': ['scene_bedroom'],
      'showAdult': false,
      'stepLayoutVersion': 7,
    });
    app.main();
    await enterImageWorkspace(tester);
    final search = find.byWidgetPredicate((widget) => widget is TextField &&
        widget.decoration?.hintText == '搜尋中英文標籤、姿勢套件、服裝套裝…');
    Future<Finder> searchFor(String term) async {
      await tester.enterText(search, term);
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pumpAndSettle();
      return find.ancestor(
        of: find.byWidgetPredicate((widget) =>
            widget is Text && (widget.data?.endsWith('  ·  $term') ?? false)),
        matching: find.byType(FilterChip),
      );
    }

    const pose = 'kneeling on both knees with one hand supporting the body on the ground';
    const action = 'touching own clitoris with one hand';
    final poseChip = await searchFor(pose);
    expect(poseChip, findsOneWidget);
    tester.widget<FilterChip>(poseChip).onSelected!(true);
    await tester.pumpAndSettle();
    expect(await searchFor(action), findsNothing);
    tester.widget<Switch>(find.byKey(const ValueKey('image-adult-switch')))
        .onChanged!(true);
    await tester.pumpAndSettle();
    final actionChip = await searchFor(action);
    expect(actionChip, findsOneWidget);
    tester.widget<FilterChip>(actionChip).onSelected!(true);
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pumpAndSettle();
    final saved = jsonDecode(html.window.localStorage[
        'betterwaifu_prompt_builder_state_v1']!) as Map;
    expect(saved['personSelectedIds']['0'], containsAll([
      'clothing_shirt',
      'catalog_pose_three_point_support_kneeling_on_both_knees_with_one_hand_supporting_the_body_on_the_ground',
      'catalog_intimate_one_hand_touching_own_clitoris_with_one_hand',
    ]));
    expect(saved['personSelectedIds']['1'], contains('trait_long_hair'));
    expect(saved['selectedIds'], contains('scene_bedroom'));
    expect(saved['selectedIds'], isNot(contains(
        'catalog_intimate_one_hand_touching_own_clitoris_with_one_hand')));

    await tester.enterText(search, '');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    await openEnglishPreview(tester);
    final output = tester.widget<TextField>(find.byWidgetPredicate((widget) =>
        widget is TextField && widget.readOnly && widget.maxLines == 14))
        .controller!.text;
    expect(output, contains(pose));
    expect(output, contains(action));
    final firstPerson = output.indexOf('(1girl');
    expect(firstPerson, greaterThanOrEqualTo(0));
    var depth = 0;
    var firstPersonEnd = -1;
    for (var i = firstPerson; i < output.length; i++) {
      if (output[i] == '(') depth++;
      if (output[i] == ')' && --depth == 0) {
        firstPersonEnd = i;
        break;
      }
    }
    expect(firstPersonEnd, greaterThan(firstPerson));
    expect(output.indexOf(action), greaterThan(firstPerson));
    expect(output.indexOf(action), lessThan(firstPersonEnd));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
