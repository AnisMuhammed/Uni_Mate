import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/app_theme.dart';
import '../../core/date_helpers.dart';
import '../../core/localization_helpers.dart';
import '../../data/student_state.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../models/session_model.dart';
import '../../widgets/app_bell_button.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/error_view.dart';
import '../../widgets/loading_view.dart';
import '../../widgets/page_header.dart';
import '../../widgets/responsive.dart';
import '../../widgets/session_card.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key, this.onOpenAnnouncements, this.now});

  final VoidCallback? onOpenAnnouncements;

  /// Fixed clock for golden previews; defaults to the real time.
  final DateTime? now;

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  late int _selectedWeekday;

  @override
  void initState() {
    super.initState();
    _selectedWeekday = _defaultWeekday();
  }

  DateTime get _clock => widget.now ?? DateTime.now();

  int _defaultWeekday() {
    final weekday = _clock.weekday;
    if (weekday == DateTime.friday) {
      return DateTime.saturday;
    }
    return weekday;
  }

  /// The six-day study week (Saturday → Thursday).
  List<DateTime> _weekDays() {
    final now = _clock;
    final daysSinceSaturday = (now.weekday - DateTime.saturday + 7) % 7;
    final saturday = now.subtract(Duration(days: daysSinceSaturday));
    return List<DateTime>.generate(
      6,
      (index) => DateTime(saturday.year, saturday.month, saturday.day + index),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loc = AppLocalizations.of(context)!;
    final state = context.watch<StudentState>();

    final days = _weekDays();
    final selectedDate = days.firstWhere(
      (date) => date.weekday == _selectedWeekday,
      orElse: () => days.first,
    );
    final scheduleDays = state.scheduleDays;
    final sessions = <SessionModel>[];
    for (final day in scheduleDays) {
      if (day.weekday == _selectedWeekday) {
        sessions.addAll(day.items);
      }
    }
    final loading =
        state.scheduleStatus == LoadStatus.loading && scheduleDays.isEmpty;
    final failed =
        state.scheduleStatus == LoadStatus.error && scheduleDays.isEmpty;

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: state.loadSchedule,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.only(bottom: 28),
            child: ResponsiveCenter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const SizedBox(height: 14),
                  PageHeader(
                    title: loc.scheduleTitle,
                    subtitle: state.semester.isEmpty
                        ? loc.scheduleSubtitle
                        : loc.semesterDepartment(
                            state.semester,
                            state.student?.department(loc.localeName) ?? '',
                          ),
                    trailing: AppBellButton(
                      count: state.unreadAnnouncements,
                      onPressed: widget.onOpenAnnouncements ?? () {},
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: theme.cardColor,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: theme.dividerColor),
                    ),
                    child: Column(
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            Expanded(
                              child: Text(
                                monthRange(context, days.first, days.last),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 15.5,
                                  fontWeight: FontWeight.w700,
                                  color: theme.textTheme.bodyLarge!.color,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              loc.tapDay,
                              style: TextStyle(
                                fontSize: 10.5,
                                color: theme.textTheme.bodyMedium!.color,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Row(
                          children: <Widget>[
                            for (
                              var index = 0;
                              index < days.length;
                              index++
                            ) ...[
                              if (index > 0) const SizedBox(width: 6),
                              Expanded(
                                child: _DayChip(
                                  date: days[index],
                                  label: weekdayLabel(loc, days[index].weekday),
                                  hasSessions: scheduleDays.any(
                                    (day) =>
                                        day.weekday == days[index].weekday &&
                                        day.items.isNotEmpty,
                                  ),
                                  selected:
                                      days[index].weekday == _selectedWeekday,
                                  onTap: () => setState(
                                    () =>
                                        _selectedWeekday = days[index].weekday,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          loc.lecturesOnDate(
                            '${weekdayLabel(loc, _selectedWeekday)} '
                            '${dayMonth(context, selectedDate)}',
                          ),
                          maxLines: 2,
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            height: 1.35,
                            color: theme.textTheme.bodyLarge!.color,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary.withValues(
                            alpha: 0.1,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          loc.lecturesCount(sessions.length),
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  if (loading)
                    const LoadingView()
                  else if (failed)
                    ErrorView(
                      message: state.scheduleError,
                      onRetry: state.loadSchedule,
                    )
                  else if (sessions.isEmpty)
                    EmptyState(
                      icon: Icons.event_busy_outlined,
                      message: loc.noLectures,
                    )
                  else
                    for (final item in sessions) ...<Widget>[
                      SessionCard(session: item),
                      const SizedBox(height: 12),
                    ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DayChip extends StatelessWidget {
  const _DayChip({
    required this.date,
    required this.label,
    required this.hasSessions,
    required this.selected,
    required this.onTap,
  });

  final DateTime date;
  final String label;
  final bool hasSessions;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final selectedColor = theme.colorScheme.primary;
    final unselectedColor = theme.colorScheme.surfaceContainerHighest;
    final textColor = theme.textTheme.bodyLarge!.color!;
    final secondary = theme.textTheme.bodyMedium!.color!;

    return Material(
      color: selected ? selectedColor : unselectedColor,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          height: 78,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: selected ? selectedColor : theme.dividerColor,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w500,
                  color: selected ? Colors.white70 : secondary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${date.day}',
                style: TextStyle(
                  fontSize: 19,
                  height: 1,
                  fontWeight: FontWeight.w700,
                  color: selected ? Colors.white : textColor,
                ),
              ),
              const SizedBox(height: 5),
              Container(
                width: 5,
                height: 5,
                decoration: BoxDecoration(
                  color: selected
                      ? Colors.white
                      : hasSessions
                      ? AppTheme.warmOrange
                      : Colors.transparent,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
