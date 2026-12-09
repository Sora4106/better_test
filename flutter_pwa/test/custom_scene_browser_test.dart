@TestOn('browser')
library;

// ignore: deprecated_member_use
import 'dart:html' as html;
import 'dart:convert';

import 'package:betterwaifu_prompt_builder/main.dart' as app;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'support/english_preview.dart';
import 'support/workspace_choice.dart';

void main() {
  testWidgets('custom scenes persist, stay outside characters and clear independently',
      (tester) async {
    final oldHandler = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exceptionAsString().startsWith(
          'ListTile background color or ink splashes may be invisible.')) return;
      debugPrint(details.exceptionAsString());
      oldHandler?.call(details);
    };
    addTearDown(() => FlutterError.onError = oldHandler);
    await tester.binding.setSurfaceSize(const Size(1440, 1050));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    html.window.localStorage['betterwaifu_prompt_builder_state_v1'] = jsonEncode({
      'selectedIds': ['scene_bedroom'],
      'personSlots': [{'detailed': true}],
      'personSelectedIds': {'0': ['clothing_shirt']},
      'stepLayoutVersion': 7,
    });
    app.main();
    await enterImageWorkspace(tester);
    tester.widget<FilledButton>(
        find.byKey(const ValueKey('home-navigation-step-5'))).onPressed!();
    await tester.pumpAndSettle();
    Finder sceneField() => find.byWidgetPredicate((widget) =>
        widget is TextField && widget.decoration?.labelText == '自訂場景提示詞');
    expect(sceneField(), findsOneWidget);
    await tester.enterText(
        sceneField(), 'floating observatory, luminous violet nebula');
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    Map saved() => jsonDecode(html.window.localStorage[
        'betterwaifu_prompt_builder_state_v1']!) as Map;
    expect(saved()['customScene'], 'floating observatory, luminous violet nebula');
    expect(saved()['selectedIds'], contains('scene_bedroom'));

    tester.widget<FilledButton>(
        find.byKey(const ValueKey('top-navigation-output'))).onPressed!();
    await tester.pumpAndSettle();
    final sceneChip = find.widgetWithText(InputChip, '自訂場景：floating observatory');
    expect(sceneChip, findsOneWidget);
    await openEnglishPreview(tester);
    final output = find.byWidgetPredicate((widget) =>
        widget is TextField && widget.readOnly && widget.maxLines == 14);
    final prompt = tester.widget<TextField>(output).controller!.text;
    expect(prompt, contains('bedroom'));
    expect(prompt, contains('shirt'));
    expect(prompt, contains('floating observatory'));
    expect(prompt.indexOf('floating observatory'), greaterThan(prompt.lastIndexOf(')')));
    expect(prompt.trimRight().endsWith('.'), isFalse);
    final savePreset = find.byIcon(Icons.bookmark_add_outlined);
    tester.widget<IconButton>(find.ancestor(
        of: savePreset, matching: find.byType(IconButton)).first).onPressed!();
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, '儲存'));
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    expect(saved()['presets'][0]['payload']['customScene'],
        'floating observatory, luminous violet nebula');
    tester.widget<InputChip>(sceneChip).onDeleted!();
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    expect(saved()['customScene'], 'luminous violet nebula');
    expect(saved()['personSelectedIds']['0'], contains('clothing_shirt'));

    await tester.pumpWidget(const SizedBox.shrink());
    app.main();
    await enterImageWorkspace(tester);
    tester.widget<FilledButton>(
        find.byKey(const ValueKey('home-navigation-step-0'))).onPressed!();
    await tester.pumpAndSettle();
    expect(sceneField(), findsNothing);
    final clearStep = find.byTooltip('清除本大項標籤');
    tester.widget<IconButton>(find.ancestor(
        of: clearStep, matching: find.byType(IconButton)).first).onPressed!();
    await tester.pumpAndSettle();
    await tester.tap(find.text('確定清除'));
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    expect(saved()['customScene'], 'luminous violet nebula');
    expect(saved()['selectedIds'], isNot(contains('scene_bedroom')));
    expect(saved()['personSelectedIds']['0'], contains('clothing_shirt'));
    tester.widget<FilledButton>(
        find.byKey(const ValueKey('top-navigation-step-5'))).onPressed!();
    await tester.pumpAndSettle();
    expect(tester.widget<TextField>(sceneField()).controller!.text,
        'luminous violet nebula');
    tester.widget<IconButton>(find.ancestor(
        of: find.byTooltip('清除本大項標籤'),
        matching: find.byType(IconButton)).first).onPressed!();
    await tester.pumpAndSettle();
    await tester.tap(find.text('確定清除'));
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    expect(saved()['customScene'], isEmpty);
    tester.widget<FilledButton>(
        find.byKey(const ValueKey('top-navigation-output'))).onPressed!();
    await tester.pumpAndSettle();
    final loadPreset = find.byIcon(Icons.restore);
    for (var i = 0; i < 8 && loadPreset.evaluate().isEmpty; i++) {
      await tester.drag(find.byType(ListView).first, const Offset(0, -700));
      await tester.pumpAndSettle();
    }
    tester.widget<IconButton>(find.ancestor(
        of: loadPreset, matching: find.byType(IconButton)).first).onPressed!();
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    expect(saved()['customScene'], 'floating observatory, luminous violet nebula');
    await tester.binding.setSurfaceSize(const Size(390, 844));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
