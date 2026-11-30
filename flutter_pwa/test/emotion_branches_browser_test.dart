@TestOn('browser')
library;

// ignore: deprecated_member_use
import 'dart:html' as html;
import 'dart:convert';

import 'package:betterwaifu_prompt_builder/main.dart' as app;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'support/workspace_choice.dart';
import 'support/english_preview.dart';

void main() {
  testWidgets('emotion branches remain independent and refinements persist',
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
        {'detailed': true},
        {'detailed': true},
      ],
      'personSelectedIds': {
        '0': ['pose_head_chin_raised', 'adult_emotion_stage_building'],
        '1': ['adult_emotion_stage_afterglow'],
      },
      'selectedIds': ['interaction_sitting_back_to_back'],
      'showAdult': true,
      'stepLayoutVersion': 7,
    });
    app.main();
    await enterImageWorkspace(tester);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('home-navigation-step-4')));
    await tester.pumpAndSettle();

    for (final branch in ['gentle', 'shy', 'playful', 'dreamy']) {
      final group = find.byKey(PageStorageKey('emotion-branch:0:$branch'));
      expect(group, findsOneWidget);
      final header =
          find.descendant(of: group, matching: find.byType(ListTile)).first;
      tester.widget<ListTile>(header).onTap!();
      await tester.pumpAndSettle();
      for (var level = 1; level <= 4; level++) {
        expect(
            find.byKey(ValueKey(
                'adult-emotion-stage:0:adult_emotion_stage_${branch}_$level')),
            findsOneWidget);
      }
      final stage = find.byKey(
          ValueKey('adult-emotion-stage:0:adult_emotion_stage_${branch}_3'));
      tester.widget<ChoiceChip>(stage).onSelected!(true);
      await tester.pumpAndSettle();
      expect(tester.widget<ChoiceChip>(stage).selected, isTrue);
    }

    for (final branch in ['anticipation', 'surprise']) {
      final group = find.byKey(PageStorageKey('emotion-branch:0:$branch'));
      expect(group, findsOneWidget);
      final header =
          find.descendant(of: group, matching: find.byType(ListTile)).first;
      tester.widget<ListTile>(header).onTap!();
      await tester.pumpAndSettle();
      for (var level = 1; level <= 5; level++) {
        final stage = find.byKey(ValueKey(
            'adult-emotion-stage:0:adult_emotion_stage_${branch}_$level'));
        expect(stage, findsOneWidget);
        tester.widget<ChoiceChip>(stage).onSelected!(true);
        await tester.pumpAndSettle();
        expect(tester.widget<ChoiceChip>(stage).selected, isTrue);
      }
    }

    void refine(String category, String value) {
      final field = find.byKey(ValueKey('emotion-refinement:0:$category'));
      tester.widget<DropdownButtonFormField<String>>(field).onChanged!(value);
    }

    refine('eyes', 'looking down');
    refine('mouth', 'soft smile');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    final saved = jsonDecode(
            html.window.localStorage['betterwaifu_prompt_builder_state_v1']!)
        as Map;
    expect(
        saved['personSelectedIds']['0'],
        containsAll([
          'pose_head_chin_raised',
          'adult_emotion_stage_surprise_5',
        ]));
    expect(saved['personSelectedIds']['0'],
        isNot(contains('adult_emotion_stage_building')));
    expect(saved['personSelectedIds']['1'],
        contains('adult_emotion_stage_afterglow'));
    expect(saved['personSlots'][0]['emotionStageOverrides'],
        {'eyes': 'looking down', 'mouth': 'soft smile'});
    expect(saved['personSlots'][1]['emotionStageOverrides'], isEmpty);
    expect(saved['selectedIds'], contains('interaction_sitting_back_to_back'));

    await tester.tap(find.byIcon(Icons.vertical_align_bottom).last);
    await tester.pumpAndSettle();
    await openEnglishPreview(tester);
    String output() => tester
        .widget<TextField>(find.byWidgetPredicate((widget) =>
            widget is TextField && widget.readOnly && widget.maxLines == 14))
        .controller!
        .text;
    expect(output(), contains('relieved expression, looking down, soft smile'));
    expect(output(), contains('relaxed expression, soft smile'));
    expect(output(), contains('sitting back to back'));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    app.main();
    await enterImageWorkspace(tester);
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.vertical_align_bottom).last);
    await tester.pumpAndSettle();
    await openEnglishPreview(tester);
    expect(output(), contains('relieved expression, looking down, soft smile'));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
