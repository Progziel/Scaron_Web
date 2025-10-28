import 'package:flutter/cupertino.dart';
import '../styles/theme/app_color.dart';

class EliosSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final Color? activeTrackColor;
  final Color? inactiveTrackColor;
  final Color? thumbColor;
  final bool enabled;

  const EliosSwitch({
    super.key,
    required this.value,
    this.onChanged,
    this.activeTrackColor,
    this.inactiveTrackColor,
    this.thumbColor,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoSwitch(
      value: value,
      onChanged: enabled ? onChanged : null,
      activeTrackColor: activeTrackColor ?? AppColors.lightPrimary,
      inactiveTrackColor: inactiveTrackColor,
      thumbColor: thumbColor,
    );
  }
}