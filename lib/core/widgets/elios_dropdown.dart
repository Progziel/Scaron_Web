// import 'package:dropdown_button2/dropdown_button2.dart';
// import 'package:elios_app/core/translation/string_keys.dart';
// import 'package:flutter/material.dart';
// import 'package:elios_app/core/utils/extension.dart';
// import 'package:elios_app/core/styles/app_images.dart';

// class EliosDropdown<T> extends StatefulWidget {
//   const EliosDropdown({
//     super.key,
//     required this.items,
//     required this.onItemSelected,
//     required this.getLabel,
//     this.selectedItem,
//     this.hintText,
//     this.width,
//     this.offset,
//     this.maxHeight,
//     this.fillColor,
//     this.decoration,
//     this.height,
//   });

//   final Function(T?) onItemSelected;
//   final String Function(T) getLabel;
//   final List<T> items;
//   final T? selectedItem;
//   final String? hintText;
//   final double? width;
//   final Offset? offset;
//   final double? maxHeight;
//   final Color? fillColor;
//   final InputDecoration? decoration;
//   final double? height;

//   @override
//   State<EliosDropdown<T>> createState() => _EliosDropdownState<T>();
// }

// class _EliosDropdownState<T> extends State<EliosDropdown<T>> {
//   ValueNotifier<T?> selectedItemNotifier = ValueNotifier<T?>(null);
//   ValueNotifier<bool> isDropdownOpen = ValueNotifier<bool>(false);

//   @override
//   void initState() {
//     super.initState();
//     selectedItemNotifier.value = widget.selectedItem;
//   }

//   InputDecoration _buildDecoration(bool isOpen) {
//     return widget.decoration?.copyWith(
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(8),
//             borderSide: BorderSide(color: Colors.grey[300]!),
//           ),
//           enabledBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(8),
//             borderSide: BorderSide(color: Colors.grey[300]!),
//           ),
//           focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(8),
//             borderSide: const BorderSide(color: Colors.orange),
//           ),
//           filled: true,
//           fillColor: Colors.grey[50],
//           hintStyle: TextStyle(color: Colors.grey[400]),
//           suffixIcon: Image.asset(
//             AppImages.arrowDown,
//             width: 14,
//             height: 14,
//             color: Colors.grey[600],
//           ),
//           contentPadding:
//               const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//         ) ??
//         InputDecoration(
//           hintText: widget.hintText ?? "Select",
//           hintStyle: TextStyle(color: Colors.grey[400]),
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(8),
//             borderSide: BorderSide(color: Colors.grey[300]!),
//           ),
//           enabledBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(8),
//             borderSide: BorderSide(color: Colors.grey[300]!),
//           ),
//           focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(8),
//             borderSide:
//                 BorderSide(color: isOpen ? Colors.orange : Colors.grey[300]!),
//           ),
//           filled: true,
//           fillColor: widget.fillColor ?? Colors.grey[50],
//           suffixIcon: Image.asset(
//             AppImages.arrowDown,
//             width: 14,
//             height: 14,
//             color: Colors.grey[600],
//           ),
//           contentPadding:
//               const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//         );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ValueListenableBuilder(
//       valueListenable: selectedItemNotifier,
//       builder: (context, value, _) {
//         return ValueListenableBuilder(
//           valueListenable: isDropdownOpen,
//           builder: (context, isOpen, _) {
//             return DropdownButtonHideUnderline(
//               child: DropdownButton2<T>(
//                 value: value,
//                 buttonStyleData: ButtonStyleData(
//                   width: widget.width ?? double.infinity,
//                   height: widget.height ?? 48,
//                   padding:
//                       const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
//                   decoration: widget.decoration == null
//                       ? BoxDecoration(
//                           borderRadius: BorderRadius.circular(8),
//                           border: Border.all(
//                             color: isOpen ? Colors.orange : Colors.grey[300]!,
//                             width: 1,
//                           ),
//                           color: widget.fillColor ?? Colors.grey[50],
//                         )
//                       : null,
//                   elevation: 0,
//                 ),
//                 iconStyleData: IconStyleData(
//                   icon: Image.asset(AppImages.arrowDown),
//                   iconSize: 14,
//                   iconEnabledColor: Colors.grey[600],
//                   iconDisabledColor: Colors.grey[400],
//                 ),
//                 dropdownStyleData: DropdownStyleData(
//                   offset: widget.offset ?? const Offset(0, 0),
//                   maxHeight: widget.maxHeight ?? 200,
//                   width: widget.width ??
//                       context.width *
//                           (context.isSmallerThanDesktop ? 0.87 : 0.47),
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(8),
//                     color: Colors.white,
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.grey.withOpacity(0.1),
//                         spreadRadius: 2,
//                         blurRadius: 8,
//                         offset: const Offset(0, 2),
//                       ),
//                     ],
//                   ),
//                   scrollbarTheme: ScrollbarThemeData(
//                     radius: const Radius.circular(40),
//                     thickness: WidgetStateProperty.all<double>(6),
//                     thumbVisibility: WidgetStateProperty.all<bool>(true),
//                   ),
//                 ),
//                 menuItemStyleData: const MenuItemStyleData(
//                   height: 40,
//                   padding: EdgeInsets.symmetric(horizontal: 14),
//                 ),
//                 hint: Text(
//                   widget.hintText ?? StringKeys.selectText,
//                   style: TextStyle(color: Colors.grey[400], fontSize: 14),
//                 ),
//                 items: widget.items.map((item) {
//                   return DropdownMenuItem<T>(
//                     value: item,
//                     child: Text(
//                       widget.getLabel(item),
//                       style:
//                           const TextStyle(fontSize: 14, color: Colors.black87),
//                     ),
//                   );
//                 }).toList(),
//                 onChanged: (val) {
//                   selectedItemNotifier.value = val;
//                   widget.onItemSelected(val);
//                 },
//                 customButton: widget.decoration != null
//                     ? TextField(
//                         enabled: false,
//                         decoration: _buildDecoration(isOpen).copyWith(
//                           hintText: value != null
//                               ? widget.getLabel(value)
//                               : widget.hintText ?? "Select",
//                         ),
//                         style: const TextStyle(
//                             fontSize: 14, color: Colors.black87),
//                         controller: TextEditingController(
//                           text: value != null ? widget.getLabel(value) : null,
//                         ),
//                       )
//                     : null,
//                 onMenuStateChange: (isOpen) {
//                   isDropdownOpen.value = isOpen;
//                 },
//               ),
//             );
//           },
//         );
//       },
//     );
//   }
// }
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:elios_app/core/utils/extension.dart';
import 'package:elios_app/core/styles/app_images.dart';

