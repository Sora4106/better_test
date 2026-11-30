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
  testWidgets('new labels and per-person stage refinements survive together',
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
        '0': [
          'adult_emotion_stage_building',
          'expr_looking_through_eyelashes',
          'pose_hand_shielding_eyes',
          'clothing_shirt',
          'clothing_scope_top_material_silk_sheen',
          'clothing_scope_top_detail_embroidered_floral_pattern',
        ],
        '1': ['adult_emotion_stage_intense'],
      },
      'selectedIds': [
        'interaction_sitting_back_to_back',
        'scene_light_through_curtains',
        'scene_atmosphere_morning_mist',
      ],
      'showAdult': true,
      'stepLayoutVersion': 7,
    });
    app.main();
    await enterImageWorkspace(tester);
    await tester.pumpAndSettle();
    final search = find.byWidgetPredicate((widget) =>
        widget is TextField &&
        widget.decoration?.hintText == '搜尋中英文標籤、姿勢套件、服裝套裝…');
    await tester.enterText(search, 'reflected light');
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    expect(find.textContaining('反射光  ·  reflected light'), findsOneWidget);
    await tester.enterText(search, '');
    await tester.pumpAndSettle();
    final poseStep = find.byKey(const ValueKey('home-navigation-step-4'));
    await tester.ensureVisible(poseStep);
    await tester.tap(poseStep);
    await tester.pumpAndSettle();
    void refine(int person, String type, String value) {
      final field = find.byKey(ValueKey('emotion-refinement:$person:$type'));
      expect(field, findsOneWidget);
      tester.widget<DropdownButtonFormField<String>>(field).onChanged!(value);
    }

    refine(0, 'eyes', 'open eyes');
    refine(0, 'blush', '__none__');
    refine(0, 'mouth', 'closed mouth');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    final state = jsonDecode(
            html.window.localStorage['betterwaifu_prompt_builder_state_v1']!)
        as Map<String, dynamic>;
    final people = state['personSlots'] as List;
    expect(people[0]['emotionStageOverrides'], {
      'eyes': 'open eyes',
      'blush': '__none__',
      'mouth': 'closed mouth',
    });
    expect(people[1]['emotionStageOverrides'], isEmpty);
    await tester.tap(find.byIcon(Icons.vertical_align_bottom).last);
    await tester.pumpAndSettle();
    await openEnglishPreview(tester);
    final output = tester
        .widget<TextField>(find.byWidgetPredicate((widget) =>
            widget is TextField && widget.readOnly && widget.maxLines == 14))
        .controller!
        .text;
    expect(output, contains('open eyes, closed mouth'));
    expect(output, isNot(contains('half-closed eyes')));
    expect(output, contains('heavy blush, closed eyes, open mouth'));
    expect(output, contains('looking through eyelashes'));
    expect(output, contains('hand shielding eyes'));
    expect(output, contains('shirt with a silk sheen'));
    expect(output, contains('embroidered floral pattern on shirt'));
    expect(output, contains('sitting back to back'));
    expect(output, contains('light through curtains'));
    expect(output, contains('thin morning mist'));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    app.main();
    await enterImageWorkspace(tester);
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.vertical_align_bottom).last);
    await tester.pumpAndSettle();
    await openEnglishPreview(tester);
    final reloaded = tester
        .widget<TextField>(find.byWidgetPredicate((widget) =>
            widget is TextField && widget.readOnly && widget.maxLines == 14))
        .controller!
        .text;
    expect(reloaded, contains('open eyes, closed mouth'));
    expect(reloaded, contains('heavy blush, closed eyes, open mouth'));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
