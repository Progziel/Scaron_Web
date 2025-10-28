import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../styles/theme/app_color.dart';

class EliosDateRangePicker extends StatefulWidget {
  final Function(DateTime startDate, DateTime endDate) onDateRangeSelected;
  final DateTime? initialStartDate;
  final DateTime? initialEndDate;
  final String? placeholder;
  final double xAxis;

  const EliosDateRangePicker({
    super.key,
    required this.onDateRangeSelected,
    this.initialStartDate,
    this.initialEndDate,
    this.placeholder,
    this.xAxis = 0,
  });

  @override
  State<EliosDateRangePicker> createState() => _EliosDateRangePickerState();
}

class _EliosDateRangePickerState extends State<EliosDateRangePicker>
    with SingleTickerProviderStateMixin {
  final _widgetKey = GlobalKey();
  final _layerLink = LayerLink();

  OverlayEntry? _calendarOverlay;
  DateTime? startDate;
  DateTime? endDate;
  DateTime? _rangeStart;
  DateTime? _rangeEnd;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;
  bool _isCalendarOpen = false;

  @override
  void initState() {
    super.initState();
    startDate = widget.initialStartDate;
    endDate = widget.initialEndDate;
    _rangeStart = startDate;
    _rangeEnd = endDate;

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutBack,
    ));

    _opacityAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    ));
  }

  @override
  void dispose() {
    _removeCalendarOverlay();
    _animationController.dispose();
    super.dispose();
  }

  void _removeCalendarOverlay() {
    if (_calendarOverlay != null) {
      _animationController.reverse().then((_) {
        _calendarOverlay?.remove();
        _calendarOverlay = null;
        _isCalendarOpen = false;
      });
    }
  }

  void _showCalendarOverlay() {
    final renderBox =
        _widgetKey.currentContext!.findRenderObject() as RenderBox;
    final size = renderBox.size;

    _calendarOverlay = OverlayEntry(
      builder: (context) => GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () => _removeCalendarOverlay(),
        child: Stack(
          children: [
            Positioned.fill(
              child: Container(color: Colors.transparent),
            ),
            Positioned(
              width: 350,
              child: CompositedTransformFollower(
                link: _layerLink,
                showWhenUnlinked: false,
                offset: Offset(widget.xAxis, size.height + 8),
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {},
                  child: AnimatedBuilder(
                    animation: _animationController,
                    builder: (context, child) {
                      return Transform.scale(
                        scale: _scaleAnimation.value,
                        alignment: Alignment.topCenter,
                        child: Opacity(
                          opacity: _opacityAnimation.value,
                          child: Material(
                            elevation: 8,
                            borderRadius: BorderRadius.circular(12),
                            shadowColor: Colors.black.withOpacity(0.1),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Colors.grey.withOpacity(0.2),
                                  width: 1,
                                ),
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(16),
                                    decoration: BoxDecoration(
                                      color:
                                          AppColors.primary.withOpacity(0.05),
                                      borderRadius: const BorderRadius.only(
                                        topLeft: Radius.circular(12),
                                        topRight: Radius.circular(12),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Select Date Range',
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.grey[700],
                                          ),
                                        ),
                                        if (_rangeStart != null &&
                                            _rangeEnd != null)
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8,
                                              vertical: 4,
                                            ),
                                            decoration: BoxDecoration(
                                              color: AppColors.primary
                                                  .withOpacity(0.1),
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: Text(
                                              '${_getDaysDifference(_rangeStart!, _rangeEnd!)} days',
                                              style: const TextStyle(
                                                fontSize: 11,
                                                fontWeight: FontWeight.w500,
                                                color: AppColors.primary,
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                  ClipRRect(
                                    borderRadius: const BorderRadius.only(
                                      bottomLeft: Radius.circular(12),
                                      bottomRight: Radius.circular(12),
                                    ),
                                    child: TableCalendar<DateTime>(
                                      firstDay: DateTime(2020),
                                      lastDay: DateTime.now()
                                          .add(const Duration(days: 365 * 2)),
                                      focusedDay: _rangeStart ?? DateTime.now(),
                                      rangeStartDay: _rangeStart,
                                      rangeEndDay: _rangeEnd,
                                      rangeSelectionMode:
                                          RangeSelectionMode.enforced,
                                      calendarFormat: CalendarFormat.month,
                                      startingDayOfWeek:
                                          StartingDayOfWeek.sunday,
                                      onRangeSelected:
                                          (start, end, focusedDay) {
                                        _rangeStart = start;
                                        _rangeEnd = end;
                                        if (start != null && end != null) {
                                          startDate = start;
                                          endDate = end;
                                          widget.onDateRangeSelected(
                                              start, end);
                                          _removeCalendarOverlay();
                                        } else {
                                          _calendarOverlay!.markNeedsBuild();
                                        }
                                        setState(() {});
                                      },
                                      headerStyle: HeaderStyle(
                                        formatButtonVisible: false,
                                        titleCentered: true,
                                        titleTextStyle: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black87,
                                        ),
                                        leftChevronIcon: const Icon(
                                          Icons.chevron_left,
                                          color: Colors.black54,
                                          size: 20,
                                        ),
                                        rightChevronIcon: const Icon(
                                          Icons.chevron_right,
                                          color: Colors.black54,
                                          size: 20,
                                        ),
                                        headerPadding:
                                            const EdgeInsets.symmetric(
                                                vertical: 16),
                                      ),
                                      daysOfWeekStyle: const DaysOfWeekStyle(
                                        weekdayStyle: TextStyle(
                                          color: Colors.black54,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        weekendStyle: TextStyle(
                                          color: Colors.black54,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      calendarStyle: CalendarStyle(
                                        outsideDaysVisible: false,
                                        weekendTextStyle: const TextStyle(
                                          color: Colors.black87,
                                          fontSize: 14,
                                        ),
                                        defaultTextStyle: const TextStyle(
                                          color: Colors.black87,
                                          fontSize: 14,
                                        ),
                                        // Range selection styling
                                        rangeStartDecoration:
                                            const BoxDecoration(
                                          color: AppColors.primary,
                                          shape: BoxShape.circle,
                                        ),
                                        rangeEndDecoration: const BoxDecoration(
                                          color: AppColors.primary,
                                          shape: BoxShape.circle,
                                        ),
                                        rangeHighlightColor:
                                            AppColors.primary.withOpacity(0.1),
                                        withinRangeTextStyle: TextStyle(
                                          color: AppColors.primary
                                              .withOpacity(0.8),
                                          fontWeight: FontWeight.w500,
                                        ),
                                        rangeStartTextStyle: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        rangeEndTextStyle: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        todayDecoration: BoxDecoration(
                                          color: AppColors.primary
                                              .withOpacity(0.3),
                                          shape: BoxShape.circle,
                                        ),
                                        todayTextStyle: const TextStyle(
                                          color: AppColors.primary,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        tablePadding: const EdgeInsets.all(16),
                                        cellMargin: const EdgeInsets.all(4),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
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

    Overlay.of(context).insert(_calendarOverlay!);
    _isCalendarOpen = true;
    _animationController.forward();
  }

  int _getDaysDifference(DateTime start, DateTime end) {
    return end.difference(start).inDays + 1;
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _layerLink,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          key: _widgetKey,
          onTap: () {
            if (_isCalendarOpen) {
              _removeCalendarOverlay();
            } else {
              _showCalendarOverlay();
            }
          },
          child: Container(
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: _isCalendarOpen
                    ? AppColors.primary.withOpacity(0.5)
                    : Colors.grey.withOpacity(0.3),
                width: _isCalendarOpen ? 1.5 : 1,
              ),
              boxShadow: _isCalendarOpen
                  ? [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(0.1),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ]
                  : null,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.calendar_today_outlined,
                  color: _isCalendarOpen ? AppColors.primary : Colors.grey[400],
                  size: 18,
                ),
                const SizedBox(width: 12),
                Text(
                  startDate != null && endDate != null
                      ? _formatDateRange(startDate!, endDate!)
                      : widget.placeholder ?? "Select Date Range",
                  style: TextStyle(
                    color: startDate != null && endDate != null
                        ? Colors.black87
                        : Colors.grey[500],
                    fontSize: 14,
                    fontWeight: startDate != null && endDate != null
                        ? FontWeight.w500
                        : FontWeight.normal,
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  _isCalendarOpen
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  color: Colors.grey[400],
                  size: 16,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _formatDateRange(DateTime start, DateTime end) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];

    final startDay = start.day.toString().padLeft(2, '0');
    final startMonth = months[start.month - 1];
    final endDay = end.day.toString().padLeft(2, '0');
    final endMonth = months[end.month - 1];
    if (start.month == end.month && start.year == end.year) {
      return "$startDay - $endDay $startMonth ${start.year}";
    } else if (start.year == end.year) {
      return "$startDay $startMonth - $endDay $endMonth ${start.year}";
    } else {
      return "$startDay $startMonth ${start.year} - $endDay $endMonth ${end.year}";
    }
  }
}
