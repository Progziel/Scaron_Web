import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/styles/theme/app_color.dart';

class AuthTextField extends StatefulWidget {
  final String labelText;
  final String? hintText;
  final Widget? prefixIcon;
  final bool isPasswordField;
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

  const AuthTextField({
    super.key,
    required this.labelText,
    this.hintText,
    this.fillColor,
    this.inputFormatters,
    this.contentPaddng,
    this.prefixIcon,
    this.isPasswordField = false,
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
  State<AuthTextField> createState() => _AuthTextFieldState();
}

class _AuthTextFieldState extends State<AuthTextField> {
  late final ValueNotifier<bool> _obscureTextNotifier;

  @override
  void initState() {
    super.initState();
    _obscureTextNotifier = ValueNotifier<bool>(widget.isPasswordField);
  }

  @override
  void dispose() {
    _obscureTextNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: _obscureTextNotifier,
      builder: (context, isObscured, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.labelText,
              style: const TextStyle(
                color: AppColors.black,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 5),
            TextFormField(
              style: const TextStyle(
                color: AppColors.black,
                fontSize: 14,
              ),
              controller: widget.controller,
              focusNode: widget.focusNode,
              obscureText: isObscured,
              keyboardType: widget.keyboardType,
              textInputAction: widget.textInputAction,
              inputFormatters: widget.inputFormatters,
              autofocus: widget.autofocus,
              enabled: widget.enabled,
              onChanged: widget.onChanged,
              validator: widget.validator,
              onFieldSubmitted: widget.onFieldSubmitted,
              decoration: InputDecoration(
                hintText: widget.hintText,
                hintStyle: const TextStyle(
                  color: Color(0xffC0C0C0),
                  fontSize: 14,
                ),
                contentPadding: widget.contentPaddng ??
                    EdgeInsets.symmetric(horizontal: 15),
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
                  borderRadius: BorderRadius.circular(15),
                ),
                disabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.lightGrey),
                  borderRadius: BorderRadius.circular(15),
                ),
                filled: true,
                fillColor:
                    widget.fillColor ?? AppColors.white.withValues(alpha: 0.79),
                prefixIcon: widget.prefixIcon,
                suffixIcon: widget.isPasswordField
                    ? IconButton(
                        onPressed: () {
                          _obscureTextNotifier.value =
                              !_obscureTextNotifier.value;
                        },
                        icon: Icon(
                          isObscured ? Icons.visibility_off : Icons.visibility,
                          color: Color(0xffC0C0C0),
                          size: 18,
                        ),
                      )
                    : null,
              ),
            ),
          ],
        );
      },
    );
  }
}
