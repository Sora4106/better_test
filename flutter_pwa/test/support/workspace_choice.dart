import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> enterImageWorkspace(WidgetTester tester) async {
  await tester.pumpAndSettle();
  tester
      .widget<ChoiceChip>(find.byKey(const ValueKey('choose-workspace-image')))
      .onSelected!(true);
  await tester.pumpAndSettle();
}
