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
  testWidgets('adult visibility tags are gated and stay with the selected person',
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

    const feature = 'anus';
    const pose = 'on all fours with anus visible from behind';
    expect(await searchFor(feature), findsNothing);
    expect(await searchFor(pose), findsNothing);
    tester.widget<Switch>(find.byKey(const ValueKey('image-adult-switch')))
        .onChanged!(true);
    await tester.pumpAndSettle();
    for (final term in [feature, pose]) {
      final chip = await searchFor(term);
      expect(chip, findsOneWidget, reason: term);
      tester.widget<FilterChip>(chip).onSelected!(true);
      await tester.pumpAndSettle();
    }
    for (final term in [
      'bent over with anus visible from behind',
      'lying on side with anus visible from behind',
      'lying on back with legs raised and anus visible',
    ]) {
      expect(await searchFor(term), findsOneWidget, reason: term);
    }
    await tester.pump(const Duration(milliseconds: 250));
    final saved = jsonDecode(html.window.localStorage[
        'betterwaifu_prompt_builder_state_v1']!) as Map;
    expect(saved['personSelectedIds']['0'], containsAll([
      'clothing_shirt',
      'trait_anus_visible',
      'catalog_adult_anus_visibility_pose_on_all_fours_with_anus_visible_from_behind',
    ]));
    expect(saved['personSelectedIds']['1'], contains('trait_long_hair'));
    expect(saved['selectedIds'], contains('scene_bedroom'));
    await tester.enterText(search, '');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    await openEnglishPreview(tester);
    final output = tester.widget<TextField>(find.byWidgetPredicate((widget) =>
        widget is TextField && widget.readOnly && widget.maxLines == 14))
        .controller!.text;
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
    expect(output.indexOf(pose), greaterThan(firstPerson));
    expect(output.indexOf(pose), lessThan(firstPersonEnd));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
