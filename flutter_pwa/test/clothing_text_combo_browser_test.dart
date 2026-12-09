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
  testWidgets('text-only clothing combination can be saved and applied to another person', (tester) async {
    final oldHandler = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exceptionAsString().startsWith('ListTile background color or ink splashes may be invisible.')) return;
      debugPrint(details.toString());
      oldHandler?.call(details);
    };
    addTearDown(() => FlutterError.onError = oldHandler);
    await tester.binding.setSurfaceSize(const Size(1440, 1050));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    const key = 'betterwaifu_prompt_builder_state_v1';
    html.window.localStorage[key] = jsonEncode({
      'personSlots': [
        {'detailed': true, 'clothingExtraPositive': '(lace dress:1.15), red ribbon'},
        {'detailed': true, 'clothingExtraPositive': 'leather boots'}
      ],
      'personSelectedIds': {'1': ['clothing_shirt']},
      'stepLayoutVersion': 7,
    });
    app.main();
    await enterImageWorkspace(tester);
    tester.widget<FilledButton>(find.byKey(const ValueKey('home-navigation-step-3'))).onPressed!();
    await tester.pumpAndSettle();
    final save = find.widgetWithText(OutlinedButton, '加入組合標籤');
    expect(save, findsNWidgets(2));
    tester.widget<OutlinedButton>(save.first).onPressed!();
    await tester.pumpAndSettle();
    final name = find.byWidgetPredicate((w) => w is TextField && w.decoration?.labelText == '組合中文名稱');
    await tester.enterText(name, '文字服裝');
    tester.widget<FilledButton>(find.widgetWithText(FilledButton, '儲存')).onPressed!();
    await tester.pumpAndSettle();
    Map saved() => jsonDecode(html.window.localStorage[key]!) as Map;
    final combo = (saved()['combinations'] as List).firstWhere((v) => v['name'] == '文字服裝');
    expect(combo['tagIds'], isEmpty);
    expect(combo['clothingExtraPositive'], '(lace dress:1.15), red ribbon');
    final picker = find.byKey(const PageStorageKey<String>('saved-clothing-combination-1'));
    tester.widget<ListTile>(find.descendant(of: picker, matching: find.byType(ListTile)).first).onTap!();
    await tester.pumpAndSettle();
    final item = find.byKey(PageStorageKey<String>('saved-clothing-combination-item-${combo['id']}-1'));
    tester.widget<ListTile>(find.descendant(of: item, matching: find.byType(ListTile)).first).onTap!();
    await tester.pumpAndSettle();
    final apply = find.descendant(of: item, matching: find.widgetWithText(FilledButton, '套用到此人物'));
    tester.widget<FilledButton>(apply).onPressed!();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    expect(saved()['personSlots'][1]['clothingExtraPositive'], contains('(lace dress:1.15)'));
    expect(saved()['personSlots'][1]['clothingExtraPositive'], contains('leather boots'));
    expect(saved()['personSelectedIds']['1'], contains('clothing_shirt'));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
