@TestOn('browser')
library;

import 'dart:convert';
// ignore: deprecated_member_use
import 'dart:html' as html;

import 'package:betterwaifu_prompt_builder/main.dart' as app;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'support/english_preview.dart';
import 'support/workspace_choice.dart';

void main() {
  testWidgets('position, independent copy and reversible prompt snapshots',
      (tester) async {
    final oldHandler = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exceptionAsString().startsWith(
          'ListTile background color or ink splashes may be invisible.'))
        return;
      debugPrint(details.toString());
      oldHandler?.call(details);
    };
    addTearDown(() => FlutterError.onError = oldHandler);
    await tester.binding.setSurfaceSize(const Size(1440, 1050));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    const storage = 'betterwaifu_prompt_builder_state_v1';
    html.window.localStorage[storage] = jsonEncode({
      'stepLayoutVersion': 7,
      'personSlots': [
        {
          'detailed': true,
          'clothingExtraPositive': 'satin scarf',
          'poseExtraPositive': 'waving'
        },
        {'detailed': true, 'gender': '男性', 'poseExtraPositive': 'running'},
      ],
      'personSelectedIds': {
        '0': ['trait_long_hair', 'clothing_shirt', 'top_color_blue'],
        '1': ['pose_standing']
      },
      'selectedIds': ['scene_bedroom'],
      'sharedPoseExtra': 'holding hands',
      'tagUsageCounts': {'pose_standing': 9},
      'customNegativeTranslations': {'xyz': '自訂詞'},
    });
    Map saved() => jsonDecode(html.window.localStorage[storage]!) as Map;
    Finder key(String id) => find.byKey(ValueKey(id));
    Future<void> settle() async {
      await tester.pumpAndSettle();
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pumpAndSettle();
    }

    Future<void> icon(String id) async {
      tester.widget<IconButton>(key(id)).onPressed!();
      await settle();
    }

    Future<void> place(int index, String id) async {
      tester
          .widget<DropdownButton<String>>(key('placement-$index-horizontal'))
          .onChanged!(id);
      await settle();
    }

    app.main();
    await enterImageWorkspace(tester);
    tester.widget<FilledButton>(key('home-navigation-step-1')).onPressed!();
    await settle();
    await place(0, 'person_placement_left');
    await place(1, 'person_placement_right');
    await icon('copy-person-0');
    tester.widget<DropdownButton<int>>(key('copy-person-target')).onChanged!(1);
    await settle();
    tester.widget<ChoiceChip>(key('copy-scope-clothing')).onSelected!(true);
    await settle();
    await tester.tap(key('copy-person-confirm'));
    await settle();
    final ids = saved()['personSelectedIds']['1'];
    expect(
        ids,
        containsAll([
          'pose_standing',
          'person_placement_right',
          'clothing_shirt',
          'top_color_blue'
        ]));
    expect(ids, isNot(contains('trait_long_hair')));
    expect(saved()['personSlots'][1]['poseExtraPositive'], 'running');
    expect(saved()['personSlots'][1]['clothingExtraPositive'], 'satin scarf');
    await icon('open-prompt-history');
    await tester.tap(key('history-save'));
    await settle();
    await tester.tap(find.text('關閉').last);
    await settle();
    await icon('copy-person-0');
    await tester.tap(key('copy-person-confirm'));
    await settle();
    expect(saved()['personSlots'], hasLength(3));
    expect(saved()['personSelectedIds']['2'],
        isNot(contains('person_placement_left')));
    await place(0, 'person_placement_center');
    await icon('open-prompt-history');
    await tester.tap(find
        .descendant(
            of: find.byType(AlertDialog), matching: find.byType(ExpansionTile))
        .first);
    await settle();
    await tester.ensureVisible(find.text('還原設定'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('還原設定'));
    await settle();
    expect(saved()['personSlots'], hasLength(2));
    expect(
        saved()['personSelectedIds']['0'], contains('person_placement_left'));
    expect(saved()['tagUsageCounts']['pose_standing'], 9);
    expect(saved()['customNegativeTranslations']['xyz'], '自訂詞');
    expect(saved()['sharedPoseExtra'], 'holding hands');
    expect(saved()['promptHistory'], hasLength(2));
    await openEnglishPreview(tester);
    final output = tester
        .widget<TextField>(find.byWidgetPredicate(
            (w) => w is TextField && w.readOnly && w.maxLines == 14))
        .controller!
        .text;
    expect(output, contains('on the left side of the frame'));
    expect(output, contains('on the right side of the frame'));
    expect(output, contains('holding hands'));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  }, timeout: const Timeout(Duration(minutes: 3)));
}
