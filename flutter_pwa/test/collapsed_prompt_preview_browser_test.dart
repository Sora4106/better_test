@TestOn('browser')
library;

// ignore: deprecated_member_use
import 'dart:html' as html;
// ignore: deprecated_member_use
import 'dart:js' as js;
import 'dart:convert';

import 'package:betterwaifu_prompt_builder/main.dart' as app;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'support/workspace_choice.dart';
import 'support/english_preview.dart';

void main() {
  testWidgets('English preview loads on demand while copy and selections remain available',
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
    await tester.pumpAndSettle();
    tester.widget<FilledButton>(
        find.byKey(const ValueKey('home-navigation-step-0'))).onPressed!();
    await tester.pumpAndSettle();
    expect(find.text('本大項已選中文標籤'), findsNothing);
    expect(find.text('本大項英文輸出（保留括號位置）'), findsNothing);
    tester.widget<FilledButton>(
        find.byKey(const ValueKey('top-navigation-output'))).onPressed!();
    await tester.pumpAndSettle();
    expect(find.text('中文翻譯與記憶欄位'), findsOneWidget);
    final preview = find.byKey(const ValueKey('english-prompt-preview'));
    final field = find.byWidgetPredicate((widget) =>
        widget is TextField && widget.readOnly && widget.maxLines == 14);
    expect(preview, findsOneWidget);
    expect(field, findsNothing);
    js.context.callMethod('eval', [
      "Object.defineProperty(navigator, 'clipboard', {configurable:true, value:null}); document.execCommand = function() { window.__bwCopied = document.activeElement.value; return true; };"
    ]);
    tester.widget<IconButton>(find.byKey(
        const ValueKey('bottom-copy-positive'))).onPressed!();
    await tester.pump();
    expect(js.context['__bwCopied'], contains('bedroom'));
    expect(js.context['__bwCopied'], contains('shirt'));
    expect(field, findsNothing);
    tester.widget<IconButton>(find.byKey(
        const ValueKey('bottom-copy-negative'))).onPressed!();
    await tester.pump();
    expect(js.context['__bwCopied'], contains('lowres'));
    await openEnglishPreview(tester);
    expect(field, findsOneWidget);
    final text = tester.widget<TextField>(field).controller!.text;
    expect(text, contains('bedroom'));
    expect(text, contains('shirt'));
    final previewTitle = find.text('英文提示詞總覽 · English prompt');
    await tester.ensureVisible(previewTitle);
    await tester.tap(previewTitle);
    await tester.pumpAndSettle();
    expect(field, findsNothing);
    final saved = jsonDecode(html.window.localStorage[
        'betterwaifu_prompt_builder_state_v1']!) as Map;
    expect(saved['selectedIds'], contains('scene_bedroom'));
    expect(saved['personSelectedIds']['0'], contains('clothing_shirt'));
    await tester.binding.setSurfaceSize(const Size(390, 844));
    await tester.pumpAndSettle();
    await openEnglishPreview(tester);
    expect(field, findsOneWidget);
    expect(tester.widget<TextField>(field).controller!.text, contains('bedroom'));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
