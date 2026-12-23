# Prompt sorting configuration

The organizer is disabled by default. It processes a rendered copy and does
not write back to character, clothing, pose, scene, or custom selections.

- `lib/prompt_model_profiles.dart`: add model profiles and edit the three
  category orders. Each profile can supply its own dictionary, conflict rules,
  and default blocked tags.
- `lib/prompt_sort_dictionary.dart`: add exact English tag categories and
  clothing subcategory descriptions. The app also maps existing catalog groups
  to categories; unknown and ambiguous labels are retained.
- `lib/prompt_sort_rules.dart`: edit conservative conflict sets. Warnings do
  not remove tags whose source is unknown. Explicit choices override a
  conflicting default only when both origins are positively identified.
- `lib/prompt_sort_engine.dart`: splitting, grouping, stable ordering,
  duplicate handling and diagnostics. Numeric weights are never generated.
  Existing weighted groups and name qualifiers remain intact.
- `lib/prompt_backup_codec.dart`: existing JSON wrapper and legacy import format.

In the output panel, select one of the three sort buttons to enable that mode.
The positive copy button copies the resulting output. To restore the original
order, open **標籤分類與排序** and turn off automatic sorting, or enable the
preserve-order switch. Selecting a sort button again turns off preserve-order.
Choose a profile in the organizer. Blocked tags are editable per model; they produce
warnings only. Enter a complete parenthesized group per line to keep that
group's internal order, or use the preserve-order switch for the entire prompt.
Selected settings are stored in localStorage and included in JSON backups.

Character blocks are independent scopes. Atomic nested clothing and explicit
weight groups are kept intact. The existing renderer doesn't retain a reliable
boundary between multiple characters when person grouping is switched off; in
that situation the organizer warns and preserves the entire original order.
Catalog entries with the same text but ambiguous categories are preserved.
Free-form phrases not in a profile or existing catalog remain uncategorized.
