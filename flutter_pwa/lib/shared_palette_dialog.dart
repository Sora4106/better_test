import 'package:flutter/material.dart';

import 'unified_color_palette.dart';

/// The caller owns selection and prompt state. Searching and filtering only
/// change which of its choices are visible in this dialog.
class SharedPaletteDialog extends StatefulWidget {
  const SharedPaletteDialog({
    super.key,
    required this.title,
    required this.available,
    required this.buildSwatch,
    required this.onSelect,
    required this.closeOnSelect,
  });

  final String title;
  final Set<String> available;
  final Widget Function(PromptColor, VoidCallback) buildSwatch;
  final Future<void> Function(PromptColor) onSelect;
  final bool closeOnSelect;

  @override
  State<SharedPaletteDialog> createState() => _SharedPaletteDialogState();
}

class _SharedPaletteDialogState extends State<SharedPaletteDialog> {
  final _search = TextEditingController();
  PaletteFamily? _family;
  late List<PromptColor> _colors;
  int? _rgb;

  @override
  void initState() {
    super.initState();
    _filter();
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _filter() {
    _rgb = paletteSearchRgb(_search.text);
    _colors = searchPalette(_search.text,
        family: _family, available: widget.available);
  }

  Future<void> _select(PromptColor color) async {
    await widget.onSelect(color);
    if (!mounted) return;
    if (widget.closeOnSelect) {
      Navigator.pop(context);
    } else {
      setState(() {});
    }
  }

  Widget _familyMenu() => DropdownButton<PaletteFamily?>(
        key: const ValueKey('palette-family'),
        value: _family,
        isExpanded: true,
        menuMaxHeight: 400,
        underline: const SizedBox.shrink(),
        items: [
          const DropdownMenuItem(
            child: Text('全部色系 · All', overflow: TextOverflow.ellipsis),
          ),
          for (final item in PaletteFamily.values)
            DropdownMenuItem(
              value: item,
              child: Row(children: [
                Icon(
                  item == PaletteFamily.mixed ? Icons.palette : Icons.circle,
                  color: Color(paletteByFamily[item]!.first.argb),
                  size: 16,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text('${item.zh} · ${item.en}',
                      overflow: TextOverflow.ellipsis),
                ),
              ]),
            ),
        ],
        onChanged: (family) => setState(() {
          _family = family;
          _filter();
        }),
      );

  Widget _tile(PromptColor color) {
    void select() => _select(color);
    return InkWell(
      key: ValueKey('palette-choice-${color.id}'),
      onTap: select,
      borderRadius: BorderRadius.circular(12),
      child: Column(children: [
        widget.buildSwatch(color, select),
        if (_rgb != null) Text(color.hex, style: const TextStyle(fontSize: 11)),
        Flexible(
          child: Text('${color.zh} · ${color.en}',
              textAlign: TextAlign.center,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12, height: 1.15)),
        ),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scale = MediaQuery.textScalerOf(context).scale(12);
    return Dialog(
      insetPadding: const EdgeInsets.all(12),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720, maxHeight: 660),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 6, 14, 10),
          child: Column(children: [
            Row(children: [
              Expanded(
                child: Text('共用色表 · ${widget.title}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleMedium),
              ),
              TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('完成 · Done')),
            ]),
            TextField(
              controller: _search,
              autocorrect: false,
              decoration: InputDecoration(
                isDense: true,
                prefixIcon: const Icon(Icons.search),
                hintText: '搜尋顏色 · Search colours',
                suffixIcon: _search.text.isEmpty
                    ? null
                    : IconButton(
                        tooltip: '清除搜尋 · Clear',
                        icon: const Icon(Icons.clear),
                        onPressed: () => setState(() {
                          _search.clear();
                          _filter();
                        }),
                      ),
              ),
              onChanged: (_) => setState(_filter),
            ),
            Row(children: [
              Expanded(child: _familyMenu()),
              const SizedBox(width: 8),
              if (_rgb != null) ...[
                Icon(Icons.square_rounded, color: Color(0xff000000 | _rgb!)),
                const SizedBox(width: 4),
              ],
              Flexible(
                child: Text(
                  _rgb == null
                      ? '${_colors.length} 色 · 可輸入 #RRGGBB'
                      : '近似色 · Nearest ${_colors.length}',
                  style: Theme.of(context).textTheme.bodySmall,
                  textAlign: TextAlign.end,
                ),
              ),
            ]),
            Expanded(
              child: _colors.isEmpty
                  ? const Center(child: Text('找不到顏色 · No matching colours'))
                  : LayoutBuilder(builder: (context, constraints) {
                      final columns = (constraints.maxWidth / (88 + scale))
                          .floor()
                          .clamp(1, 7);
                      return GridView.builder(
                        key: ValueKey('$_family:${_search.text}'),
                        keyboardDismissBehavior:
                            ScrollViewKeyboardDismissBehavior.onDrag,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: columns,
                          mainAxisExtent:
                              62 + scale * (_rgb == null ? 3.5 : 4.9),
                          crossAxisSpacing: 4,
                        ),
                        itemCount: _colors.length,
                        itemBuilder: (context, i) => _tile(_colors[i]),
                      );
                    }),
            ),
          ]),
        ),
      ),
    );
  }
}
