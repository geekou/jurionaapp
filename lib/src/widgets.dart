import 'package:flutter/widgets.dart';
import 'package:prism_ui/icons/icons.dart';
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

  static final _idle = ValueNotifier(false);

  @override
  Widget build(BuildContext context) {
    return PrismScaffold(
      bar: ScaffoldBar(
        isCompact: false,
        listenable: _idle,
        loading: _idle,
        builder: (_) => AppBar(
          title: Text(title),
          actions: [?action, const SizedBox(width: 12)],
        ),
      ),
      body: Builder(
        builder: (context) => SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            16,
            context.contentTopPadding,
            16,
            context.bottomInset + 24,
          ),
          child: child,
        ),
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

class DesktopSidebar extends StatefulWidget {
  const DesktopSidebar({
    required this.section,
    required this.onSectionChanged,
    super.key,
  });

  final WorkspaceSection section;
  final ValueChanged<WorkspaceSection> onSectionChanged;

  @override
  State<DesktopSidebar> createState() => _DesktopSidebarState();
}

class _DesktopSidebarState extends State<DesktopSidebar> {
  bool _expanded = true;

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: jurionaSidebarTheme,
      child: Surface(
        color: jurionaNavy,
        child: NavigationSidebar(
          expanded: _expanded,
          selectedIndex: widget.section.index,
          onToggle: () => setState(() => _expanded = !_expanded),
          onSelected: (index) =>
              widget.onSectionChanged(WorkspaceSection.values[index]),
          destinations: [
            for (final destination in sectionDestinations)
              SidebarDestination(
                glyph: destination.glyph,
                label: destination.label,
              ),
          ],
        ),
      ),
    );
  }
}

class MobileNavigationDock extends StatelessWidget {
  const MobileNavigationDock({
    required this.section,
    required this.onSectionChanged,
    super.key,
  });

  final WorkspaceSection section;
  final ValueChanged<WorkspaceSection> onSectionChanged;

  @override
  Widget build(BuildContext context) {
    return NavigationDock(
      selectedIndex: section.index,
      onSelected: (index) => onSectionChanged(WorkspaceSection.values[index]),
      destinations: [
        for (final destination in sectionDestinations)
          NavigationDockDestination(
            glyph: destination.glyph,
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
    return IconButton.filled(
      onPressed: () => showAddMenu(context),
      tooltip: '快速添加',
      style: ButtonStyle.from(
        backgroundColor: jurionaGold,
        foregroundColor: jurionaNavy,
      ),
      icon: const GlyphIcon(Glyph([GlyphPath('M12 5 V19 M5 12 H19')])),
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
            for (final label in const ['添加案件', '添加客户', '添加日程'])
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Card(
                  onPressed: () => Navigator.of(context).pop(),
                  child: ListRow(
                    title: Text(label),
                    trailing: const GlyphIcon(Glyphs.chevronForward),
                  ),
                ),
              ),
          ],
        ),
      ),
    ),
  );
}
