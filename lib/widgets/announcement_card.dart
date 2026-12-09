import 'package:flutter/material.dart';

import '../core/app_theme.dart';
import '../core/date_helpers.dart';
import '../l10n/generated/app_localizations.dart';
import '../models/announcement_model.dart';
import 'app_bell_button.dart';

/// Announcement card with a coloured category accent, matching the reference
/// announcements screen.
class AnnouncementCard extends StatelessWidget {
  const AnnouncementCard({
    super.key,
    required this.announcement,
    required this.onTap,
    this.now,
  });

  final AnnouncementModel announcement;
  final VoidCallback onTap;

  /// Fixed clock for golden previews; defaults to the real time.
  final DateTime? now;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loc = AppLocalizations.of(context)!;
    final languageCode = loc.localeName;
    final visual = _visualFor(announcement.type, loc);

    return Container(
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppTheme.warmOrange.withValues(alpha: 0.45),
          width: 1.2,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    IconTile(
                      icon: visual.icon,
                      color: visual.color,
                      size: 46,
                      radius: 14,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            announcement.priorityLabel(languageCode),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: visual.color,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            relativeDateTime(
                              context,
                              announcement.time,
                              now: now,
                            ),
                            style: TextStyle(
                              fontSize: 11.5,
                              color: theme.textTheme.bodyMedium!.color,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (announcement.isNew) ...<Widget>[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary,
                          borderRadius: BorderRadius.circular(9),
                        ),
                        child: Text(
                          loc.newBadge,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  announcement.title(languageCode),
                  style: TextStyle(
                    fontSize: 16.5,
                    fontWeight: FontWeight.w700,
                    height: 1.4,
                    color: theme.textTheme.bodyLarge!.color,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  announcement.body(languageCode),
                  style: TextStyle(
                    fontSize: 13.5,
                    height: 1.75,
                    color: theme.textTheme.bodyMedium!.color,
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: <Widget>[
                    Icon(
                      Icons.person_outline_rounded,
                      size: 15,
                      color: theme.textTheme.bodyMedium!.color,
                    ),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        announcement.sender(languageCode),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11.5,
                          color: theme.textTheme.bodyMedium!.color,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AnnouncementVisual {
  const _AnnouncementVisual({
    required this.label,
    required this.icon,
    required this.color,
  });

  final String label;
  final IconData icon;
  final Color color;
}

_AnnouncementVisual _visualFor(AnnouncementType type, AppLocalizations loc) {
  return switch (type) {
    AnnouncementType.postponedLecture => _AnnouncementVisual(
      label: loc.postponeLecture,
      icon: Icons.access_time_rounded,
      color: AppTheme.warmOrange,
    ),
    AnnouncementType.upcomingExam => _AnnouncementVisual(
      label: loc.upcomingExam,
      icon: Icons.description_outlined,
      color: AppTheme.blue,
    ),
    AnnouncementType.holiday => _AnnouncementVisual(
      label: loc.holiday,
      icon: Icons.event_available_outlined,
      color: AppTheme.green,
    ),
    AnnouncementType.fees => _AnnouncementVisual(
      label: loc.fees,
      icon: Icons.credit_card_outlined,
      color: AppTheme.purple,
    ),
  };
}
