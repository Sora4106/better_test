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
  testWidgets('central navigation opens a pinned, responsive toolbar and preserves data', (tester) async {
    final oldHandler = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exceptionAsString().startsWith('ListTile background color or ink splashes may be invisible.')) return;
      debugPrint(details.exceptionAsString());
      debugPrintStack(stackTrace: details.stack);
      oldHandler?.call(details);
    };
    addTearDown(() => FlutterError.onError = oldHandler);
    await tester.binding.setSurfaceSize(const Size(1440, 1000));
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
    Finder key(String name) => find.byKey(ValueKey(name));
    expect(key('home-navigation-step-0'), findsOneWidget);
    expect(key('top-navigation-step-0'), findsNothing);
    expect(find.text('顯示圖片 18+ 標籤'), findsNothing);
    expect(find.text('+18'), findsOneWidget);
    final toggle = tester.widget<Switch>(key('image-adult-switch'));
    toggle.onChanged!(true);
    await tester.pumpAndSettle();
    expect(tester.widget<Switch>(key('image-adult-switch')).value, isTrue);

    tester.widget<FilledButton>(key('home-navigation-step-3')).onPressed!();
    await tester.pumpAndSettle();
    expect(key('home-navigation-step-3'), findsNothing);
    for (var i = 0; i < 7; i++) {
      expect(key('top-navigation-step-$i'), findsOneWidget);
    }
    expect(key('top-navigation-output'), findsOneWidget);
    expect(key('top-navigation-copy-positive'), findsNothing);
    expect(key('top-navigation-copy-negative'), findsNothing);
    expect(key('bottom-copy-positive'), findsOneWidget);
    expect(key('bottom-copy-negative'), findsOneWidget);
    expect(tester.widget<IconButton>(key('bottom-copy-positive')).onPressed, isNotNull);
    expect(tester.widget<IconButton>(key('bottom-copy-negative')).onPressed, isNotNull);
    final first = tester.getTopLeft(key('top-navigation-step-0'));
    final fourth = tester.getTopLeft(key('top-navigation-step-3'));
    final fifth = tester.getTopLeft(key('top-navigation-step-4'));
    final output = tester.getTopLeft(key('top-navigation-output'));
    final copy = tester.getTopLeft(key('bottom-copy-positive'));
    expect(first.dy, fourth.dy);
    expect(fifth.dy, output.dy);
    expect(fifth.dy, greaterThan(first.dy));
    final home = tester.getTopLeft(key('navigation-home'));
    final negative = tester.getTopLeft(key('bottom-copy-negative'));
    expect(copy.dy, home.dy);
    expect(home.dy, negative.dy);
    expect(copy.dx, lessThan(home.dx));
    expect(home.dx, lessThan(negative.dx));
    expect(tester.widget<IconButton>(key('bottom-copy-positive')).style!.shape!.resolve({}), isA<CircleBorder>());
    final beforeScroll = tester.getTopLeft(key('top-navigation-step-0'));
    await tester.drag(find.byType(ListView).first, const Offset(0, -500));
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(key('top-navigation-step-0')), beforeScroll);

    await tester.binding.setSurfaceSize(const Size(390, 844));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(key('top-navigation-step-6'), findsOneWidget);
    tester.widget<FilledButton>(key('top-navigation-output')).onPressed!();
    await tester.pumpAndSettle();
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    expect(find.text('輸出結果'), findsOneWidget);
    final saved = jsonDecode(html.window.localStorage['betterwaifu_prompt_builder_state_v1']!) as Map;
    expect(saved['selectedIds'], contains('scene_bedroom'));
    expect(saved['personSelectedIds']['0'], contains('clothing_shirt'));
    expect(saved['showAdult'], isTrue);
    tester.widget<IconButton>(key('navigation-home')).onPressed!();
    await tester.pumpAndSettle();
    expect(key('choose-workspace-image'), findsOneWidget);
    expect(key('choose-workspace-video'), findsOneWidget);
    await enterImageWorkspace(tester);
    expect(key('home-navigation-step-0'), findsOneWidget);
    expect(key('top-navigation-step-0'), findsNothing);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
