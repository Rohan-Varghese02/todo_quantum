import 'package:flutter/material.dart';
import 'package:mt_todo/core/enums/sort_enums.dart';

class SortDropdown extends StatelessWidget {
  final SortOption? selectedSort;
  final Function(SortOption?) onSortChanged;

  const SortDropdown({
    super.key,
    required this.selectedSort,
    required this.onSortChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey.shade900,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.amber.withOpacity(0.3)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<SortOption?>(
          value: selectedSort,
          dropdownColor: Colors.grey.shade900,
          icon: Icon(Icons.sort, color: Colors.amber.shade300, size: 20),
          style: TextStyle(color: Colors.amber.shade300, fontSize: 14),
          hint: Text(
            'Sort by',
            style: TextStyle(color: Colors.amber.shade300, fontSize: 14),
          ),
          items: [
            const DropdownMenuItem<SortOption?>(
              value: null,
              child: Text('None'),
            ),
            ...SortOption.values.map((option) {
              return DropdownMenuItem<SortOption>(
                value: option,
                child: Text(option.label),
              );
            }),
          ],
          onChanged: (value) {
            onSortChanged(value);
          },
        ),
      ),
    );
  }
}

