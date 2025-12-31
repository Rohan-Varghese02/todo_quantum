import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mt_todo/core/enums/priority_enums.dart';

class FilterExpandable extends StatefulWidget {
  final PriorityEnum? selectedPriority;
  final DateTime? selectedDueDate;
  final Function(PriorityEnum?) onPriorityChanged;
  final Function(DateTime?) onDueDateChanged;
  final Function() onClearFilters;

  const FilterExpandable({
    super.key,
    required this.selectedPriority,
    required this.selectedDueDate,
    required this.onPriorityChanged,
    required this.onDueDateChanged,
    required this.onClearFilters,
  });

  @override
  State<FilterExpandable> createState() => _FilterExpandableState();
}

class _FilterExpandableState extends State<FilterExpandable> {
  bool _isExpanded = false;

  Future<void> _pickDate(BuildContext context) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final pickedDate = await showDatePicker(
      context: context,
      initialDate: widget.selectedDueDate ?? today,
      firstDate: today,
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      widget.onDueDateChanged(pickedDate);
    } else {
      widget.onDueDateChanged(null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasFilters = widget.selectedPriority != null || widget.selectedDueDate != null;

    return InkWell(
      onTap: () {
        setState(() {
          _isExpanded = !_isExpanded;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.grey.shade900,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: hasFilters ? Colors.amber : Colors.amber.withOpacity(0.3),
            width: hasFilters ? 2 : 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.filter_list,
              color: Colors.amber.shade300,
              size: 20,
            ),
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
                  '${(widget.selectedPriority != null ? 1 : 0) + (widget.selectedDueDate != null ? 1 : 0)}',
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
              _isExpanded ? Icons.expand_less : Icons.expand_more,
              color: Colors.amber.shade300,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  Widget buildExpandedContent() {
    if (!_isExpanded) return const SizedBox.shrink();

    final hasFilters = widget.selectedPriority != null || widget.selectedDueDate != null;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade900,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.amber.withOpacity(0.3)),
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
                border: Border.all(color: Colors.amber.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.calendar_today,
                    size: 18,
                    color: Colors.amber.shade300,
                  ),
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
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                ),
                onPressed: widget.onClearFilters,
                child: const Text(
                  'Clear Filters',
                  style: TextStyle(color: Colors.black),
                ),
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
      onTap: () {
        widget.onPriorityChanged(isSelected ? null : priority);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? priority.color.withOpacity(0.3)
              : Colors.black,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? priority.color : Colors.amber.withOpacity(0.3),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: priority.color,
                shape: BoxShape.circle,
              ),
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

  bool get isExpanded => _isExpanded;
}
