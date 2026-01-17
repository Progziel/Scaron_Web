
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class CalendarOverlay extends StatefulWidget {
  final DateTime? selectedDate;
  final LayerLink layerLink;
  final Function(DateTime) onDateSelected;

  const CalendarOverlay({
    super.key,
    required this.selectedDate,
    required this.layerLink,
    required this.onDateSelected,
  });

  @override
  State<CalendarOverlay> createState() => _CalendarOverlayState();
}

class _CalendarOverlayState extends State<CalendarOverlay> {
  OverlayEntry? _calendarOverlay;

  @override
  void dispose() {
    _removeCalendarOverlay();
    super.dispose();
  }

  void _showCalendarOverlay() {
    _calendarOverlay = OverlayEntry(
      builder: (context) => Positioned(
        width: 350,
        child: CompositedTransformFollower(
          link: widget.layerLink,
          showWhenUnlinked: false,
          offset: const Offset(0, 50), // position below the field
          child: Material(
            elevation: 4,
            borderRadius: BorderRadius.circular(8),
            child: Container(
              height: 400,
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.grey.withOpacity(0.3)),
                borderRadius: BorderRadius.circular(8),
              ),
              child: TableCalendar(
                firstDay: DateTime(2020),
                lastDay: DateTime.now().add(const Duration(days: 365)),
                focusedDay: widget.selectedDate ?? DateTime.now(),
                selectedDayPredicate: (day) => isSameDay(widget.selectedDate, day),
                onDaySelected: (selected, focused) {
                  widget.onDateSelected(selected);
                  _removeCalendarOverlay();
                },
                headerStyle: const HeaderStyle(
                  formatButtonVisible: false,
                  titleCentered: true,
                ),
              ),
            ),
          ),
        ),
      ),
    );

    Overlay.of(context).insert(_calendarOverlay!);
  }

  void _removeCalendarOverlay() {
    _calendarOverlay?.remove();
    _calendarOverlay = null;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _showCalendarOverlay,
      child: Container(
        height: 45,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey.withOpacity(0.3)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.calendar_today_outlined, color: Colors.grey[400], size: 18),
            const SizedBox(width: 8),
            Text(
              widget.selectedDate != null
                  ? "${widget.selectedDate!.day.toString().padLeft(2, '0')} ${_getMonthName(widget.selectedDate!.month)} ${widget.selectedDate!.year}"
                  : "22 July 2025",
              style: TextStyle(
                color: widget.selectedDate != null ? Colors.black87 : Colors.grey[400],
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getMonthName(int month) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return months[month - 1];
  }
}