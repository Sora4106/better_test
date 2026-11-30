@TestOn('browser')
library;

// ignore: deprecated_member_use
import 'dart:html' as html;
import 'dart:convert';

import 'package:betterwaifu_prompt_builder/clothing_part_glyph.dart';
import 'package:betterwaifu_prompt_builder/main.dart' as app;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'support/workspace_choice.dart';
import 'support/english_preview.dart';

void main() {
  testWidgets(
      'new detail labels can be searched and stay in their prompt scope',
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
          'face_smile',
          'expr_looking_into_distance',
          'pose_adjusting_hair_ribbon',
          'clothing_shirt',
          'clothing_scope_top_detail_embroidered_trim',
          'clothing_scope_top_material_satin_sheen',
        ],
        '1': ['expr_soft_blush'],
      },
      'selectedIds': [
        'interaction_sharing_umbrella',
        'scene_light_through_leaves',
        'scene_atmosphere_mist_over_water',
      ],
      'stepLayoutVersion': 7,
    });
    app.main();
    await enterImageWorkspace(tester);
    await tester.pumpAndSettle();

    final search = find.byWidgetPredicate((widget) =>
        widget is TextField &&
        widget.decoration?.hintText == '搜尋中英文標籤、姿勢套件、服裝套裝…');
    for (final query in ['共撐一把傘', 'sharing an umbrella']) {
      await tester.enterText(search, query);
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pumpAndSettle();
      expect(
          find.textContaining('共撐一把傘  ·  sharing an umbrella'), findsOneWidget);
    }
    await tester.enterText(search, '');
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.vertical_align_bottom).last);
    await tester.pumpAndSettle();
    await openEnglishPreview(tester);
    String output() => tester
        .widget<TextField>(find.byWidgetPredicate((widget) =>
            widget is TextField && widget.readOnly && widget.maxLines == 14))
        .controller!
        .text;
    final before = output();
    expect(before, contains('looking into the distance'));
    expect(before, contains('adjusting hair ribbon'));
    expect(before, contains('embroidered trim on shirt'));
    expect(before, contains('shirt with a satin sheen'));
    expect(before, contains('soft blush'));
    expect(before, contains('sharing an umbrella'));
    expect(before, contains('sunlight filtering through leaves'));
    expect(before, contains('mist over water'));
    final top = find.byWidgetPredicate(
        (widget) => widget is ClothingVisibilityButton && widget.part == 'top');
    expect(top, findsOneWidget);
    tester.widget<ClothingVisibilityButton>(top).onPressed();
    await tester.pumpAndSettle();
    expect(output(), isNot(contains('embroidered trim on shirt')));
    expect(output(), isNot(contains('shirt with a satin sheen')));
    expect(output(), contains('adjusting hair ribbon'));
    tester.widget<ClothingVisibilityButton>(top).onPressed();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    expect(output(), contains('shirt with a satin sheen'));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
