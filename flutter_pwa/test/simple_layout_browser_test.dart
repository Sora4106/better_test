@TestOn('browser')
library;

// ignore: deprecated_member_use
import 'dart:html' as html;
import 'dart:convert';
import 'package:betterwaifu_prompt_builder/expanded_scene_data.dart';
import 'package:betterwaifu_prompt_builder/main.dart' as app;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'support/workspace_choice.dart';

void main() {
  testWidgets(
      'all groups visible while old layout preference preserves selections',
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
      'simpleLayout': true,
    });
    app.main();
    await enterImageWorkspace(tester);
    await tester.pumpAndSettle();
    tester.widget<FilledButton>(find.byKey(const ValueKey('home-navigation-step-0'))).onPressed!();
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('layout-simple')), findsNothing);
    expect(find.byKey(const ValueKey('layout-full')), findsNothing);
    final advanced = sceneCategoryNames['fantasy_outside']!;
    expect(find.widgetWithText(ChoiceChip, advanced), findsOneWidget);
    tester
        .widget<ChoiceChip>(find.widgetWithText(ChoiceChip, advanced))
        .onSelected!(true);
    await tester.pumpAndSettle();
    final scene = find.widgetWithText(
        FilterChip, '天空之城的石橋  ·  stone bridge in a floating city');
    tester.widget<FilterChip>(scene).onSelected!(true);
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    final saved = jsonDecode(
            html.window.localStorage['betterwaifu_prompt_builder_state_v1']!)
        as Map;
    expect(saved.containsKey('simpleLayout'), isFalse);
    expect(
        saved['selectedIds'],
        containsAll([
          'scene_bedroom',
          'scene_beach',
          'scene_expanded_stone_bridge_in_a_floating_city'
        ]));
    expect(
        saved['personSelectedIds']['0'],
        containsAll(
            ['clothing_shirt', 'top_color_red', 'pose_head_chin_raised']));
    await tester.pumpWidget(const SizedBox.shrink());
    app.main();
    await enterImageWorkspace(tester);
    await tester.pumpAndSettle();
    tester.widget<FilledButton>(find.byKey(const ValueKey('home-navigation-step-0'))).onPressed!();
    await tester.pumpAndSettle();
    expect(find.widgetWithText(ChoiceChip, advanced), findsOneWidget);
    tester
        .widget<FilledButton>(find.byKey(const ValueKey('top-navigation-step-4')))
        .onPressed!();
    await tester.pumpAndSettle();
    expect(find.widgetWithText(ChoiceChip, '⑥ 動態／獸人姿勢'), findsOneWidget);
    expect(find.byKey(const ValueKey('more-pose-sections:0')), findsNothing);
    await tester.binding.setSurfaceSize(const Size(390, 844));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
