import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/battery_cubit.dart';

class BatteryControlPanel extends StatefulWidget {
  const BatteryControlPanel({Key? key}) : super(key: key);

  @override
  State<BatteryControlPanel> createState() => _BatteryControlPanelState();
}

class _BatteryControlPanelState extends State<BatteryControlPanel> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _setChargeLevel() {
    final text = _controller.text;
    if (text.isEmpty) return;

    final level = int.tryParse(text);
    if (level != null) {
      context.read<BatteryCubit>().setChargeLevel(level);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BatteryCubit, dynamic>(
      builder: (context, state) {
        if (_controller.text != state.chargeLevel.toString()) {
          _controller.text = state.chargeLevel.toString();
        }

        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _controller,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(3),
                ],
                decoration: const InputDecoration(
                  labelText: 'Уровень заряда (0-100)',
                  border: OutlineInputBorder(),
                  hintText: 'Введите значение от 0 до 100',
                ),
                onSubmitted: (_) => _setChargeLevel(),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _setChargeLevel,
                child: const Text('Установить уровень заряда'),
              ),
            ],
          ),
        );
      },
    );
  }
}