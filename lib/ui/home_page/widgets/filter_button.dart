import 'package:flutter/material.dart';
import 'package:mt_todo/core/enums/priority_enums.dart';

class FilterButton extends StatelessWidget {
  final bool isExpanded;
  final PriorityEnum? selectedPriority;
  final DateTime? selectedDueDate;
  final VoidCallback onTap;

  const FilterButton({
    super.key,
    required this.isExpanded,
    required this.selectedPriority,
    required this.selectedDueDate,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final hasFilters = selectedPriority != null || selectedDueDate != null;

    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.grey.shade900,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: hasFilters ? Colors.amber : Colors.amber.withValues(alpha: .3),
            width: hasFilters ? 2 : 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.filter_list, color: Colors.amber.shade300, size: 20),
            const SizedBox(width: 8),
            Text(
              'Filter',
              style: TextStyle(
                color: Colors.amber.shade300,
                fontSize: 14,
                fontWeight: hasFilters ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
            if (hasFilters) ...[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.amber,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '${(selectedPriority != null ? 1 : 0) + (selectedDueDate != null ? 1 : 0)}',
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
            const SizedBox(width: 4),
            Icon(
              isExpanded ? Icons.expand_less : Icons.expand_more,
              color: Colors.amber.shade300,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}

