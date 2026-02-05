import 'package:flutter/material.dart';
import '../widgets/battery_widget.dart';
import '../widgets/battery_control_panel.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Анимированная батарея'),
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              const BatteryWidget(
                width: 200,
                height: 300,
              ),
              const SizedBox(height: 40),
              const BatteryControlPanel(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}