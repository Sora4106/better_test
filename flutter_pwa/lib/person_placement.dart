enum PlacementAxis {
  horizontal('左右站位'),
  depth('前後位置');

  const PlacementAxis(this.label);
  final String label;

  Iterable<PersonPlacement> get options =>
      PersonPlacement.values.where((item) => item.axis == this);

  String current(Set<String> ids) =>
      options.where((p) => ids.contains(p.id)).firstOrNull?.id ?? '';

  void select(Set<String> ids, String value) {
    if (value.isNotEmpty && !options.any((p) => p.id == value)) return;
    ids.removeAll(options.map((p) => p.id));
    if (value.isNotEmpty) ids.add(value);
  }
}

enum PersonPlacement {
  left(PlacementAxis.horizontal, '畫面左側', 'on the left side of the frame'),
  center(PlacementAxis.horizontal, '畫面中央', 'in the center of the frame'),
  right(PlacementAxis.horizontal, '畫面右側', 'on the right side of the frame'),
  front(PlacementAxis.depth, '前景', 'in the foreground'),
  middle(PlacementAxis.depth, '中景', 'in the middle ground'),
  back(PlacementAxis.depth, '後景', 'in the background');

  const PersonPlacement(this.axis, this.zh, this.en);
  final PlacementAxis axis;
  final String zh;
  final String en;
  String get id => 'person_placement_$name';
}

bool isPlacementId(String id) => id.startsWith('person_placement_');
