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
  testWidgets('Qierna original preset keeps the supplied appearance editable',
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
    const key = 'betterwaifu_prompt_builder_state_v1';
    html.window.localStorage[key] = jsonEncode({
      'personSlots': [{'detailed': true}, {'detailed': true}],
      'personSelectedIds': {
        '0': ['clothing_shirt', 'pose_standing'],
        '1': ['trait_black_hair']
      },
      'originalCharacterPresets': [
        {'id': 'user_original', 'name': '既有角色', 'featureTagIds': ['trait_long_hair']}
      ],
      'selectedIds': ['scene_bedroom'],
      'stepLayoutVersion': 7,
    });
    Map saved() => jsonDecode(html.window.localStorage[key]!) as Map;
    app.main();
    await enterImageWorkspace(tester);
    tester.widget<FilledButton>(
        find.byKey(const ValueKey('home-navigation-step-1'))).onPressed!();
    await tester.pumpAndSettle();
    final preset = find.widgetWithText(ChoiceChip, '琪爾娜 · Qierna（內建）');
    expect(preset, findsNWidgets(2));
    expect(find.widgetWithText(ChoiceChip, '既有角色'), findsNWidgets(2));
    tester.widget<ChoiceChip>(preset.first).onSelected!(true);
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    expect(saved()['personSlots'][0]['originalCharacterZh'], '琪爾娜');
    expect(saved()['personSlots'][0]['originalCharacterPresetId'], 'builtin_original_qierna');
    expect(saved()['personSelectedIds']['0'], containsAll([
      'catalog_face_cat_ears', 'catalog_trait_cat_tail',
      'animal_ear_color_white', 'animal_tail_color_white', 'catalog_trait_anthro',
      'hair_very_long', 'trait_silver_hair', 'hair_style_wispy_bangs',
      'hair_style_long_sidelocks', 'trait_blue_eyes', 'body_small_breasts',
      'face_delicate_feline', 'clothing_shirt', 'pose_standing'
    ]));
    expect(saved()['personSelectedIds']['1'], contains('trait_black_hair'));
    expect(saved()['originalCharacterPresets'][0]['name'], '既有角色');
    expect(saved()['selectedIds'], contains('scene_bedroom'));
    await openEnglishPreview(tester);
    final output = tester.widget<TextField>(find.byWidgetPredicate((w) =>
        w is TextField && w.readOnly && w.maxLines == 14)).controller!.text.toLowerCase();
    for (final phrase in [
      'white catgirl', 'white cat ears', 'white cat tail', 'very long hair',
      'silver hair', 'flowing hair', 'wispy bangs', 'long sidelocks', 'white hair',
      'blue eyes', 'fair skin', 'halo', 'small breasts', 'anthro', 'divine aura',
      'petite body', 'small mouth', 'delicate cat-like facial features',
      'delicate facial features', 'halo above the head'
    ]) {
      expect(output, contains(phrase), reason: phrase);
    }
    expect(output, contains('shirt'));
    expect(output, contains('bedroom'));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
