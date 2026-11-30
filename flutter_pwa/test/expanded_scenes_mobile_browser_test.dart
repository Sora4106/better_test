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
  testWidgets('scene categories remain usable on a narrow screen',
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
        jsonEncode({'stepLayoutVersion': 7, 'stepIndex': 0});
    app.main();
    await enterImageWorkspace(tester);
    await tester.pumpAndSettle();
    tester.widget<FilledButton>(find.byKey(const ValueKey('home-navigation-step-0'))).onPressed!();
    await tester.pumpAndSettle();
    final category =
        find.widgetWithText(ChoiceChip, sceneCategoryNames['home']!);
    expect(category, findsOneWidget);
    tester.widget<ChoiceChip>(category).onSelected!(true);
    await tester.pumpAndSettle();
    await tester.binding.setSurfaceSize(const Size(390, 844));
    await tester.pumpAndSettle();
    tester.widget<FilledButton>(find.byKey(const ValueKey('top-navigation-step-0'))).onPressed!();
    await tester.pumpAndSettle();
    final scene =
        find.widgetWithText(FilterChip, '陽光灑落的閣樓臥室  ·  sunlit attic bedroom');
    for (var i = 0; i < 8 && scene.evaluate().isEmpty; i++) {
      await tester.dragFrom(const Offset(300, 700), const Offset(0, -500));
      await tester.pumpAndSettle();
    }
    expect(scene, findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });
}
