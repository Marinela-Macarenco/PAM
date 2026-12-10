import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../logic/doctors/doctors_state.dart';

class SearchFilterBar extends StatefulWidget {
  const SearchFilterBar({
    super.key,
    required this.hint,
    required this.query,
    required this.sort,
    required this.hasActiveFilter,
    required this.onSearch,
    required this.onOpenFilters,
    required this.onSort,
  });

  final String hint;
  final String query;
  final DoctorSort sort;
  final bool hasActiveFilter;
  final ValueChanged<String> onSearch;
  final VoidCallback onOpenFilters;
  final ValueChanged<DoctorSort> onSort;

  @override
  State<SearchFilterBar> createState() => _SearchFilterBarState();
}

class _SearchFilterBarState extends State<SearchFilterBar> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.query);
  }

  @override
  void didUpdateWidget(covariant SearchFilterBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.query != _controller.text) {
      _controller.value = TextEditingValue(
        text: widget.query,
        selection: TextSelection.collapsed(offset: widget.query.length),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            key: const Key('doctorSearchField'),
            controller: _controller,
            onChanged: widget.onSearch,
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: widget.hint,
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: widget.query.isEmpty
                  ? null
                  : IconButton(
                      tooltip: 'Șterge căutarea',
                      onPressed: () => widget.onSearch(''),
                      icon: const Icon(Icons.close_rounded),
                    ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Stack(
          clipBehavior: Clip.none,
          children: [
            IconButton.filledTonal(
              key: const Key('filterButton'),
              tooltip: 'Filtrare',
              onPressed: widget.onOpenFilters,
              icon: const Icon(Icons.tune_rounded),
            ),
            if (widget.hasActiveFilter)
              const Positioned(
                right: 1,
                top: 1,
                child: CircleAvatar(
                  radius: 4,
                  backgroundColor: AppColors.tealDark,
                ),
              ),
          ],
        ),
        PopupMenuButton<DoctorSort>(
          tooltip: 'Sortare',
          initialValue: widget.sort,
          onSelected: widget.onSort,
          icon: const Icon(Icons.sort_rounded),
          itemBuilder: (context) => const [
            PopupMenuItem(value: DoctorSort.distance, child: Text('Distanță')),
            PopupMenuItem(value: DoctorSort.name, child: Text('Nume A–Z')),
            PopupMenuItem(value: DoctorSort.rating, child: Text('Rating')),
            PopupMenuItem(
              value: DoctorSort.favorites,
              child: Text('Favorite întâi'),
            ),
          ],
        ),
      ],
    );
  }
}

class SpecialtyFilterSheet extends StatelessWidget {
  const SpecialtyFilterSheet({
    super.key,
    required this.specialties,
    required this.selected,
    required this.onSelected,
    required this.onClear,
  });

  final List<String> specialties;
  final String selected;
  final ValueChanged<String> onSelected;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 18, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Filtrare după specialitate',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const Spacer(),
                TextButton(onPressed: onClear, child: const Text('Resetează')),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: specialties
                  .map((specialty) {
                    return ChoiceChip(
                      label: Text(specialty),
                      selected: specialty == selected,
                      onSelected: (_) {
                        onSelected(specialty);
                        Navigator.of(context).pop();
                      },
                    );
                  })
                  .toList(growable: false),
            ),
          ],
        ),
      ),
    );
  }
}
