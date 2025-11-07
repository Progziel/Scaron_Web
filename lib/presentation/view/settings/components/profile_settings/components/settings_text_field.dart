import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SettingsTextField extends StatelessWidget {
  final String label;
  final String? prefix;
  final String? suffixText; // New parameter for suffix
  final int maxLines;
  final int? maxLength;
  final bool readOnly;
  final String? value;
  final String? hint;
  final Function(String) onChanged;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputType? keyboardType;
  final bool obscureText;
  final InputDecoration? decoration;
  final Color? fillColor;

  const SettingsTextField({
    super.key,
    this.maxLength,
    required this.label,
    this.value,
    this.fillColor,
    required this.onChanged,
    this.inputFormatters,
    this.hint,
    this.keyboardType,
    this.validator,
    this.controller,
    this.readOnly = false,
    this.prefix,
    this.suffixText, // Initialize new parameter
    this.maxLines = 1,
    this.obscureText = false,
    this.decoration,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            // fontWeight: FontWeight.w500,
            color: Color(0xff4C535F),
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          initialValue: value,
          controller: controller,
          onChanged: onChanged,
          readOnly: readOnly,
          keyboardType: keyboardType,
          inputFormatters: inputFormatters,
          obscureText: obscureText,
          maxLines: maxLines,
          maxLength: maxLength,
          style: TextStyle(
            fontSize: 14,
            color: readOnly ? Colors.grey[600] : Colors.black87,
          ),
          decoration: decoration ??
              InputDecoration(
                hintText: hint ?? label,
                hintStyle: const TextStyle(
                  color: Color(0xff8D98AA),
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
                prefixText: prefix,
                suffixText: suffixText, // Add suffix text here
                suffixStyle: const TextStyle(
                  color: Color(0xff4C535F),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                filled: true,
                fillColor: fillColor ?? Colors.grey[50],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.grey[300]!),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.grey[300]!),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Colors.orange),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
        ),
      ],
    );
  }
}