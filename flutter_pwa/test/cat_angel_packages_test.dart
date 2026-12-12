import 'package:betterwaifu_prompt_builder/cat_angel_pose_data.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('all 40 supplied cat and angel poses retain distinct descriptions', () {
    expect(catAngelPosePackages.length, 40);
    expect(catAngelPosePackages.map((p) => p.id).toSet().length, 40);
    expect(catAngelPosePackages.map((p) => p.category).toSet().length, 7);
    expect(catAngelPosePackages.every((p) =>
        p.name.contains(' · ') &&
        p.description.isNotEmpty &&
        p.naturalPrompt.isNotEmpty &&
        p.naturalPromptZh.isNotEmpty), isTrue);
    expect(catAngelPosePackages.first.naturalPrompt,
        contains('both hands raised beside cheeks'));
    expect(catAngelPosePackages[20].naturalPrompt,
        contains('wings fully spread symmetrically'));
    expect(catAngelPosePackages.last.naturalPrompt,
        contains('partially folded during landing'));
  });
}
