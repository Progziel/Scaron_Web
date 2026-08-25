// lib_web/core/widgets/google_places_search_field_web.dart
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../styles/app_styles.dart';
import '../../styles/theme/app_color.dart';
import '../app_indicator.dart';
import 'places_cubit.dart';
import 'places_state.dart';

/// Web-only Google Places autocomplete with expandable suggestions below the field
class GooglePlacesSearchFieldWeb extends StatefulWidget {
  final String labelText;
  final String hintText;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final Function(String address, double lat, double lng, String timezone,
      String region) onPlaceSelected;

  const GooglePlacesSearchFieldWeb({
    super.key,
    required this.labelText,
    required this.hintText,
    required this.onPlaceSelected,
    this.controller,
    this.validator,
  });

  @override
  State<GooglePlacesSearchFieldWeb> createState() =>
      _GooglePlacesSearchFieldWebState();
}

class _GooglePlacesSearchFieldWebState
    extends State<GooglePlacesSearchFieldWeb> {
  final FocusNode _focusNode = FocusNode();
  late final GooglePlacesCubit _cubit;
  Timer? _debounce;
  bool _isExpanded = false;
  bool _isSelecting = false;

  @override
  void initState() {
    super.initState();
    _cubit = context.read<GooglePlacesCubit>();
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onFocusChange() {
    if (_focusNode.hasFocus) {
      setState(() {
        _isExpanded = true;
      });
      // Trigger search if there's existing text
      if (widget.controller?.text.isNotEmpty ?? false) {
        _search(widget.controller!.text);
      }
    } else {
      // Delay collapse to allow tap on suggestions
      Future.delayed(const Duration(milliseconds: 200), () {
        if (mounted && !_focusNode.hasFocus) {
          setState(() {
            _isExpanded = false;
          });
          _cubit.clear();
        }
      });
    }
  }

  void _search(String query) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () {
      if (query.isEmpty) {
        _cubit.clear();
      } else {
        _cubit.searchPlaces(query);
      }
    });
  }

  Future<void> _selectPlace(String placeId) async {
    if (_isSelecting) return;

    setState(() {
      _isSelecting = true;
    });

    try {
      await _cubit.selectPlace(placeId, (address, lat, lng, tz, region) {
        // Update the text field
        widget.controller?.text = address;

        // Call user callback
        widget.onPlaceSelected(address, lat, lng, tz, region);

        // Collapse the suggestions
        setState(() {
          _isExpanded = false;
          _isSelecting = false;
        });

        // Remove focus from field
        _focusNode.unfocus();

        // Clear predictions
        _cubit.clear();
      });
    } catch (e) {
      debugPrint('Error selecting place: $e');
      if (mounted) {
        setState(() {
          _isSelecting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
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
        // Text Field
        TextFormField(
          controller: widget.controller,
          focusNode: _focusNode,
          decoration: InputDecoration(
            // labelText: widget.labelText,
            hintText: widget.hintText,
            hintStyle: AppStyles.body(fontSize: 14, color: AppColors.grey),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 15, vertical: 16),
            focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: AppColors.primary),
              borderRadius: BorderRadius.circular(20),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: AppColors.lightGrey),
              borderRadius: BorderRadius.circular(20),
            ),
            errorBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.red),
              borderRadius: BorderRadius.circular(20),
            ),
            filled: true,
            fillColor: AppColors.white.withOpacity(0.79),
          ),
          onChanged: _search,
          validator: widget.validator,
        ),

        // Expandable Suggestions Container
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          height: _isExpanded ? 300 : 0,
          child: _isExpanded
              ? Container(
                  margin: const EdgeInsets.only(top: 8),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.lightGrey),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: BlocBuilder<GooglePlacesCubit, GooglePlacesState>(
                    bloc: _cubit,
                    builder: (context, state) {
                      if (_isSelecting || state.isLoading) {
                        return const Center(child: AppIndicator());
                      }

                      if (state.predictions.isEmpty && state.query.isNotEmpty) {
                        return const Center(
                          child: Text(
                            'No places found',
                            style: TextStyle(color: Colors.grey),
                          ),
                        );
                      }

                      if (state.predictions.isEmpty) {
                        return const Center(
                          child: Text(
                            'Start typing to search...',
                            style: TextStyle(color: Colors.grey),
                          ),
                        );
                      }

                      return ListView.separated(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        itemCount: state.predictions.length,
                        separatorBuilder: (_, __) => const Divider(height: 1),
                        itemBuilder: (_, i) {
                          final p = state.predictions[i];
                          return ListTile(
                            leading: const Icon(
                              Icons.location_on,
                              size: 20,
                              color: AppColors.primary,
                            ),
                            title: Text(
                              p.description,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 14),
                            ),
                            onTap: () => _selectPlace(p.placeId),
                            dense: true,
                          );
                        },
                      );
                    },
                  ),
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}
