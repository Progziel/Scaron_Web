import 'package:flutter/cupertino.dart';

import '../styles/theme/app_color.dart';


class SwitchWidget extends StatefulWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final Color? activeTrackColor;
  final Color? inactiveTrackColor;
  final Color? thumbColor;
  final bool enabled;

  const SwitchWidget({
    super.key,
    required this.value,
    this.onChanged,
    this.activeTrackColor,
    this.inactiveTrackColor,
    this.thumbColor,
    this.enabled = true,
  });

  @override
  State<SwitchWidget> createState() => _SwitchWidgetState();
}

class _SwitchWidgetState extends State<SwitchWidget> {
  final notifierSelectedColor = ValueNotifier<bool>(false);

  @override
  void initState() {
    super.initState();
    notifierSelectedColor.value = widget.value;
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: notifierSelectedColor,
      builder: (context, value, child) {
        return CupertinoSwitch(
          value: value,
          onChanged: widget.enabled
              ? (value) {
                  notifierSelectedColor.value = value;
                  widget.onChanged?.call(value);
                }
              : null,
          activeTrackColor: widget.activeTrackColor ?? AppColors.lightPrimary,
          inactiveTrackColor: widget.inactiveTrackColor,
          thumbColor: widget.thumbColor,
        );
      },
    );
  }
}
