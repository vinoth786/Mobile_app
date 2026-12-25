import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/shared/widgets/offline_banner.dart';
import 'package:travluv/shared/widgets/responsive.dart';

typedef _Tab = ({IconData icon, String label});

class TravellerShell extends StatelessWidget {
  const TravellerShell({required this.shell, super.key});

  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context) => _TabShell(
    shell: shell,
    tabs: [
      (icon: LucideIcons.house, label: context.l10n.home),
      (icon: LucideIcons.search, label: context.l10n.search),
      (icon: LucideIcons.heart, label: context.l10n.wishlist),
      (icon: LucideIcons.luggage, label: context.l10n.trips),
      (icon: LucideIcons.user, label: context.l10n.account),
    ],
  );
}

class HostShell extends StatelessWidget {
  const HostShell({required this.shell, super.key});

  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context) => _TabShell(
    shell: shell,
    tabs: [
      (icon: LucideIcons.layoutDashboard, label: context.l10n.hostDashboard),
      (icon: LucideIcons.calendarCheck, label: context.l10n.bookings),
      (icon: LucideIcons.building2, label: context.l10n.myProperties),
      (icon: LucideIcons.wallet, label: context.l10n.earnings),
      (icon: LucideIcons.user, label: context.l10n.account),
    ],
  );
}

/// Bottom bar on phones, side rail on tablets.
class _TabShell extends StatelessWidget {
  const _TabShell({required this.shell, required this.tabs});

  final StatefulNavigationShell shell;
  final List<_Tab> tabs;

  /// Tapping the active tab returns to its first page.
  void _select(int index) =>
      shell.goBranch(index, initialLocation: index == shell.currentIndex);

  @override
  Widget build(BuildContext context) {
    final content = Column(
      children: [
        Expanded(child: shell),
        const OfflineBanner(),
      ],
    );
    if (context.isTablet) {
      return Scaffold(
        body: SafeArea(
          child: Row(
            children: [
              NavigationRail(
                labelType: NavigationRailLabelType.all,
                selectedIndex: shell.currentIndex,
                onDestinationSelected: _select,
                destinations: [
                  for (final tab in tabs)
                    NavigationRailDestination(
                      icon: Icon(tab.icon),
                      label: Text(tab.label),
                    ),
                ],
              ),
              const VerticalDivider(width: 1),
              Expanded(child: content),
            ],
          ),
        ),
      );
    }
    return Scaffold(
      body: content,
      bottomNavigationBar: NavigationBar(
        selectedIndex: shell.currentIndex,
        onDestinationSelected: _select,
        destinations: [
          for (final tab in tabs)
            NavigationDestination(icon: Icon(tab.icon), label: tab.label),
        ],
      ),
    );
  }
}
