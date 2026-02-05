import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';

class BatteryState extends Equatable {
  final int chargeLevel;
  const BatteryState({
    required this.chargeLevel,
  });
 Color get color {
    if (chargeLevel < 20) {
      return Colors.red;
    } else if (chargeLevel <= 60) {
      return Colors.amber;
    } else {
      return Colors.green;
    }
  }
  static int validateLevel(int level) {
    if (level < 0) return 0;
    if (level > 100) return 100;
    return level;
  }

  @override
  List<Object?> get props => [chargeLevel];
}