import 'package:flutter/material.dart';

import '../styles/app_images.dart';
import '../styles/theme/app_color.dart';



class AppIndicator extends StatefulWidget {
  final double size;
  final Color color;
  final bool? isPrimary;

  const AppIndicator({super.key, this.size = 60, this.color = Colors.white, this.isPrimary = true});

  @override
  State<AppIndicator> createState() => _AppIndicatorState();
}

class _AppIndicatorState extends State<AppIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1),
      vsync: this,
    )..repeat();     
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _controller,
      child: Image.asset(
        AppImages.circularLogo,
        width: widget.size,
        height: widget.size,
        color:widget.isPrimary == true ?  AppColors.primary :widget.color,
      ),
    );
  }
}
