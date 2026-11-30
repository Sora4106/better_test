@TestOn('browser')
library;

// ignore: deprecated_member_use
import 'dart:html' as html;
import 'dart:convert';

import 'package:betterwaifu_prompt_builder/main.dart' as app;
import 'package:betterwaifu_prompt_builder/unified_color_palette.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'support/workspace_choice.dart';

void main() {
  testWidgets('every colour picker covers the shared palette', (tester) async {
    final oldHandler = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exceptionAsString().startsWith(
          'ListTile background color or ink splashes may be invisible.')) {
        return;
      }
      oldHandler?.call(details);
    };
    addTearDown(() => FlutterError.onError = oldHandler);
    await tester.binding.setSurfaceSize(const Size(1440, 1050));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    html.window.localStorage['betterwaifu_prompt_builder_state_v1'] =
        jsonEncode({
      'personSlots': [
        {'detailed': true},
        {'detailed': true},
      ],
      'personSelectedIds': {
        '0': ['clothing_shirt', 'clothing_sandals', 'trait_black_hair'],
        '1': ['clothing_shirt', 'top_color_blue'],
      },
      'stepLayoutVersion': 7,
    });
    app.main();
    await enterImageWorkspace(tester);
    await tester.pumpAndSettle();
    final dynamic state = tester.state(find.byType(app.PromptBuilderApp));
    final expected = unifiedPromptColors.map((color) => color.en).toSet();
    final groups = <String>[
      '髮色',
      '眼睛',
      '獸耳顏色',
      '獸尾顏色',
      '獸手顏色',
      '獸足顏色',
      '翅膀顏色',
      '額外特徵顏色',
      '服裝顏色',
      '上衣顏色',
      '褲子顏色',
      '短褲顏色',
      '裙子顏色',
      '內衣顏色',
      '胸罩顏色',
      '內褲顏色',
      '襪子顏色',
      '鞋子顏色',
      '外套顏色',
      '配件顏色',
      '帽子顏色',
      '眼鏡顏色',
      '上衣袖子顏色',
      '服裝細節顏色',
      for (final part in [
        '服裝',
        '上衣',
        '褲子',
        '短褲',
        '裙子',
        '內衣',
        '胸罩',
        '內褲',
        '襪子',
        '鞋子',
        '外套',
        '配件',
        '帽子',
        '眼鏡'
      ])
        '${part}邊線色',
      '上衣袖子次色',
      for (final slot in [
        'top',
        'pants',
        'shorts',
        'skirt',
        'onepiece',
        'outerwear',
        'costume',
        'underwear',
        'bra',
        'panties',
        'socks',
        'shoes',
        'accessory'
      ])
        'clothing_scope_${slot}_detail_color',
    ];
    for (final group in groups) {
      final actual = Set<String>.from(state.debugPaletteKeysForGroup(group));
      expect(expected.difference(actual), isEmpty, reason: group);
    }
    expect(Set<String>.from(state.debugObjectPaletteKeys()), expected);
    expect(
        expected.difference(Set<String>.from(state.debugOutfitPaletteKeys(0))),
        isEmpty);

    // Use the visible shared palette, apply an outfit shade, and check that
    // another person and the original hair choice stay independent.
    await tester.tap(find.byKey(const ValueKey('home-navigation-step-3')));
    await tester.pumpAndSettle();
    final panel = find.byKey(const PageStorageKey<String>('outfit-palette-0'));
    final header =
        find.descendant(of: panel, matching: find.byType(ListTile)).first;
    tester.widget<ListTile>(header).onTap!();
    await tester.pumpAndSettle();
    final button = find.descendant(
      of: panel,
      matching:
          find.widgetWithText(OutlinedButton, '開啟共用色表 · Shared colour palette'),
    );
    expect(button, findsOneWidget);
    tester.widget<OutlinedButton>(button).onPressed!();
    await tester.pumpAndSettle();
    final search = find.byWidgetPredicate((widget) =>
        widget is TextField &&
        widget.decoration?.hintText == '搜尋顏色 · Search colours');
    expect(search, findsOneWidget);
    await tester.enterText(search, 'sakura pink');
    await tester.pumpAndSettle();
    final color = find.byWidgetPredicate((widget) =>
        widget is Tooltip &&
        (widget.message ?? '').startsWith('櫻花粉上衣 · sakura pink top'));
    expect(color, findsOneWidget);
    tester
        .widget<FilterChip>(
            find.descendant(of: color, matching: find.byType(FilterChip)))
        .onSelected!(true);
    await tester.pumpAndSettle();
    await tester.tap(find.text('完成 · Done'));
    await tester.pumpAndSettle();
    final apply = find.widgetWithText(FilledButton, '套用至目前服裝');
    tester.widget<FilledButton>(apply).onPressed!();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    final saved = jsonDecode(
            html.window.localStorage['betterwaifu_prompt_builder_state_v1']!)
        as Map;
    final people = saved['personSelectedIds'] as Map;
    expect(
        people['0'],
        containsAll([
          'trait_black_hair',
          'top_shade_color_sakura_pink',
          'shoes_shade_color_sakura_pink',
        ]));
    expect(people['1'], contains('top_color_blue'));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
