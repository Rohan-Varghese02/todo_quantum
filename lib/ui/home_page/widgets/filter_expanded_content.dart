import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mt_todo/core/enums/priority_enums.dart';

class FilterExpandedContent extends StatefulWidget {
  final PriorityEnum? selectedPriority;
  final DateTime? selectedDueDate;
  final Function(PriorityEnum?) onPriorityChanged;
  final Function(DateTime?) onDueDateChanged;
  final Function() onClearFilters;

  const FilterExpandedContent({
    super.key,
    required this.selectedPriority,
    required this.selectedDueDate,
    required this.onPriorityChanged,
    required this.onDueDateChanged,
    required this.onClearFilters,
  });

  @override
  State<FilterExpandedContent> createState() => _FilterExpandedContentState();
}

class _FilterExpandedContentState extends State<FilterExpandedContent> {
  Future<void> _pickDate(BuildContext context) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final pickedDate = await showDatePicker(
      context: context,
      initialDate: widget.selectedDueDate ?? today,
      firstDate: today,
      lastDate: DateTime(2100),
    );

    widget.onDueDateChanged(pickedDate);
  }

  @override
  Widget build(BuildContext context) {
    final hasFilters = widget.selectedPriority != null || widget.selectedDueDate != null;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade900,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.amber.withValues(alpha: .3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Filter by Priority',
            style: TextStyle(
              color: Colors.amber.shade300,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildPriorityChip(PriorityEnum.high),
              _buildPriorityChip(PriorityEnum.medium),
              _buildPriorityChip(PriorityEnum.low),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'Filter by Due Date',
            style: TextStyle(
              color: Colors.amber.shade300,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          InkWell(
            onTap: () => _pickDate(context),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.amber.withValues(alpha: 0.3)),
              ),
              child: Row(
                children: [
                  Icon(Icons.calendar_today, size: 18, color: Colors.amber.shade300),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      widget.selectedDueDate != null
                          ? DateFormat('MMM dd, yyyy').format(widget.selectedDueDate!)
                          : 'Select date',
                      style: TextStyle(
                        color: widget.selectedDueDate != null
                            ? Colors.amber
                            : Colors.amber.shade400,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  if (widget.selectedDueDate != null)
                    IconButton(
                      icon: Icon(Icons.clear, size: 18, color: Colors.amber.shade300),
                      onPressed: () => widget.onDueDateChanged(null),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                ],
              ),
            ),
          ),
          if (hasFilters) ...[
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),
                onPressed: widget.onClearFilters,
                child: const Text('Clear Filters', style: TextStyle(color: Colors.black)),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildPriorityChip(PriorityEnum priority) {
    final isSelected = widget.selectedPriority == priority;
    return InkWell(
      onTap: () => widget.onPriorityChanged(isSelected ? null : priority),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? priority.color.withValues(alpha: 0.3) : Colors.black,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? priority.color : Colors.amber.withValues(alpha: .3),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(color: priority.color, shape: BoxShape.circle),
            ),
            const SizedBox(width: 6),
            Text(
              priority.label,
              style: TextStyle(
                color: isSelected ? priority.color : Colors.amber.shade300,
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

