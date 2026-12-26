import 'package:betterwaifu_prompt_builder/person_placement.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('horizontal placement and depth are independent per person', () {
    final first = {'trait_long_hair', 'clothing_shirt'};
    final second = {'pose_standing'};
    const x = PlacementAxis.horizontal;
    const z = PlacementAxis.depth;
    expect(x.current(second), '');
    x.select(first, PersonPlacement.left.id);
    x.select(second, PersonPlacement.right.id);
    z.select(first, PersonPlacement.front.id);
    x.select(first, PersonPlacement.center.id);
    expect(first, {
      'trait_long_hair',
      'clothing_shirt',
      PersonPlacement.center.id,
      PersonPlacement.front.id
    });
    expect(second, {'pose_standing', PersonPlacement.right.id});
    x.select(first, '');
    expect(x.current(first), '');
    expect(z.current(first), PersonPlacement.front.id);
    expect(first.where(isPlacementId).length, 1);
  });
}
