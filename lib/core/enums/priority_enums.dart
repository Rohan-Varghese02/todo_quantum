import 'dart:ui';

import 'package:flutter/material.dart';

enum PriorityEnum {
  low,
  medium,
  high,
}

extension PriorityEnumX on PriorityEnum {
  String get label {
    switch (this) {
      case PriorityEnum.low:
        return 'Low';
      case PriorityEnum.medium:
        return 'Medium';
      case PriorityEnum.high:
        return 'High';
    }
  }

  Color get color {
    switch (this) {
      case PriorityEnum.low:
        return Colors.green;
      case PriorityEnum.medium:
        return Colors.amber;
      case PriorityEnum.high:
        return Colors.red;
    }
  }
}
