import 'package:betterwaifu_prompt_builder/sleep_divine_pose_data.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('all supplied sleeping and lightning packages are distinct and searchable', () {
    expect(sleepPosePackages.length, 20);
    expect(divineLightningPosePackages.length, 10);
    final all = [...sleepPosePackages, ...divineLightningPosePackages];
    expect(all.map((p) => p.id).toSet().length, 30);
    expect(all.every((p) => p.name.contains(' · ') &&
        p.description.isNotEmpty &&
        p.naturalPromptZh.isNotEmpty &&
        p.naturalPrompt.isNotEmpty), isTrue);
    expect(sleepPosePackages.first.naturalPrompt,
        contains('arms resting naturally beside body'));
    expect(sleepPosePackages.last.naturalPrompt,
        contains('another cat curled near shoulder'));
    expect(divineLightningPosePackages.first.naturalPrompt,
        contains('index finger pointing toward a designated point on the ground'));
    expect(divineLightningPosePackages.last.naturalPrompt,
        contains('colossal blue-white lightning descending from the sky'));
  });
}
