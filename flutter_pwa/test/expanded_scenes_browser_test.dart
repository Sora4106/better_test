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
import 'support/english_preview.dart';

void main() {
  testWidgets(
      'all new scenes are accessible and scene choices persist together',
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
      'stepLayoutVersion': 7,
    });
    app.main();
    await enterImageWorkspace(tester);
    await tester.pumpAndSettle();
    tester.widget<FilledButton>(find.byKey(const ValueKey('home-navigation-step-0'))).onPressed!();
    await tester.pumpAndSettle();
    final dynamic state = tester.state(find.byType(app.PromptBuilderApp));
    for (final scene in expandedScenes) {
      final actual = Set<String>.from(
          state.debugSceneIdsForCategory(sceneCategoryNames[scene.category]!));
      expect(actual, contains(scene.id), reason: scene.en);
    }
    expect(
        Set<String>.from(
            state.debugSceneIdsForCategory(sceneCategoryNames['home']!)),
        contains('scene_bedroom'));
    expect(
        Set<String>.from(
            state.debugSceneIdsForCategory(sceneCategoryNames['water']!)),
        contains('scene_beach'));

    Future<void> selectScene(String category, String label) async {
      final chip =
          find.widgetWithText(ChoiceChip, sceneCategoryNames[category]!);
      expect(chip, findsOneWidget);
      tester.widget<ChoiceChip>(chip).onSelected!(true);
      await tester.pumpAndSettle();
      final scene = find.widgetWithText(FilterChip, label);
      expect(scene, findsOneWidget);
      tester.widget<FilterChip>(scene).onSelected!(true);
      await tester.pumpAndSettle();
      expect(find.text('標籤可能互相衝突'), findsNothing);
    }

    await selectScene('home', '陽光灑落的閣樓臥室  ·  sunlit attic bedroom');
    await selectScene('water', '湖畔木造碼頭  ·  wooden dock by a lake');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    final saved = jsonDecode(
            html.window.localStorage['betterwaifu_prompt_builder_state_v1']!)
        as Map;
    expect(
        saved['selectedIds'],
        containsAll([
          'scene_bedroom',
          'scene_beach',
          'scene_expanded_sunlit_attic_bedroom',
          'scene_expanded_wooden_dock_by_a_lake',
        ]));
    final search = find.byWidgetPredicate((widget) =>
        widget is TextField &&
        widget.decoration?.hintText == '搜尋中英文標籤、姿勢套件、服裝套裝…');
    await tester.enterText(search, 'glowing mushrooms');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    expect(find.textContaining('forest of glowing mushrooms'), findsWidgets);
    await tester.enterText(search, '閣樓縫紉室');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    expect(find.textContaining('attic sewing room'), findsWidgets);
    await tester.enterText(search, '');
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    app.main();
    await enterImageWorkspace(tester);
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.vertical_align_bottom).last);
    await tester.pumpAndSettle();
    await openEnglishPreview(tester);
    final output = tester
        .widget<TextField>(find.byWidgetPredicate((widget) =>
            widget is TextField && widget.readOnly && widget.maxLines == 14))
        .controller!
        .text;
    expect(output, contains('sunlit attic bedroom'));
    expect(output, contains('wooden dock by a lake'));
    expect(output, contains('bedroom'));
    expect(output, contains('beach'));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
