import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/battery_state.dart';


class BatteryCubit extends Cubit<BatteryState> {
  BatteryCubit() : super(const BatteryState(chargeLevel: 50));
  void setChargeLevel(int level) {
    final validatedLevel = BatteryState.validateLevel(level);
    emit(BatteryState(chargeLevel: validatedLevel));
  }
  void increaseCharge(int amount) {
    final newLevel = state.chargeLevel + amount;
    setChargeLevel(newLevel);
  }
  void decreaseCharge(int amount) {
    final newLevel = state.chargeLevel - amount;
    setChargeLevel(newLevel);
  }
}