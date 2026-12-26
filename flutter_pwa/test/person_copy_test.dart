import 'package:betterwaifu_prompt_builder/person_copy.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
      'clothes include colour and free text but leave target identity and pose',
      () {
    final fields = copyPersonFields({
      'gender': '男性',
      'clothingExtraPositive': 'belt',
      'outfitReferenceColorOverrides': {
        'robe': {'white': 'blue'}
      },
      'poseExtraPositive': 'running'
    }, {
      'gender': '女性',
      'poseExtraPositive': 'standing'
    }, PersonCopyScope.clothing);
    expect(fields['gender'], '女性');
    expect(fields['poseExtraPositive'], 'standing');
    expect(fields['clothingExtraPositive'], 'belt');
    expect(fields['outfitReferenceColorOverrides']['robe']['white'], 'blue');
  });

  test(
      'copy is independent and does not overwrite position or interaction roles',
      () {
    final original = {'person_placement_left', 'role1', 'blue_hair'};
    final copy = copyPersonSelections(
        source: original,
        target: {'person_placement_right', 'role2', 'old'},
        sourceRoles: {'role1'},
        targetRoles: {'role2'},
        include: (_) => true);
    expect(copy, {'person_placement_right', 'role2', 'blue_hair'});
    copy.clear();
    expect(original, contains('blue_hair'));
  });
}
