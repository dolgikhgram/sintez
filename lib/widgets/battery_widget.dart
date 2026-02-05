import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/battery_cubit.dart';
import '../models/battery_state.dart';


class BatteryWidget extends StatelessWidget {
  final double width;
  final double height;

  const BatteryWidget({
    Key? key,
    required this.width,
    required this.height,
  }): super(key: key);

    @override
  Widget build(BuildContext context) {
    return BlocBuilder<BatteryCubit, BatteryState>(
      builder: (context, state) {
        return SizedBox(
          width: width,
          height: height,
          child: TweenAnimationBuilder<double>(
            tween: Tween<double>(
              begin: 0,
              end: state.chargeLevel.toDouble(),
            ),
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
            builder: (context, animatedLevel, child) {
              return CustomPaint(
                painter: BatteryPainter(
                  chargeLevel: animatedLevel.toInt(),
                  chargeColor: state.color,
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class BatteryPainter extends CustomPainter {
  final int chargeLevel;
  final Color chargeColor;

  BatteryPainter({
    required this.chargeLevel,
    required this.chargeColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
     final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0
      ..color = Colors.grey[800]!;

       final fillPaint = Paint()
      ..style = PaintingStyle.fill
      ..color = chargeColor;

      final batteryWidth = size.width * 0.8;
      final batteryHeight = size.height * 0.9;
      final batteryX = (size.width - batteryWidth) / 2;
      final batteryY = size.height * 0.05;
    
    final batteryRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(batteryX, batteryY, batteryWidth, batteryHeight),
      const Radius.circular(8),
    );
    canvas.drawRRect(batteryRect, paint);

    final contactWidth = batteryWidth * 0.15;
    final contactHeight = size.height * 0.08;
    final contactX = batteryX + (batteryWidth - contactWidth) / 2;
    final contactRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(contactX, 0, contactWidth, contactHeight),
      const Radius.circular(4),
    );
    canvas.drawRRect(contactRect, paint);

    final fillHeight = (chargeLevel / 100) * batteryHeight;
    final fillY = batteryY + batteryHeight - fillHeight;


    final fillRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        batteryX + 3,
        fillY,
        batteryWidth - 6,
        fillHeight,
      ),
      const Radius.circular(5),
    );
    canvas.drawRRect(fillRect, fillPaint);

    final textPainter = TextPainter(
      text: TextSpan(
        text: '$chargeLevel%',
        style: TextStyle(
          color: Colors.black87,
          fontSize: size.height * 0.15,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(
        batteryX + (batteryWidth - textPainter.width) / 2,
        batteryY + (batteryHeight - textPainter.height) / 2,
      ),
    );
  }

  @override
  bool shouldRepaint(BatteryPainter oldDelegate) {
    return oldDelegate.chargeLevel != chargeLevel ||
        oldDelegate.chargeColor != chargeColor;
  }
}
