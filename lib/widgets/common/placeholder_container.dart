import 'package:flutter/material.dart';

class PlaceholderContainer extends StatelessWidget {
  const PlaceholderContainer({
    super.key,
    required this.width,
    required this.height,
    this.color,
    this.borderRadius,
    this.shape,
    this.child,
  });

  final double width;
  final double height;
  final Color? color;
  final BorderRadius? borderRadius;
  final BoxShape? shape;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color ?? Color.fromRGBO(78, 78, 78, 1),
        borderRadius: borderRadius,
        shape: shape ?? BoxShape.rectangle,
      ),
      child: child,
    );
  }
}
