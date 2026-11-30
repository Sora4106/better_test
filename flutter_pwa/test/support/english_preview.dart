import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Opens the on-demand prompt preview when a regression test needs its text.
Future<void> openEnglishPreview(WidgetTester tester) async {
  var preview = find.byKey(const ValueKey('english-prompt-preview'));
  if (preview.evaluate().isEmpty) {
    var output = find.byKey(const ValueKey('top-navigation-output'));
    if (output.evaluate().isEmpty) {
      output = find.byKey(const ValueKey('home-navigation-output'));
    }
    await tester.ensureVisible(output);
    await tester.tap(output);
    await tester.pumpAndSettle();
    preview = find.byKey(const ValueKey('english-prompt-preview'));
  }
  await tester.ensureVisible(preview);
  await tester.pumpAndSettle();
  final field = find.byWidgetPredicate((widget) =>
      widget is TextField && widget.readOnly && widget.maxLines == 14);
  if (field.evaluate().isEmpty) {
    await tester.tap(preview);
    await tester.pumpAndSettle();
  }
}
