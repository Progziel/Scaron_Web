import 'package:elios_app/core/translation/string_keys.dart';
import 'package:flutter/material.dart';

import '../styles/app_images.dart';

class EliosSearchField extends StatelessWidget {
  const EliosSearchField({
    super.key,
    this.onChanged,
    this.controller,
    this.fillColor = const Color(0xffF5F5F5),
  });
  final void Function(String)? onChanged;
  final Color fillColor;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height: 45,
        child: TextFormField(
        
          controller: controller,
          onChanged: (value) => {
            if (onChanged != null) {onChanged!(value)}
          },
          decoration: InputDecoration(
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(8),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(8),
            ),
            fillColor: fillColor,
            filled: true,
            contentPadding: const EdgeInsets.symmetric(horizontal: 12),
            hintText: StringKeys.searchText,
            hintStyle: TextStyle(
              color: Colors.grey.shade600,
            ),
            prefixIcon: Image.asset(AppImages.search),
          ),
        ));
  }
}
