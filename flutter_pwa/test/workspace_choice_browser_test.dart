@TestOn('browser')
library;

// ignore: deprecated_member_use
import 'dart:html' as html;
import 'dart:convert';

import 'package:betterwaifu_prompt_builder/main.dart' as app;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('choose a workspace and switch from the bottom home button',
      (tester) async {
    final oldHandler = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exceptionAsString().startsWith(
          'ListTile background color or ink splashes may be invisible.')) return;
      debugPrint(details.exceptionAsString());
      oldHandler?.call(details);
    };
    addTearDown(() => FlutterError.onError = oldHandler);
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    html.window.localStorage['betterwaifu_prompt_builder_state_v1'] = jsonEncode({
      'workspaceMode': 'video',
      'selectedIds': ['scene_bedroom'],
      'personSlots': [{'detailed': true}],
      'personSelectedIds': {'0': ['clothing_shirt']},
      'stepLayoutVersion': 7,
    });
    app.main();
    await tester.pumpAndSettle();
    Finder key(String name) => find.byKey(ValueKey(name));
    expect(key('choose-workspace-image'), findsOneWidget);
    expect(key('choose-workspace-video'), findsOneWidget);
    expect(key('navigation-home'), findsNothing);
    expect(key('home-navigation-step-0'), findsNothing);

    tester.widget<ChoiceChip>(key('choose-workspace-image')).onSelected!(true);
    await tester.pumpAndSettle();
    expect(key('choose-workspace-image'), findsNothing);
    expect(key('choose-workspace-video'), findsNothing);
    expect(key('home-navigation-step-0'), findsOneWidget);
    final home = key('navigation-home');
    expect(home, findsOneWidget);
    expect(tester.getBottomLeft(home).dy, greaterThan(780));
    tester.widget<FilledButton>(key('home-navigation-step-0')).onPressed!();
    await tester.pumpAndSettle();
    final position = tester.getTopLeft(home);
    await tester.drag(find.byType(ListView).first, const Offset(0, -400));
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(home), position);

    tester.widget<IconButton>(home).onPressed!();
    await tester.pumpAndSettle();
    tester.widget<ChoiceChip>(key('choose-workspace-video')).onSelected!(true);
    await tester.pumpAndSettle();
    expect(find.text('影片動態分鏡'), findsOneWidget);
    expect(key('choose-workspace-video'), findsNothing);
    expect(home, findsOneWidget);
    final add = find.widgetWithText(OutlinedButton, '新增下一個場景');
    tester.widget<OutlinedButton>(add).onPressed!();
    await tester.pumpAndSettle();
    var saved = jsonDecode(html.window.localStorage[
        'betterwaifu_prompt_builder_state_v1']!) as Map;
    expect(saved['workspaceMode'], 'video');
    expect((saved['animationBeats'] as List).length, greaterThanOrEqualTo(2));
    tester.widget<IconButton>(home).onPressed!();
    await tester.pumpAndSettle();
    tester.widget<ChoiceChip>(key('choose-workspace-image')).onSelected!(true);
    await tester.pumpAndSettle();
    saved = jsonDecode(html.window.localStorage[
        'betterwaifu_prompt_builder_state_v1']!) as Map;
    expect(saved['selectedIds'], contains('scene_bedroom'));
    expect(saved['personSelectedIds']['0'], contains('clothing_shirt'));
    expect((saved['animationBeats'] as List).length, greaterThanOrEqualTo(2));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    app.main();
    await tester.pumpAndSettle();
    expect(key('choose-workspace-image'), findsOneWidget);
    expect(key('choose-workspace-video'), findsOneWidget);
    tester.widget<ChoiceChip>(key('choose-workspace-image')).onSelected!(true);
    await tester.pumpAndSettle();
    expect(key('home-navigation-step-0'), findsOneWidget);
    tester.widget<IconButton>(key('navigation-home')).onPressed!();
    await tester.pumpAndSettle();
    tester.widget<ChoiceChip>(key('choose-workspace-image')).onSelected!(true);
    await tester.pumpAndSettle();
    expect(key('home-navigation-step-0'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
