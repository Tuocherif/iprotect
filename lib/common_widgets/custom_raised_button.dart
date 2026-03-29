import 'package:flutter/material.dart';

class CustomRaisedButton extends StatelessWidget {
  CustomRaisedButton(
      {required this.child,
      required this.onPressed,
      this.borderRadius = 4.0,
      required this.color,
      this.height = 55.0,
      required this.width})
      : assert(borderRadius != null);

  final Widget child;
  final Color color;
  final double width;
  final double height;
  final double borderRadius;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: ElevatedButton(
        child: child,
        onPressed: onPressed,
      ),
    );
  }
}
