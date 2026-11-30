@TestOn('browser')
library;

// ignore: deprecated_member_use
import 'dart:html' as html;
import 'dart:convert';

import 'package:betterwaifu_prompt_builder/expanded_scene_data.dart';
import 'package:betterwaifu_prompt_builder/main.dart' as app;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('simple and full layouts keep selections and expose all groups',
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
      'selectedIds': ['scene_bedroom', 'scene_beach'],
      'personSlots': [
        {'detailed': true}
      ],
      'personSelectedIds': {
        '0': ['clothing_shirt', 'top_color_red', 'pose_head_chin_raised']
      },
      'stepLayoutVersion': 7,
    });
    app.main();
    await tester.pumpAndSettle();
    expect(
        tester
            .widget<ChoiceChip>(find.byKey(const ValueKey('layout-simple')))
            .selected,
        isTrue);
    expect(find.widgetWithText(ChoiceChip, sceneCategoryNames['home']!),
        findsOneWidget);
    expect(find.widgetWithText(ChoiceChip, sceneCategoryNames['water']!),
        findsOneWidget);
    final advanced = sceneCategoryNames['fantasy_outside']!;
    expect(find.widgetWithText(ChoiceChip, advanced), findsNothing);
    final more = find.ancestor(
      of: find.textContaining('更多分類（'),
      matching: find.byType(TextButton),
    );
    expect(more, findsOneWidget);
    tester.widget<TextButton>(more).onPressed!();
    await tester.pumpAndSettle();
    expect(find.widgetWithText(ChoiceChip, advanced), findsOneWidget);
    tester
        .widget<ChoiceChip>(find.widgetWithText(ChoiceChip, advanced))
        .onSelected!(true);
    await tester.pumpAndSettle();
    final scene = find.widgetWithText(
        FilterChip, '天空之城的石橋  ·  stone bridge in a floating city');
    expect(scene, findsOneWidget);
    tester.widget<FilterChip>(scene).onSelected!(true);
    await tester.pumpAndSettle();
    tester
        .widget<ChoiceChip>(find.byKey(const ValueKey('layout-full')))
        .onSelected!(true);
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    expect(
        tester
            .widget<ChoiceChip>(find.byKey(const ValueKey('layout-full')))
            .selected,
        isTrue);
    final saved = jsonDecode(
            html.window.localStorage['betterwaifu_prompt_builder_state_v1']!)
        as Map;
    expect(saved['simpleLayout'], isFalse);
    expect(
        saved['selectedIds'],
        containsAll([
          'scene_bedroom',
          'scene_beach',
          'scene_expanded_stone_bridge_in_a_floating_city',
        ]));
    expect(
        saved['personSelectedIds']['0'],
        containsAll([
          'clothing_shirt',
          'top_color_red',
          'pose_head_chin_raised',
        ]));
    await tester.pumpWidget(const SizedBox.shrink());
    app.main();
    await tester.pumpAndSettle();
    expect(
        tester
            .widget<ChoiceChip>(find.byKey(const ValueKey('layout-full')))
            .selected,
        isTrue);
    expect(find.widgetWithText(ChoiceChip, advanced), findsOneWidget);
    expect(tester.takeException(), isNull);
    tester
        .widget<ChoiceChip>(find.byKey(const ValueKey('layout-simple')))
        .onSelected!(true);
    await tester.pumpAndSettle();
    tester
        .widget<FilledButton>(find.widgetWithText(FilledButton, '5 姿勢與互動'))
        .onPressed!();
    await tester.pumpAndSettle();
    expect(find.widgetWithText(ChoiceChip, '⑥ 動態／獸人姿勢'), findsNothing);
    final morePoses = find.byKey(const ValueKey('more-pose-sections:0'));
    expect(morePoses, findsOneWidget);
    tester.widget<TextButton>(morePoses).onPressed!();
    await tester.pumpAndSettle();
    expect(find.widgetWithText(ChoiceChip, '⑥ 動態／獸人姿勢'), findsOneWidget);
    await tester.binding.setSurfaceSize(const Size(390, 844));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });
}
