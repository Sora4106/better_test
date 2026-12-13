@TestOn('browser')
library;

// ignore: deprecated_member_use
import 'dart:html' as html;
import 'dart:convert';
import 'package:betterwaifu_prompt_builder/main.dart' as app;
import 'package:betterwaifu_prompt_builder/sleep_divine_pose_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'support/english_preview.dart';
import 'support/workspace_choice.dart';

void main() {
  testWidgets('sleep and lightning packages are searchable, scoped and reversible', (tester) async {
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
    const key = 'betterwaifu_prompt_builder_state_v1';
    html.window.localStorage[key] = jsonEncode({
      'personSlots': [
        {'detailed': true, 'poseExtraPositive': 'existing independent pose'},
        {'detailed': true}
      ],
      'personSelectedIds': {'0': ['trait_black_hair'], '1': ['pose_standing']},
      'selectedIds': ['scene_bedroom', 'camera_from_above'],
      'stepLayoutVersion': 7,
    });
    Map saved() => jsonDecode(html.window.localStorage[key]!) as Map;
    app.main();
    await enterImageWorkspace(tester);
    final search = find.byWidgetPredicate((w) => w is TextField &&
        w.decoration?.hintText == '搜尋中英文標籤、姿勢套件、服裝套裝…');
    Future<void> query(String value) async {
      await tester.enterText(search, value);
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pumpAndSettle();
    }
    final sleep = sleepPosePackages.first;
    final lightning = divineLightningPosePackages.first;
    await query('仰躺安穩睡');
    tester.widget<ListTile>(find.widgetWithText(ListTile, sleep.name)).onTap!();
    await tester.pumpAndSettle();
    await query('天雷降臨');
    tester.widget<ListTile>(find.widgetWithText(ListTile, lightning.name)).onTap!();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    expect(saved()['personSlots'][0]['poseExtraPositive'], contains(sleep.naturalPrompt));
    expect(saved()['personSlots'][0]['poseExtraPositive'], contains(lightning.naturalPrompt));
    expect(saved()['personSlots'][0]['poseExtraPositive'], contains('existing independent pose'));
    expect(saved()['personSlots'][1]['poseExtraPositive'], isEmpty);
    expect(saved()['selectedIds'], containsAll(['scene_bedroom', 'camera_from_above']));
    await query('');
    await openEnglishPreview(tester);
    final output = tester.widget<TextField>(find.byWidgetPredicate((w) =>
        w is TextField && w.readOnly && w.maxLines == 14)).controller!.text;
    expect(output, contains('arms resting naturally beside body'));
    expect(output, contains('lightning striking the exact targeted ground point'));
    expect(output, contains('existing independent pose'));
    tester.widget<IconButton>(find.byKey(const ValueKey('navigation-home'))).onPressed!();
    await tester.pumpAndSettle();
    await enterImageWorkspace(tester);
    await query('仰躺安穩睡');
    tester.widget<ListTile>(find.widgetWithText(ListTile, sleep.name)).onTap!();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    expect(saved()['personSlots'][0]['poseExtraPositive'], isNot(contains(sleep.naturalPrompt)));
    expect(saved()['personSlots'][0]['poseExtraPositive'], contains(lightning.naturalPrompt));
    expect(saved()['personSlots'][0]['poseExtraPositive'], contains('existing independent pose'));
    expect(saved()['selectedIds'], containsAll(['scene_bedroom', 'camera_from_above']));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
