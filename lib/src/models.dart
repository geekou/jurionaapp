import 'package:prism_ui/icons/icons.dart';

enum WorkspaceSection { home, cases, ai, laws, mine }

class SectionDestination {
  const SectionDestination({required this.label, required this.glyph});

  final String label;
  final Glyph glyph;
}

const sectionDestinations = [
  SectionDestination(
    label: '首页',
    glyph: Glyph([
      GlyphPath('M3 11 L12 4 L21 11 M6 10 V20 H10 V15 H14 V20 H18 V10'),
    ]),
  ),
  SectionDestination(
    label: '案件',
    glyph: Glyph([
      GlyphBox(3, 7, 21, 20, 2),
      GlyphPath('M8 7 V5 Q8 4 9 4 H15 Q16 4 16 5 V7 M3 12 H21'),
    ]),
  ),
  SectionDestination(
    label: 'AI',
    glyph: Glyph([
      GlyphPath('M12 3 Q13 10 21 12 Q13 14 12 21 Q11 14 3 12 Q11 10 12 3 Z'),
    ]),
  ),
  SectionDestination(
    label: '法规',
    glyph: Glyph([
      GlyphPath(
        'M12 6 Q8 3 3 5 V18 Q8 16 12 19 Q16 16 21 18 V5 Q16 3 12 6 V19',
      ),
    ]),
  ),
  SectionDestination(
    label: '我的',
    glyph: Glyph([
      GlyphCircle(12, 8, 3.5),
      GlyphPath('M5 20 V19 Q5 14 12 14 Q19 14 19 19 V20 Z'),
    ]),
  ),
];
