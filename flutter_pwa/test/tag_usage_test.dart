import 'package:betterwaifu_prompt_builder/tag_usage.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('usage accepts legacy state and merges aliases without counting loads',
      () {
    final usage = TagUsage()..restore(null, {});
    expect(usage.ranked(), isEmpty);
    usage.restore(
        {'old': 1, 'a': 1, 'b': 3, 'c': -1, 'junk': 'two'}, {'old': 'a'});
    expect(usage.ranked(), ['b', 'a']);
    final saved = usage.toJson();
    usage
      ..record('a')
      ..record('a');
    expect(usage.ranked(), ['a', 'b']);
    expect(usage['a'], 4);
    usage
      ..clear()
      ..restore(saved, {});
    expect(usage.toJson(), {'a': 2, 'b': 3});
  });
}
