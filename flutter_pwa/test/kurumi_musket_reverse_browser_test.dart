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
  testWidgets('reverse analysis restores a weapon and its two-handed pose',
      (tester) async {
    final oldHandler = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exceptionAsString().startsWith(
          'ListTile background color or ink splashes may be invisible.')) return;
      oldHandler?.call(details);
    };
    addTearDown(() => FlutterError.onError = oldHandler);
    await tester.binding.setSurfaceSize(const Size(1440, 1050));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    const key = 'betterwaifu_prompt_builder_state_v1';
    html.window.localStorage[key] = jsonEncode({
      'personSlots': [
        {'detailed': true}
      ],
      'personSelectedIds': {
        '0': ['trait_black_hair']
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
        '(1girl, holding kurumi-style ornate flintlock musket with both hands)');
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    tester.widget<FilledButton>(
        find.widgetWithText(FilledButton, '分析並建立標籤')).onPressed!();
    await tester.pumpAndSettle();
    Finder chip(String value) => find.ancestor(
        of: find.text(value), matching: find.byType(InputChip));
    for (final value in [
      '時崎狂三・刻刻帝風格燧發長槍 · kurumi-style ornate flintlock musket',
      '雙手持已選武器 · holding selected weapon with both hands',
    ]) {
      final result = chip(value);
      expect(result, findsOneWidget);
      tester.widget<InputChip>(result).onPressed!();
      await tester.pump(const Duration(milliseconds: 250));
      await tester.pumpAndSettle();
    }
    final saved = jsonDecode(html.window.localStorage[key]!) as Map;
    expect(saved['personSelectedIds']['0'], containsAll([
      'trait_black_hair', 'object_kurumi_musket',
      'action_both_hands_holding_weapon'
    ]));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
