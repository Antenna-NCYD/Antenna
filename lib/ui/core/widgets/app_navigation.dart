import 'package:flutter/material.dart';

import '../../../utils/widgets/platform.dart';
import '../themes/app_colors.dart';
import '../themes/app_sizes.dart';
import '../themes/app_spacing.dart';
import '../themes/surface_colors.dart';

class NavTab {
  const NavTab({
    required this.icon,
    required this.label,
    this.pinnedToBottom = false,
  });

  final Widget icon;
  final String label;

  /// Only used by the side rail: a spacer is put before this tab.
  final bool pinnedToBottom;
}

/// Bottom bar on narrow screens, side rail on wide ones.
class AppNavigation extends StatelessWidget {
  const AppNavigation({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    required this.onSelected,
    required this.body,
  });

  final List<NavTab> tabs;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final Widget body;

  @override
  Widget build(BuildContext context) {
    if (context.isWide) {
      return Scaffold(
        body: Row(
          children: [
            _SideRail(
              tabs: tabs,
              selectedIndex: selectedIndex,
              onSelected: onSelected,
            ),
            Expanded(child: body),
          ],
        ),
      );
    }

    return Scaffold(
      body: body,
      bottomNavigationBar: _BottomBar(
        tabs: tabs,
        selectedIndex: selectedIndex,
        onSelected: onSelected,
      ),
    );
  }
}

class _SideRail extends StatelessWidget {
  const _SideRail({
    required this.tabs,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<NavTab> tabs;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.softSurface,
      child: SizedBox(
        width: AppLayout.railWidth,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.compact),
            child: Column(
              children: [
                for (final (index, tab) in tabs.indexed) ...[
                  // Used for navigation tabs that should be pinned in the bottom, such as settings for example
                  if (tab.pinnedToBottom) const Spacer(),
                  _NavItem(
                    tab: tab,
                    selected: selectedIndex == index,
                    onTap: () => onSelected(index),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({
    required this.tabs,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<NavTab> tabs;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Theme.of(context).colorScheme.surface,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.small),
          child: Row(
            children: [
              for (final (index, tab) in tabs.indexed)
                Expanded(
                  child: _NavItem(
                    tab: tab,
                    selected: selectedIndex == index,
                    onTap: () => onSelected(index),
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
    required this.tab,
    required this.selected,
    required this.onTap,
  });

  static const double width = AppLayout.railWidth - 2 * AppSpacing.extraSmall;
  static const double height = kMinInteractiveDimension + AppSpacing.small;

  final NavTab tab;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final (foreground, labelWeight) = selected
        ? (AppColors.navIcon, FontWeight.w600)
        : (AppColors.navIcon, FontWeight.w400);
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppSizes.cornerRadius),
    );

    return Center(
      heightFactor: 1,
      child: Semantics(
        selected: selected,
        button: true,
        label: tab.label,
        child: Material(
          color: Colors.transparent,
          shape: shape,
          child: InkWell(
            customBorder: shape,
            onTap: onTap,
            child: SizedBox(
              width: width,
              height: height,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: AppSpacing.extraSmall,
                children: [
                  IconTheme(
                    data: IconThemeData(
                      color: selected
                          ? AppColors.navIcon
                          : colorScheme.onSurfaceVariant,
                    ),
                    child: tab.icon,
                  ),
                  Text(
                    tab.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: selected
                          ? AppColors.navIcon
                          : colorScheme.onSurfaceVariant,
                      fontWeight: labelWeight,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
