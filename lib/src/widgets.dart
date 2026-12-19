import 'package:flutter/widgets.dart';
import 'package:prism_ui/prism_ui.dart';

import 'models.dart';
import 'theme.dart';

class PageFrame extends StatelessWidget {
  const PageFrame({
    required this.title,
    required this.child,
    this.action,
    super.key,
  });

  final String title;
  final Widget child;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w700,
                        color: jurionaNavy,
                      ),
                    ),
                  ),
                  if (action != null) action!,
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            sliver: SliverToBoxAdapter(child: child),
          ),
        ],
      ),
    );
  }
}

class SectionCard extends StatelessWidget {
  const SectionCard({
    required this.title,
    required this.child,
    this.onTap,
    super.key,
  });

  final String title;
  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Card(
        onPressed: onTap,
        padding: const EdgeInsets.all(20),
        fill: const Color(0xFFFFFFFF),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: jurionaNavy,
                fontSize: 17,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 14),
            child,
          ],
        ),
      ),
    );
  }
}

class QuickActionButton extends StatelessWidget {
  const QuickActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
    super.key,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      onPressed: onTap,
      padding: const EdgeInsets.all(14),
      fill: const Color(0xFFF8FAFC),
      child: Column(
        children: [
          Icon(icon, color: jurionaGold, size: 25),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(color: jurionaNavy, fontSize: 13)),
        ],
      ),
    );
  }
}

class DesktopSidebar extends StatelessWidget {
  const DesktopSidebar({
    required this.section,
    required this.onSectionChanged,
    super.key,
  });

  final WorkspaceSection section;
  final ValueChanged<WorkspaceSection> onSectionChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 248,
      color: jurionaNavy,
      padding: const EdgeInsets.fromLTRB(18, 28, 18, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(12, 0, 12, 34),
            child: Text(
              'JURIONA',
              style: TextStyle(
                color: Color(0xFFFFFFFF),
                fontSize: 20,
                fontWeight: FontWeight.w800,
                letterSpacing: 2,
              ),
            ),
          ),
          for (final (index, destination) in sectionDestinations.indexed)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: _SidebarItem(
                selected: section.index == index,
                destination: destination,
                onTap: () => onSectionChanged(WorkspaceSection.values[index]),
              ),
            ),
          const Spacer(),
          const Text(
            '律师工作台',
            style: TextStyle(color: Color(0xFFAAB4C2), fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _SidebarItem extends StatelessWidget {
  const _SidebarItem({
    required this.selected,
    required this.destination,
    required this.onTap,
  });

  final bool selected;
  final SectionDestination destination;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      onPressed: onTap,
      fill: selected ? jurionaGold : const Color(0x001E293B),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      child: Row(
        children: [
          Icon(
            destination.icon,
            color: selected ? jurionaNavy : const Color(0xFFD6DEE8),
            size: 21,
          ),
          const SizedBox(width: 13),
          Text(
            destination.label,
            style: TextStyle(
              color: selected ? jurionaNavy : const Color(0xFFD6DEE8),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class MobileNavigationBar extends StatelessWidget {
  const MobileNavigationBar({
    required this.section,
    required this.onSectionChanged,
    super.key,
  });

  final WorkspaceSection section;
  final ValueChanged<WorkspaceSection> onSectionChanged;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: section.index,
      onDestinationSelected: (index) =>
          onSectionChanged(WorkspaceSection.values[index]),
      destinations: [
        for (final destination in sectionDestinations)
          NavigationDestination(
            icon: Icon(destination.icon),
            label: destination.label,
          ),
      ],
    );
  }
}

class AddButton extends StatelessWidget {
  const AddButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      onPressed: () => showAddMenu(context),
      fill: jurionaGold,
      padding: const EdgeInsets.all(12),
      child: const Icon(
        IconData(0xe145, fontFamily: 'MaterialIcons'),
        color: jurionaNavy,
        size: 22,
      ),
    );
  }
}

void showAddMenu(BuildContext context) {
  showFloatingDialog<void>(
    context: context,
    child: Card(
      fill: const Color(0xFFFFFFFF),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '快速添加',
              style: TextStyle(
                color: jurionaNavy,
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            for (final item in const [
              ('添加案件', IconData(0xe8b6, fontFamily: 'MaterialIcons')),
              ('添加客户', IconData(0xe7fd, fontFamily: 'MaterialIcons')),
              ('添加日程', IconData(0xe8b5, fontFamily: 'MaterialIcons')),
            ])
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Card(
                  onPressed: () => Navigator.of(context).pop(),
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      Icon(item.$2, color: jurionaGold),
                      const SizedBox(width: 12),
                      Text(item.$1),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    ),
  );
}
