
import 'package:flutter/material.dart';

class ReportsDropDown extends StatefulWidget {
  final String label;
  final String? value;
  final List<String> items;
  final String hintText;

  const ReportsDropDown({
    super.key,
    required this.label,
    this.value,
    required this.items,
    this.hintText = 'Select',
  });

  @override
  State<ReportsDropDown> createState() => _ReportsDropDownState();
}

class _ReportsDropDownState extends State<ReportsDropDown> {
  String? _selectedValue;
  OverlayEntry? _overlayEntry;
  final GlobalKey _dropdownKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _selectedValue = widget.value;
  }

  @override
  void didUpdateWidget(covariant ReportsDropDown oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value) {
      setState(() {
        _selectedValue = widget.value;
      });
    }
  }

  void _showDropdownMenu() {
    if (_overlayEntry != null) {
      _overlayEntry!.remove();
      _overlayEntry = null;
      return;
    }

    final RenderBox renderBox = _dropdownKey.currentContext!.findRenderObject() as RenderBox;
    final Offset offset = renderBox.localToGlobal(Offset.zero);
    final Size size = renderBox.size;
    final double screenHeight = MediaQuery.of(context).size.height;
    final double dropdownTop = offset.dy + size.height;
    final double availableHeight = screenHeight - dropdownTop;

    _overlayEntry = OverlayEntry(
      builder: (context) => GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          _overlayEntry?.remove();
          setState(() {
            _overlayEntry = null;
          });
        },
        child: Stack(
          children: [
            Positioned(
              left: offset.dx,
              top: dropdownTop,
              width: size.width,
              child: Material(
                elevation: 8,
                color: Colors.white,
                borderRadius: BorderRadius.circular(6),
                clipBehavior: Clip.antiAlias,
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: availableHeight > 200 ? 200 : availableHeight,
                  ),
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: widget.items.length,
                    itemBuilder: (context, index) {
                      final item = widget.items[index];
                      return ListTile(
                        title: Text(item),
                        onTap: () {
                          setState(() {
                            _selectedValue = item;
                          });
                          // widget.onChanged(item);
                          _overlayEntry?.remove();
                          setState(() {
                            _overlayEntry = null;
                          });
                        },
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          key: _dropdownKey,
          onTap: _showDropdownMenu,
          child: Container(
            width: double.infinity,
            height: 44,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _selectedValue ?? widget.hintText,
                  style: TextStyle(
                    color: _selectedValue == null ? Colors.grey : Colors.black87,
                  ),
                ),
                const Icon(Icons.arrow_drop_down, color: Colors.grey),
            ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _overlayEntry?.remove();
    super.dispose();
  }
}