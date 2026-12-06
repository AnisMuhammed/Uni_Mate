import 'package:flutter/material.dart';

import '../../core/date_helpers.dart';
import '../../data/app_data.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../models/announcement_model.dart';
import '../../widgets/announcement_card.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/page_header.dart';
import '../../widgets/responsive.dart';

class AnnouncementsScreen extends StatefulWidget {
  const AnnouncementsScreen({super.key});

  @override
  State<AnnouncementsScreen> createState() => _AnnouncementsScreenState();
}

class _AnnouncementsScreenState extends State<AnnouncementsScreen> {
  AnnouncementType? _selectedType;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final announcements = AppData.announcementsForType(_selectedType);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: <Widget>[
            const SizedBox(height: 14),
            ResponsiveCenter(
              child: PageHeader(
                showBack: true,
                title: loc.announcementsTitle,
                subtitle: loc.newAnnouncementsCount(
                  AppData.newAnnouncementsCount,
                ),
              ),
            ),
            const SizedBox(height: 18),
            SizedBox(
              height: 42,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(
                  horizontal: AppLayout.horizontalPadding(context),
                ),
                children: <Widget>[
                  _FilterChip(
                    label: loc.all,
                    selected: _selectedType == null,
                    onTap: () => setState(() => _selectedType = null),
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: loc.postponeLecture,
                    selected:
                        _selectedType == AnnouncementType.postponedLecture,
                    onTap: () => setState(
                      () => _selectedType = AnnouncementType.postponedLecture,
                    ),
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: loc.upcomingExam,
                    selected: _selectedType == AnnouncementType.upcomingExam,
                    onTap: () => setState(
                      () => _selectedType = AnnouncementType.upcomingExam,
                    ),
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: loc.holiday,
                    selected: _selectedType == AnnouncementType.holiday,
                    onTap: () => setState(
                      () => _selectedType = AnnouncementType.holiday,
                    ),
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: loc.fees,
                    selected: _selectedType == AnnouncementType.fees,
                    onTap: () =>
                        setState(() => _selectedType = AnnouncementType.fees),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ResponsiveCenter(
                child: announcements.isEmpty
                    ? EmptyState(
                        icon: Icons.campaign_outlined,
                        message: loc.noAnnouncementsInCategory,
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.only(bottom: 32),
                        itemCount: announcements.length,
                        separatorBuilder: (context, index) =>
                            const SizedBox(height: 14),
                        itemBuilder: (context, index) {
                          final announcement = announcements[index];
                          return AnnouncementCard(
                            announcement: announcement,
                            onTap: () => _showDetails(announcement),
                          );
                        },
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDetails(AnnouncementModel announcement) {
    final loc = AppLocalizations.of(context)!;
    final languageCode = loc.localeName;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        final theme = Theme.of(context);
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Center(
                    child: Container(
                      width: 42,
                      height: 4,
                      margin: const EdgeInsets.only(bottom: 18),
                      decoration: BoxDecoration(
                        color: theme.dividerColor,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          announcement.title(languageCode),
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: theme.textTheme.bodyLarge!.color,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    relativeDateTime(context, announcement.time),
                    style: TextStyle(
                      fontSize: 12,
                      color: theme.textTheme.bodyMedium!.color,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    announcement.body(languageCode),
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.8,
                      color: theme.textTheme.bodyLarge!.color,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: <Widget>[
                      Icon(
                        Icons.person_outline_rounded,
                        size: 16,
                        color: theme.textTheme.bodyMedium!.color,
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          announcement.sender(languageCode),
                          style: TextStyle(
                            fontSize: 12,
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
        );
      },
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: selected ? theme.colorScheme.primary : theme.cardColor,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selected ? theme.colorScheme.primary : theme.dividerColor,
            ),
          ),
          child: Text(
            label,
            maxLines: 1,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
              color: selected ? Colors.white : theme.textTheme.bodyLarge!.color,
            ),
          ),
        ),
      ),
    );
  }
}
