import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class EliosWidgetTextField extends StatefulWidget {
  final String labelText;
  final String? hintText;
  final TextEditingController? controller;
  final Function(String)? onChanged;
  final String? Function(String?)? validator;
  final int? maxLength;
  final TextInputType? keyboardType;
  final TextCapitalization textCapitalization;
  final List<TextInputFormatter>? inputFormatters;
  final bool readOnly;
  final Color? fillColor;
  final Widget? prefixIcon;
  final Widget? suffixIcon;

  const EliosWidgetTextField({
    super.key,
    required this.labelText,
    this.hintText,
    this.controller,
    this.onChanged,
    this.validator,
    this.maxLength,
    this.keyboardType,
    this.textCapitalization = TextCapitalization.none,
    this.inputFormatters,
    this.readOnly = false,
    this.fillColor,
    this.prefixIcon,
    this.suffixIcon,
  });

  @override
  State<EliosWidgetTextField> createState() => _EliosWidgetTextFieldState();
}

class _EliosWidgetTextFieldState extends State<EliosWidgetTextField> {
  late final TextEditingController _effectiveController;
  late final FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _effectiveController = widget.controller ?? TextEditingController();
    _focusNode = FocusNode();

    // Add listener to update UI when controller text changes
    _effectiveController.addListener(_onControllerChanged);
  }

  void _onControllerChanged() {
    // Trigger rebuild when controller text changes
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void didUpdateWidget(EliosWidgetTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Update the effective controller if the widget's controller changed
    if (widget.controller != oldWidget.controller) {
      // Remove listener from old controller
      _effectiveController.removeListener(_onControllerChanged);

      // If old widget had no controller and we created one, dispose it
      if (oldWidget.controller == null && widget.controller != null) {
        _effectiveController.dispose();
      }
      // Update to use the new controller
      _effectiveController = widget.controller ?? TextEditingController();

      // Add listener to new controller
      _effectiveController.addListener(_onControllerChanged);
    }
  }

  @override
  void dispose() {
    _effectiveController.removeListener(_onControllerChanged);
    if (widget.controller == null) {
      _effectiveController.dispose();
    }
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label
        Padding(
          padding: const EdgeInsets.only(left: 8, bottom: 8),
          child: Text(
            widget.labelText,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
        ),

        // Text Field
        TextFormField(
          controller: _effectiveController,
          focusNode: _focusNode,
          onChanged: widget.onChanged,
          validator: widget.validator,
          maxLength: widget.maxLength,
          keyboardType: widget.keyboardType,
          textCapitalization: widget.textCapitalization,
          inputFormatters: widget.inputFormatters,
          readOnly: widget.readOnly,
          decoration: InputDecoration(
            hintText: widget.hintText,
            hintStyle: const TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
            prefixIcon: widget.prefixIcon,
            suffixIcon: widget.suffixIcon,
            filled: true,
            fillColor: widget.fillColor ?? Colors.grey[50],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: Colors.grey[300]!,
                width: 1,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: Colors.grey[300]!,
                width: 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(
                color: Colors.orange,
                width: 2,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(
                color: Colors.red,
                width: 1,
              ),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(
                color: Colors.red,
                width: 2,
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 16,
            ),
            counterText: widget.maxLength != null
                ? '${_effectiveController.text.length}/${widget.maxLength}'
                : null,
          ),
        ),
      ],
    );
  }
}
