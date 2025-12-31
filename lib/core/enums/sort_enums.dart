enum SortOption {
  priority,
  dueDate,
  creationDate,
}

extension SortOptionX on SortOption {
  String get label {
    switch (this) {
      case SortOption.priority:
        return 'Priority';
      case SortOption.dueDate:
        return 'Due Date';
      case SortOption.creationDate:
        return 'Creation Date';
    }
  }
}

