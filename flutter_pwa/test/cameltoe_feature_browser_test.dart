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
  testWidgets('cameltoe is an adult body feature that can be selected',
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
      'personSlots': [{'detailed': true}],
      'showAdult': false,
      'stepLayoutVersion': 7,
    });
    app.main();
    await enterImageWorkspace(tester);
    final search = find.byWidgetPredicate((widget) => widget is TextField &&
        widget.decoration?.hintText == '搜尋中英文標籤、姿勢套件、服裝套裝…');
    await tester.enterText(search, '駱駝蹄');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    final feature = find.ancestor(
      of: find.textContaining('駱駝蹄（衣物凸顯輪廓）  ·  cameltoe'),
      matching: find.byType(FilterChip),
    );
    expect(feature, findsNothing);
    tester.widget<Switch>(find.byKey(const ValueKey('image-adult-switch')))
        .onChanged!(true);
    await tester.pumpAndSettle();
    expect(feature, findsOneWidget);
    tester.widget<FilterChip>(feature).onSelected!(true);
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pumpAndSettle();
    final saved = jsonDecode(html.window.localStorage[
        'betterwaifu_prompt_builder_state_v1']!) as Map;
    expect(saved['personSelectedIds']['0'], contains('trait_cameltoe'));
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
