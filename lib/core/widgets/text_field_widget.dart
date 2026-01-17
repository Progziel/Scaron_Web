import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../styles/app_styles.dart';
import '../styles/theme/app_color.dart';

class TextFieldWidget extends StatefulWidget {
  final String labelText;
  final String? hintText;
  final String? initialValue;
  final Widget? prefixIcon;
  final bool isPasswordField;
  final bool obscureText;
  final Widget? suffixIcon;
  final String? errorText;
  final String? Function(String?)? validator;
  final Function(String)? onChanged;
  final Function(String)? onFieldSubmitted;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final bool autofocus;
  final bool enabled;
  final EdgeInsets? contentPaddng;
  final List<TextInputFormatter>? inputFormatters;
  final Color? fillColor;
  final bool readOnly;
  final VoidCallback? onTap;
  final int? maxLines;
  final int? maxLength;
  final TextCapitalization textCapitalization;
  final bool? showCounter;

  const TextFieldWidget({
    super.key,
    required this.labelText,
    this.hintText,
    this.initialValue,
    this.maxLines = 1,
    this.maxLength,
    this.textCapitalization = TextCapitalization.none,
    this.showCounter,
    this.readOnly = false,
    this.fillColor,
    this.onTap,
    this.inputFormatters,
    this.contentPaddng,
    this.prefixIcon,
    this.isPasswordField = false,
    this.obscureText = false,
    this.suffixIcon,
    this.errorText,
    this.validator,
    this.onChanged,
    this.onFieldSubmitted,
    this.controller,
    this.focusNode,
    this.keyboardType,
    this.textInputAction,
    this.autofocus = false,
    this.enabled = true,
  });

  @override
  State<TextFieldWidget> createState() => _TextFieldWidgetState();
}

class _TextFieldWidgetState extends State<TextFieldWidget> {
  late final ValueNotifier<bool> _obscureTextNotifier;
  late TextEditingController _effectiveController;

  @override
  void initState() {
    super.initState();

    _obscureTextNotifier = ValueNotifier<bool>(
      widget.isPasswordField ? true : widget.obscureText,
    );

    // Handle controller and initialValue
    _effectiveController = widget.controller ?? TextEditingController();
    if (widget.initialValue != null && _effectiveController.text.isEmpty) {
      _effectiveController.text = widget.initialValue!;
    }
  }

  @override
  void didUpdateWidget(TextFieldWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Update obscureText when widget updates (if controlled externally)
    if (oldWidget.obscureText != widget.obscureText &&
        !widget.isPasswordField) {
      _obscureTextNotifier.value = widget.obscureText;
    }

    // Update controller if it changed
    if (widget.controller != oldWidget.controller) {
      if (oldWidget.controller == null) {
        _effectiveController.dispose();
      }
      _effectiveController = widget.controller ?? TextEditingController();
    }

    // Update initialValue if changed
    if (widget.initialValue != null &&
        _effectiveController.text != widget.initialValue) {
      _effectiveController.text = widget.initialValue!;
    }
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _effectiveController.dispose();
    }
    _obscureTextNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: _obscureTextNotifier,
      builder: (context, isObscured, _) {
        // Determine the suffix icon
        final effectiveSuffixIcon = widget.suffixIcon ??
            (widget.isPasswordField
                ? IconButton(
                    onPressed: () {
                      _obscureTextNotifier.value = !_obscureTextNotifier.value;
                    },
                    icon: Icon(
                      isObscured ? Icons.visibility_off : Icons.visibility,
                      color: const Color(0xffC0C0C0),
                      size: 18,
                    ),
                  )
                : null);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                widget.labelText,
                style: AppStyles.body(),
              ),
            ),
            const SizedBox(height: 5),
            TextFormField(
              onTapOutside: (event) =>
                  FocusManager.instance.primaryFocus?.unfocus(),
              maxLines: widget.isPasswordField ? 1 : widget.maxLines,
              maxLength: widget.maxLength,
              textCapitalization: widget.textCapitalization,
              style: AppStyles.body(),
              onTap: widget.onTap,
              readOnly: widget.readOnly,
              controller: _effectiveController,
              focusNode: widget.focusNode,
              // Use internal state for password fields, external for others
              obscureText:
                  widget.isPasswordField ? isObscured : widget.obscureText,
              keyboardType: widget.keyboardType,
              textInputAction: widget.textInputAction,
              inputFormatters: widget.inputFormatters,
              autofocus: widget.autofocus,
              enabled: widget.enabled,
              onChanged: widget.onChanged,
              validator: widget.validator,
              onFieldSubmitted: widget.onFieldSubmitted,
              buildCounter: widget.showCounter == false
                  ? (context,
                          {required currentLength,
                          required isFocused,
                          maxLength}) =>
                      null
                  : null,
              decoration: InputDecoration(
                hintText: widget.hintText,
                hintStyle: AppStyles.body(color: AppColors.textGrey),
                contentPadding: widget.contentPaddng ??
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.primary),
                  borderRadius: BorderRadius.circular(15),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.lightGrey),
                  borderRadius: BorderRadius.circular(15),
                ),
                errorBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.red),
                  borderRadius: BorderRadius.circular(15),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.red),
                  borderRadius: BorderRadius.circular(10),
                ),
                disabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.lightGrey),
                  borderRadius: BorderRadius.circular(15),
                ),
                filled: true,
                fillColor:
                    widget.fillColor ?? AppColors.white.withValues(alpha: 0.79),
                prefixIcon: widget.prefixIcon,
                suffixIcon: effectiveSuffixIcon,
                errorText: widget.errorText,
                errorStyle: AppStyles.body(fontSize: 12, color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }
}
