import 'package:flutter/material.dart';

import '../core/app_theme.dart';
import '../l10n/generated/app_localizations.dart';
import '../models/course_model.dart';
import '../models/session_model.dart';

/// A single class in the weekly schedule.
///
/// The time column sits on the leading edge (right in RTL), then the card with
/// a coloured type accent, matching the reference schedule.
class SessionCard extends StatelessWidget {
  const SessionCard({super.key, required this.session, required this.course});

  final SessionModel session;
  final CourseModel course;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loc = AppLocalizations.of(context)!;
    final languageCode = loc.localeName;
    final isLab = session.type == SessionType.lab;
    final accent = isLab ? AppTheme.red : AppTheme.blue;
    final typeLabel = isLab ? loc.lab : loc.lecture;
    final roomLabel = isLab
        ? '${loc.labRoom} ${session.room}'
        : '${loc.lectureRoom} ${session.room}';

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          SizedBox(
            width: 58,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Text(
                    session.startTime,
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: theme.textTheme.bodyLarge!.color,
                    ),
                  ),
                  Container(
                    width: 1.5,
                    height: 18,
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    color: theme.dividerColor,
                  ),
                  Text(
                    session.endTime,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: theme.textTheme.bodyMedium!.color,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Container(
                color: theme.cardColor,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Container(width: 4, color: accent),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 14,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Text(
                                    course.name(languageCode),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      color: theme.textTheme.bodyLarge!.color,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  _IconLine(
                                    icon: Icons.person_outline_rounded,
                                    text: course.doctorName(languageCode),
                                  ),
                                  const SizedBox(height: 4),
                                  _IconLine(
                                    icon: Icons.place_outlined,
                                    text: roomLabel,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            _TypeChip(label: typeLabel, color: accent),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _IconLine extends StatelessWidget {
  const _IconLine({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: <Widget>[
        Icon(icon, size: 14, color: theme.textTheme.bodyMedium!.color),
        const SizedBox(width: 5),
        Flexible(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12.5,
              color: theme.textTheme.bodyMedium!.color,
            ),
          ),
        ),
      ],
    );
  }
}

class _TypeChip extends StatelessWidget {
  const _TypeChip({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10.5,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}
