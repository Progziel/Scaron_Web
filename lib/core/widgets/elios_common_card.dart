import 'package:flutter/material.dart';

class EliosCommonCard extends StatelessWidget {
  const EliosCommonCard(
      {super.key, required this.child, this.color, this.padding, this.margin});
  final Widget child;
  final Color? color;
  final double? padding;
  final double? margin;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(margin ?? 10),
      padding: EdgeInsets.all(padding ?? 25),
      decoration: BoxDecoration(
        color: color ?? Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: child,
    );
  }
}
