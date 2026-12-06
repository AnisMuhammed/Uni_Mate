import 'package:flutter/material.dart';

import '../../l10n/generated/app_localizations.dart';
import '../announcements/announcements_screen.dart';
import '../courses/courses_screen.dart';
import '../home/home_screen.dart';
import '../profile/profile_screen.dart';
import '../result/result_screen.dart';
import '../schedule/schedule_screen.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _currentIndex = 0;

  void _openTab(int index) {
    if (index == _currentIndex) {
      return;
    }
    setState(() => _currentIndex = index);
  }

  void _openAnnouncements() {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) => const AnnouncementsScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: <Widget>[
          HomeScreen(
            onOpenTab: _openTab,
            onOpenAnnouncements: _openAnnouncements,
          ),
          ScheduleScreen(onOpenAnnouncements: _openAnnouncements),
          const CoursesScreen(),
          const ResultScreen(),
          ProfileScreen(onOpenAnnouncements: _openAnnouncements),
        ],
      ),
      bottomNavigationBar: _BottomNav(
        currentIndex: _currentIndex,
        onTap: _openTab,
        items: <_NavItemData>[
          _NavItemData(
            label: loc.home,
            icon: Icons.home_outlined,
            activeIcon: Icons.home_rounded,
          ),
          _NavItemData(
            label: loc.schedule,
            icon: Icons.calendar_today_outlined,
            activeIcon: Icons.calendar_month_rounded,
          ),
          _NavItemData(
            label: loc.courses,
            icon: Icons.menu_book_outlined,
            activeIcon: Icons.menu_book_rounded,
          ),
          _NavItemData(
            label: loc.results,
            icon: Icons.assignment_turned_in_outlined,
            activeIcon: Icons.assignment_turned_in_rounded,
          ),
          _NavItemData(
            label: loc.profile,
            icon: Icons.person_outline_rounded,
            activeIcon: Icons.person_rounded,
          ),
        ],
      ),
    );
  }
}

class _NavItemData {
  const _NavItemData({
    required this.label,
    required this.icon,
    required this.activeIcon,
  });

  final String label;
  final IconData icon;
  final IconData activeIcon;
}

class _BottomNav extends StatelessWidget {
  const _BottomNav({
    required this.currentIndex,
    required this.onTap,
    required this.items,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<_NavItemData> items;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: theme.cardColor,
        border: Border(top: BorderSide(color: theme.dividerColor)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: <Widget>[
              for (var index = 0; index < items.length; index++)
                Expanded(
                  child: _NavItem(
                    data: items[index],
                    selected: index == currentIndex,
                    onTap: () => onTap(index),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.data,
    required this.selected,
    required this.onTap,
  });

  final _NavItemData data;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = selected
        ? theme.colorScheme.primary
        : theme.textTheme.bodyMedium!.color!;

    return InkWell(
      onTap: onTap,
      child: Stack(
        alignment: AlignmentDirectional.topCenter,
        children: <Widget>[
          if (selected)
            Container(
              width: 30,
              height: 3,
              decoration: BoxDecoration(
                color: theme.colorScheme.primary,
                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(3),
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Icon(
                  selected ? data.activeIcon : data.icon,
                  size: 23,
                  color: color,
                ),
                const SizedBox(height: 3),
                Text(
                  data.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    color: color,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
