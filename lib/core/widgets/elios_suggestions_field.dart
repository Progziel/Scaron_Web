
import 'package:flutter/material.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';

class EliosSuggestionsField<T> extends StatefulWidget {
  const EliosSuggestionsField({
    super.key,
    required this.onChanged,
    required this.onItemSelected,
    this.getLabel,
    this.getSubTitle,
    this.getTitle,
    this.emptyText,
    this.searchingText,
    this.isSelected,
    this.hintText,
    this.preFilledValue,
    this.showSelectedOnField = false,
    this.decoration,
  });

  final Future<List<T>> Function(String) onChanged;
  final void Function(T) onItemSelected;
  final String Function(T)? getLabel;
  final String Function(T)? getTitle;
  final String Function(T)? getSubTitle;
  final bool Function(T)? isSelected;
  final bool showSelectedOnField;
  final String? emptyText;
  final String? searchingText;
  final String? hintText;
  final String? preFilledValue;
  final InputDecoration? decoration;

  @override
  State<EliosSuggestionsField<T>> createState() =>
      _EliosSuggestionsFieldState<T>();
}

class _EliosSuggestionsFieldState<T> extends State<EliosSuggestionsField<T>> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.preFilledValue != null) {
      _searchController.text = widget.preFilledValue!;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        cardColor: Colors.white,
        scaffoldBackgroundColor: Colors.white,
      ),
      child: TypeAheadField<T>(
        controller: _searchController,
        offset: const Offset(0, 4),
        constraints: const BoxConstraints(maxHeight: 300),
        itemBuilder: (context, item) {
        final isSelected =
            widget.isSelected != null ? widget.isSelected!(item) : false;

        return Material(
          color: Colors.white,
          child: ListTile(
            dense: true,
            tileColor: Colors.white,
            hoverColor: Colors.transparent,
            focusColor: Colors.transparent,
            splashColor: Colors.transparent,
            leading: CircleAvatar(
              radius: 16,
              backgroundColor: const Color(0xFF354052),
              child: Text(
                widget.getLabel?.call(item) ?? "",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            title: Text(
              widget.getTitle?.call(item) ?? "",
              style: const TextStyle(fontSize: 14),
            ),
            subtitle: Text(
              widget.getSubTitle?.call(item) ?? '',
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            ),
            trailing: isSelected
                ? const Icon(
                    Icons.check_circle,
                    color: Colors.green,
                    size: 20,
                  )
                : null,
          ),
        );
      },
      onSelected: (item) {
        widget.onItemSelected(item);
        if (widget.showSelectedOnField) {
          _searchController.text = widget.getTitle?.call(item) ?? "";
        }
      },
      suggestionsCallback: (query) async {
        return widget.onChanged(query);
      },
      builder: (context, controller, focusNode) {
        return TextField(
          controller: controller,
          focusNode: focusNode,
          decoration: widget.decoration ??
              InputDecoration(
                hintText: widget.hintText ?? 'Select Users',
                hintStyle: TextStyle(color: Colors.grey[400]),
                suffixIcon: const Icon(
                  Icons.keyboard_arrow_down,
                  color: Colors.grey,
                ),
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
                filled: true,
                fillColor: Colors.grey[50],
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
        );
      },
      emptyBuilder: (context) => Padding(
        padding: const EdgeInsets.all(16),
        child: Text(
          widget.emptyText ?? 'No users found',
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 14,
          ),
        ),
      ),
      loadingBuilder: (context) => Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.orange),
              ),
            ),
            const SizedBox(width: 12),
            Text(
              widget.searchingText ?? 'Searching users...',
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
      ),
    );
  }
}
