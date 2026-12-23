import 'package:flutter_test/flutter_test.dart';
import 'package:betterwaifu_prompt_builder/prompt_sort_engine.dart';
import 'package:betterwaifu_prompt_builder/prompt_model_profiles.dart';

void main() {
  final profile = promptModelProfiles.first;
  PromptSortResult sort(String s,
          {String mode = 'general',
          bool preserve = false,
          bool unsafe = false,
          Map<String, PromptTagMetadata> metadata = const {},
          Set<String> locked = const {},
          List<String> blocked = const []}) =>
      organizePrompt(s,
          profile: profile,
          mode: mode,
          preserveOrder: preserve,
          unsafeUngroupedMultiplePeople: unsafe,
          metadata: metadata,
          lockedTags: locked,
          blockedTags: blocked);

  test(
      'three configured orders, unknowns, stable priorities and no new weights',
      () {
    const source =
        'bedroom, standing, shirt, blue eyes, masterpiece, 1girl, unknown custom';
    expect(sort(source).text,
        'masterpiece, 1girl, blue eyes, shirt, standing, bedroom, unknown custom');
    expect(sort(source, mode: 'clothing').text,
        'masterpiece, 1girl, shirt, blue eyes, standing, bedroom, unknown custom');
    expect(sort(source, mode: 'composition').text,
        'masterpiece, 1girl, blue eyes, standing, shirt, bedroom, unknown custom');
    expect(sort(source).text, isNot(contains(':1.')));
    final m = {
      'b': const PromptTagMetadata(category: 'pose', priority: 1),
      'a': const PromptTagMetadata(category: 'pose', priority: 2),
      'c': const PromptTagMetadata(category: 'pose', priority: 1)
    };
    expect(sort('a, b, c', metadata: m).text, 'b, c, a');
  });
  test('duplicates are exact, scope-aware, and keep distinct spellings', () {
    expect(sort('standing, STANDING, standing still, sitting').text,
        'standing, sitting, standing still');
    final input =
        '(1girl, long hair, shirt), (1girl, long hair, skirt), holding hands';
    final result = sort(input,
        metadata: {'holding hands': const PromptTagMetadata(category: 'pose')});
    expect(RegExp('long hair').allMatches(result.text).length, 2);
    expect(result.text, contains('(1girl, long hair, shirt)'));
    expect(result.text, contains('(1girl, long hair, skirt)'));
    expect(result.text, contains('holding hands'));
    final distinct = organizePrompt('ribbon, ribbon',
        profile: profile,
        mode: 'general',
        occurrenceMetadata: {
          0: const PromptTagMetadata(category: 'clothing'),
          1: const PromptTagMetadata(category: 'appearance'),
        });
    expect(distinct.text, 'ribbon, ribbon');
  });
  test('conflicts warn without deleting and compatible eyes do not conflict',
      () {
    final r = sort(
        'standing, sitting, full body, upper body, high-angle view, low-angle view, winking, one eye closed');
    expect(r.warnings.length, 3);
    expect(r.text, contains('standing'));
    expect(r.text, contains('sitting'));
    expect(sort('winking, one eye closed').warnings, isEmpty);
    expect(sort('open eyes, closed eyes').warnings, isNotEmpty);
    expect(sort('(1girl, standing), (1girl, sitting)').warnings, isEmpty);
    expect(
        sort('(1girl, standing, (sitting), open eyes, (closed eyes))')
            .warnings
            .length,
        2);
    expect(sort('(1girl, standing, sitting:1.10)').warnings, isNotEmpty);
    final explicit = sort('standing, sitting', metadata: {
      'standing':
          const PromptTagMetadata(category: 'pose', explicitChoice: false),
      'sitting':
          const PromptTagMetadata(category: 'pose', explicitChoice: true),
    });
    expect(explicit.text, 'sitting');
    expect(explicit.warnings, isEmpty);
    final unknown = sort('standing, sitting', metadata: {
      'standing': const PromptTagMetadata(category: 'pose'),
      'sitting':
          const PromptTagMetadata(category: 'pose', explicitChoice: true),
    });
    expect(unknown.text, contains('standing'));
    expect(unknown.warnings, isNotEmpty);
  });
  test('identity parentheses, weights, locks and blocked terms are preserved',
      () {
    final r = sort(
        'bedroom, aisha (elsword), (red dress, blue ribbon:1.15), custom unknown',
        metadata: {
          'aisha (elsword)': const PromptTagMetadata(category: 'identity')
        },
        blocked: [
          'custom unknown'
        ]);
    expect(r.text, contains('aisha (elsword)'));
    expect(r.text, contains('(red dress, blue ribbon:1.15)'));
    expect(r.text, contains('custom unknown'));
    expect(r.warnings, isNotEmpty);
    final locked = sort('(1girl, standing, blue eyes)',
        locked: {'(1girl, standing, blue eyes)'});
    expect(locked.text, '(1girl, standing, blue eyes)');
    expect(sort('standing, blue eyes', preserve: true).text,
        'standing, blue eyes');
    expect(sort('standing, blue eyes', unsafe: true).warnings, isNotEmpty);
    expect(sort('"hello, world", shirt').text, contains('"hello, world"'));
    expect(
        sort('bad, bad', metadata: {
          'bad': const PromptTagMetadata(
              category: 'uncategorized', group: '__ambiguous__')
        }).text,
        'bad, bad');
  });
}