import '../styles/app_styles.dart';

class EliosDropdown<T> extends StatefulWidget {
  const EliosDropdown({
    super.key,
    required this.items,
    required this.onItemSelected,
    required this.getLabel,
    this.labelText = '', // Made optional with default empty string
    this.selectedItem,
    this.hintText,
    this.width,
    this.offset,
    this.maxHeight,
    this.fillColor,
    this.decoration,
    this.height,
    this.validator,
  });

  final Function(T?) onItemSelected;
  final String Function(T) getLabel;
  final List<T> items;
  final T? selectedItem;
  final String? hintText;
  final String labelText; // Now optional
  final double? width;
  final Offset? offset;
  final double? maxHeight;
  final Color? fillColor;
  final InputDecoration? decoration;
  final double? height;
  final String? Function(T?)? validator;

  @override
  State<EliosDropdown<T>> createState() => _EliosDropdownState<T>();
}

class _EliosDropdownState<T> extends State<EliosDropdown<T>> {
  ValueNotifier<T?> selectedItemNotifier = ValueNotifier<T?>(null);
  ValueNotifier<bool> isDropdownOpen = ValueNotifier<bool>(false);

  @override
  void initState() {
    super.initState();
    // Initialize with null instead of widget.selectedItem to avoid default selection
    selectedItemNotifier.value = widget.selectedItem;
  }

  @override
  void didUpdateWidget(covariant EliosDropdown<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Update selectedItemNotifier if widget.selectedItem changes
    if (oldWidget.selectedItem != widget.selectedItem) {
      selectedItemNotifier.value = widget.selectedItem;
    }
  }

