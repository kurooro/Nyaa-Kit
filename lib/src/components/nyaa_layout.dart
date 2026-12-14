import 'package:flutter/material.dart';

import '../tokens/nyaa_tokens.dart';

class NyaaNavigationDestination {
  const NyaaNavigationDestination({
    required this.icon,
    required this.label,
    this.selectedIcon,
  });

  final IconData icon;
  final IconData? selectedIcon;
  final String label;
}

class NyaaNavigationShell extends StatelessWidget {
  const NyaaNavigationShell({
    required this.child,
    required this.destinations,
    required this.selectedIndex,
    required this.onDestinationSelected,
    super.key,
  });

  final Widget child;
  final List<NyaaNavigationDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < NyaaBreakpoints.navigationRail) {
          return Scaffold(
            body: child,
            bottomNavigationBar: NavigationBar(
              selectedIndex: selectedIndex,
              onDestinationSelected: onDestinationSelected,
              destinations: [
                for (final destination in destinations)
                  NavigationDestination(
                    icon: Icon(destination.icon),
                    selectedIcon: destination.selectedIcon == null
                        ? null
                        : Icon(destination.selectedIcon),
                    label: destination.label,
                  ),
              ],
            ),
          );
        }

        final expanded = constraints.maxWidth >= NyaaBreakpoints.expandedRail;
        return Scaffold(
          body: Row(
            children: [
              NavigationRail(
                extended: expanded,
                selectedIndex: selectedIndex,
                onDestinationSelected: onDestinationSelected,
                labelType: expanded ? null : NavigationRailLabelType.all,
                destinations: [
                  for (final destination in destinations)
                    NavigationRailDestination(
                      icon: Icon(destination.icon),
                      selectedIcon: destination.selectedIcon == null
                          ? null
                          : Icon(destination.selectedIcon),
                      label: Text(destination.label),
                    ),
                ],
              ),
              const VerticalDivider(width: 1),
              Expanded(child: child),
            ],
          ),
        );
      },
    );
  }
}

class NyaaMediaRail extends StatelessWidget {
  const NyaaMediaRail({
    required this.title,
    required this.itemCount,
    required this.itemBuilder,
    super.key,
    this.subtitle,
    this.itemWidth = 176,
    this.itemHeight = 360,
    this.trailing,
  });

  final String title;
  final String? subtitle;
  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final double itemWidth;
  final double itemHeight;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    if (itemCount == 0) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: NyaaSpace.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    if (subtitle != null)
                      Text(
                        subtitle!,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                  ],
                ),
              ),
              if (trailing != null) trailing!,
            ],
          ),
          const SizedBox(height: NyaaSpace.sm),
          SizedBox(
            height: itemHeight,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: itemCount,
              itemBuilder: (context, index) => SizedBox(
                width: itemWidth,
                child: itemBuilder(context, index),
              ),
              separatorBuilder: (context, index) =>
                  const SizedBox(width: NyaaSpace.sm),
            ),
          ),
        ],
      ),
    );
  }
}

class NyaaResponsiveGrid extends StatelessWidget {
  const NyaaResponsiveGrid({
    required this.itemCount,
    required this.itemBuilder,
    super.key,
    this.minItemWidth = 150,
    this.maxItemWidth = 240,
    this.gap = NyaaSpace.md,
    this.childAspectRatio = 0.5,
  });

  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final double minItemWidth;
  final double maxItemWidth;
  final double gap;
  final double childAspectRatio;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final available = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : minItemWidth;
        final minimumColumns = ((available + gap) / (maxItemWidth + gap))
            .ceil();
        final maximumColumns = ((available + gap) / (minItemWidth + gap))
            .floor();
        final count = minimumColumns
            .clamp(1, maximumColumns.clamp(1, 8))
            .toInt();
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: itemCount,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: count,
            crossAxisSpacing: gap,
            mainAxisSpacing: gap,
            childAspectRatio: childAspectRatio,
          ),
          itemBuilder: itemBuilder,
        );
      },
    );
  }
}

class NyaaPage extends StatelessWidget {
  const NyaaPage({required this.child, super.key, this.padding});

  final Widget child;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1440),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final pagePadding =
                padding ??
                EdgeInsets.symmetric(
                  horizontal:
                      constraints.maxWidth >= NyaaBreakpoints.pagePadding
                      ? NyaaSpace.gutter
                      : NyaaSpace.md,
                  vertical: NyaaSpace.lg,
                );
            return Padding(padding: pagePadding, child: child);
          },
        ),
      ),
    );
  }
}
