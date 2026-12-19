import 'package:flutter/widgets.dart';

enum WorkspaceSection { home, cases, ai, laws, mine }

class SectionDestination {
  const SectionDestination({required this.label, required this.icon});

  final String label;
  final IconData icon;
}

const sectionDestinations = [
  SectionDestination(
    label: '首页',
    icon: IconData(0xe88a, fontFamily: 'MaterialIcons'),
  ),
  SectionDestination(
    label: '案件',
    icon: IconData(0xe8b6, fontFamily: 'MaterialIcons'),
  ),
  SectionDestination(
    label: 'AI',
    icon: IconData(0xe8b8, fontFamily: 'MaterialIcons'),
  ),
  SectionDestination(
    label: '法规',
    icon: IconData(0xe873, fontFamily: 'MaterialIcons'),
  ),
  SectionDestination(
    label: '我的',
    icon: IconData(0xe7fd, fontFamily: 'MaterialIcons'),
  ),
];