  InputDecoration _buildDecoration(bool isOpen) {
    return widget.decoration?.copyWith(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: Colors.grey[300]!),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: Colors.grey[300]!),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: Colors.orange),
          ),
          filled: true,
          fillColor: Colors.grey[50],
          hintStyle: TextStyle(color: Colors.grey[400]),
          suffixIcon: Image.asset(
            AppImages.arrowDown,
            width: 14,
            height: 14,
            color: Colors.grey[600],
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
        ) ??
        InputDecoration(
          hintText: widget.hintText ?? "Select",
          hintStyle: TextStyle(color: Colors.grey[400]),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: Colors.grey[300]!),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: Colors.grey[300]!),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(
              color: isOpen ? Colors.orange : Colors.grey[300]!,
            ),
          ),
          filled: true,
          fillColor: widget.fillColor ?? Colors.white,
          suffixIcon: Image.asset(
            AppImages.arrowDown,
            width: 14,
            height: 14,
            color: Colors.grey[600],
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return FormField<T>(
      initialValue: widget.selectedItem, // Set initial value for form validation
      validator: widget.validator,
      builder: (field) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.labelText.isNotEmpty) // Only show label if labelText is provided
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  widget.labelText,
                  style: AppStyles.body2(),
                ),
              ),
            if (widget.labelText.isNotEmpty) const SizedBox(height: 5),
            ValueListenableBuilder(
              valueListenable: selectedItemNotifier,
              builder: (context, value, _) {
                return ValueListenableBuilder(
                  valueListenable: isDropdownOpen,
                  builder: (context, isOpen, _) {
                    final hasError = field.hasError;
                    final errorText = field.errorText;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        DropdownButtonHideUnderline(
                          child: DropdownButton2<T>(
                            value: value, // Will be null initially
                            buttonStyleData: ButtonStyleData(
                              width: widget.width ?? double.infinity,
                              height: widget.height ?? 48,
                              padding: const EdgeInsets.symmetric(
                                vertical: 12,
                                horizontal: 16,
                              ),
                              decoration: widget.decoration == null
                                  ? BoxDecoration(
                                      borderRadius: BorderRadius.circular(15),
                                      border: Border.all(
                                        color: hasError
                                            ? Colors.red
                                            : (isOpen
                                                ? Colors.orange
                                                : Colors.grey[300]!),
                                        width: 1,
                                      ),
                                      color: widget.fillColor ?? Colors.white,
                                    )
                                  : null,
                              elevation: 0,
                            ),
                            iconStyleData: IconStyleData(
                              icon: Image.asset(AppImages.arrowDown),
                              iconSize: 14,
                              iconEnabledColor: Colors.grey[600],
                              iconDisabledColor: Colors.grey[400],
                            ),
                            dropdownStyleData: DropdownStyleData(
                              offset: widget.offset ?? const Offset(0, 0),
                              maxHeight: widget.maxHeight ?? 200,
                              width: widget.width ??
                                  context.width *
                                      (context.isSmallerThanDesktop ? 0.87 : 0.47),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: Colors.white,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.1),
                                    spreadRadius: 2,
                                    blurRadius: 8,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              scrollbarTheme: ScrollbarThemeData(
                                radius: const Radius.circular(40),
                                thickness: WidgetStateProperty.all<double>(6),
                                thumbVisibility: WidgetStateProperty.all<bool>(true),
                              ),
                            ),
                            menuItemStyleData: const MenuItemStyleData(
                              height: 40,
                              padding: EdgeInsets.symmetric(horizontal: 14),
                            ),
                            hint: Text(
                              widget.hintText ?? "Select",
                              style: TextStyle(
                                  color: Colors.grey[400], fontSize: 14),
                            ),
                            items: widget.items.map((item) {
                              return DropdownMenuItem<T>(
                                value: item,
                                child: Text(
                                  widget.getLabel(item),
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Colors.black87,
                                  ),
                                ),
                              );
                            }).toList(),
                            onChanged: (val) {
                              selectedItemNotifier.value = val;
                              field.didChange(val); // Update form field value
                              widget.onItemSelected(val);
                            },
                            customButton: widget.decoration != null
                                ? TextField(
                                    enabled: false,
                                    decoration: _buildDecoration(isOpen).copyWith(
                                      hintText: value != null
                                          ? widget.getLabel(value)
                                          : widget.hintText ?? "Select",
                                    ),
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: Colors.black87,
                                    ),
                                    controller: TextEditingController(
                                      text: value != null
                                          ? widget.getLabel(value)
                                          : null,
                                    ),
                                  )
                                : null,
                            onMenuStateChange: (isOpen) {
                              isDropdownOpen.value = isOpen;
                            },
                          ),
                        ),
                        if (hasError)
                          Padding(
                            padding: const EdgeInsets.only(top: 4, left: 8),
                            child: Text(
                              errorText ?? '',
                              style: const TextStyle(
                                color: Colors.red,
                                fontSize: 12,
                              ),
                            ),
                          ),
                      ],
                    );
                  },
                );
              },
            ),
          ],
        );
      },
    );
  }
}