import 'package:betterwaifu_prompt_builder/smart_pairings.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
      'pairings respond to current person and scene without repeating selected tags',
      () {
    final source = ['white cat ears', 'beach', 'single paw pose'];
    final result = smartPairings(source, people: 1);
    expect(result['paw-shaped pupils'], '貓系');
    expect(result['caustics'], '水邊');
    expect(result.containsKey('single paw pose'), isFalse);
    expect(result.containsKey('surprise hug'), isFalse);
    expect(source, hasLength(3));
    final pair = smartPairings(['bedroom'], people: 2);
    expect(pair['window shadow'], '室內');
    expect(pair['surprise hug'], '多人互動');
    expect(smartPairings(['rain'], people: 2)['shared umbrella'], '雨天互動');
    expect(smartPairings(['rain'], people: 1).containsKey('shared umbrella'),
        isFalse);
    expect(smartPairings([], people: 3)['heart hands trio'], '三人互動');
    expect(pair.containsKey('heart hands trio'), isFalse);
    expect(pair.containsKey('paw-shaped pupils'), isFalse);
    expect(
        smartPairings(['nice lighting'], people: 1)
            .containsKey('snowflake pupils'),
        isFalse);
  });
}
