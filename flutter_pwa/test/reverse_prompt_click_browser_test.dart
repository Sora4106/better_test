@TestOn('browser')
library;

// ignore: deprecated_member_use
import 'dart:html' as html;
import 'dart:convert';

import 'package:betterwaifu_prompt_builder/main.dart' as app;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'support/workspace_choice.dart';

void main() {
  testWidgets('reverse results add individual tags and X only dismisses results',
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
      'selectedIds': ['scene_bedroom'],
      'personSlots': [
        {'detailed': true},
        {'detailed': true},
        {'detailed': true}
      ],
      'personSelectedIds': {
        '0': ['clothing_shirt'],
        '2': ['pose_standing']
      },
      'stepLayoutVersion': 7,
    });
    app.main();
    await enterImageWorkspace(tester);
    tester.widget<FilledButton>(
        find.byKey(const ValueKey('home-navigation-step-5'))).onPressed!();
    await tester.pumpAndSettle();
    final field = find.byWidgetPredicate((widget) =>
        widget is TextField && widget.decoration?.labelText == '貼上既有提示詞');
    await tester.enterText(field,
        '(1girl, long hair), (1girl, standing), unusual luminous lattice');
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    tester.widget<FilledButton>(
        find.widgetWithText(FilledButton, '分析並建立標籤')).onPressed!();
    await tester.pumpAndSettle();
    Finder chip(String value) => find.ancestor(
        of: find.text(value), matching: find.byType(InputChip));
    Map saved() => jsonDecode(html.window.localStorage[
        'betterwaifu_prompt_builder_state_v1']!) as Map;

    final hair = chip('長髮 · long hair');
    expect(hair, findsOneWidget);
    tester.widget<InputChip>(hair).onPressed!();
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pumpAndSettle();
    tester.widget<InputChip>(hair).onPressed!();
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pumpAndSettle();
    expect(saved()['personSelectedIds']['0'], contains('trait_long_hair'));
    expect(saved()['personSelectedIds']['0'], contains('clothing_shirt'));
    expect(saved()['personSelectedIds']['2'], contains('pose_standing'));
    expect((saved()['personSlots'] as List).length, 3);
    expect(saved()['selectedIds'], contains('scene_bedroom'));

    final pose = chip('站立 · standing');
    expect(pose, findsOneWidget);
    tester.widget<InputChip>(pose).onPressed!();
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pumpAndSettle();
    expect(saved()['personSelectedIds']['1'], contains('pose_standing'));
    expect(saved()['personSelectedIds']['0'], isNot(contains('pose_standing')));

    tester.widget<InputChip>(hair).onDeleted!();
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pumpAndSettle();
    expect(hair, findsNothing);
    expect(saved()['personSelectedIds']['0'], contains('trait_long_hair'));

    final unknown = chip('unusual luminous lattice');
    expect(unknown, findsOneWidget);
    tester.widget<InputChip>(unknown).onPressed!();
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pumpAndSettle();
    tester.widget<InputChip>(unknown).onPressed!();
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pumpAndSettle();
    expect(saved()['extraPositive'], 'unusual luminous lattice');
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });

}
