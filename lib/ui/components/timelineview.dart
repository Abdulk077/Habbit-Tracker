import 'package:easy_date_timeline/easy_date_timeline.dart';
import 'package:flutter/material.dart';

class Timelineview extends StatelessWidget {
  const Timelineview({
    super.key,
    required this.selectedDate,
    required this.onSelectedDateChanged,
  });
  final DateTime selectedDate;
  final void Function(DateTime) onSelectedDateChanged;
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(16.0),
      child: EasyDateTimeLine(
        initialDate: selectedDate,
        onDateChange: onSelectedDateChanged,
        headerProps: const EasyHeaderProps(
          monthPickerType: MonthPickerType.dropDown,
          showHeader: false,
          showSelectedDate: true,
        ),
        dayProps: EasyDayProps(
            dayStructure: DayStructure.dayNumDayStr,
            activeDayStyle: DayStyle(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.0),
                gradient: LinearGradient(
                  colors: [
                    colorScheme.primary,
                    colorScheme.secondary,
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              dayStrStyle: TextStyle(
                color: colorScheme.onPrimary,
                fontSize: 16.0,
                fontWeight: FontWeight.bold,
              ),
              dayNumStyle: TextStyle(
                color: colorScheme.onPrimary,
                fontSize: 20.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            inactiveDayStyle: DayStyle(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.0),
                color: colorScheme.surface,
                border: Border.all(
                  color: colorScheme.outlineVariant,
                  width: 1.0,
                ),
              ),
              dayStrStyle: TextStyle(
                color: colorScheme.onSurface,
                fontSize: 16.0,
              ),
              dayNumStyle: TextStyle(
                color: colorScheme.onSurface,
                fontSize: 20.0,
              ),
            ),
            todayHighlightStyle: TodayHighlightStyle.withBackground,
            todayHighlightColor: colorScheme.primaryContainer.withOpacity(0.3)),
            timeLineProps: EasyTimeLineProps(
              separatorPadding: 16.0,
            ),
      ),
    );
  }
}
