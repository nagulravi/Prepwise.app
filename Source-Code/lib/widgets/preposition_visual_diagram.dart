import 'package:material_ui/material_ui.dart';

import '../models/preposition_models.dart';
import '../theme/app_theme.dart';

class PrepositionVisualDiagram extends StatelessWidget {
  const PrepositionVisualDiagram({
    super.key,
    required this.word,
    required this.color,
    this.height = 110,
  });

  final String word;
  final Color color;
  final double height;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: CustomPaint(
        painter: _PrepositionDiagramPainter(
          word: word.toLowerCase(),
          accent: color,
          boxColor: colors.onSurface.withValues(alpha: 0.14),
          strokeColor: colors.onSurface.withValues(alpha: 0.65),
        ),
      ),
    );
  }
}

class _PrepositionDiagramPainter extends CustomPainter {
  _PrepositionDiagramPainter({
    required this.word,
    required this.accent,
    required this.boxColor,
    required this.strokeColor,
  });

  final String word;
  final Color accent;
  final Color boxColor;
  final Color strokeColor;

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final boxFill = Paint()..color = boxColor;
    final boxStroke = Paint()
      ..color = strokeColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2;
    final dot = Paint()..color = accent;
    final linePaint = Paint()
      ..color = accent
      ..strokeWidth = 2.6
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    void drawBox(Rect r) {
      final rr = RRect.fromRectAndRadius(r, const Radius.circular(8));
      canvas.drawRRect(rr, boxFill);
      canvas.drawRRect(rr, boxStroke);
    }

    void drawArrow(Offset from, Offset to) {
      canvas.drawLine(from, to, linePaint);
      final dir = (to - from);
      final len = dir.distance;
      if (len == 0) return;
      final ux = dir.dx / len;
      final uy = dir.dy / len;
      const head = 8.0;
      final p1 = Offset(to.dx - head * ux - head * 0.55 * uy, to.dy - head * uy + head * 0.55 * ux);
      final p2 = Offset(to.dx - head * ux + head * 0.55 * uy, to.dy - head * uy - head * 0.55 * ux);
      canvas.drawLine(to, p1, linePaint);
      canvas.drawLine(to, p2, linePaint);
    }

    switch (word) {
      case 'in':
        drawBox(Rect.fromCenter(center: Offset(cx, cy + 2), width: 64, height: 50));
        canvas.drawCircle(Offset(cx, cy + 6), 11, dot);
        break;
      case 'on':
        drawBox(Rect.fromCenter(center: Offset(cx, cy + 16), width: 70, height: 34));
        canvas.drawCircle(Offset(cx, cy - 12), 11, dot);
        break;
      case 'under':
        drawBox(Rect.fromCenter(center: Offset(cx, cy - 14), width: 74, height: 28));
        canvas.drawCircle(Offset(cx, cy + 18), 11, dot);
        break;
      case 'behind':
        canvas.drawCircle(Offset(cx + 16, cy - 10), 13, dot);
        drawBox(Rect.fromCenter(center: Offset(cx - 4, cy + 6), width: 60, height: 44));
        break;
      case 'beside':
        drawBox(Rect.fromCenter(center: Offset(cx - 22, cy + 4), width: 46, height: 44));
        canvas.drawCircle(Offset(cx + 26, cy + 6), 12, dot);
        break;
      case 'between':
        drawBox(Rect.fromCenter(center: Offset(cx - 42, cy + 4), width: 32, height: 42));
        drawBox(Rect.fromCenter(center: Offset(cx + 42, cy + 4), width: 32, height: 42));
        canvas.drawCircle(Offset(cx, cy + 4), 11, dot);
        break;
      case 'among':
        for (final offset in [
          const Offset(-34, -14),
          const Offset(34, -14),
          const Offset(-28, 18),
          const Offset(30, 18),
        ]) {
          canvas.drawCircle(Offset(cx + offset.dx, cy + offset.dy), 9, boxFill);
          canvas.drawCircle(Offset(cx + offset.dx, cy + offset.dy), 9, boxStroke);
        }
        canvas.drawCircle(Offset(cx, cy + 2), 11, dot);
        break;
      case 'at':
        canvas.drawLine(Offset(cx - 56, cy + 14), Offset(cx + 56, cy + 14), boxStroke);
        canvas.drawCircle(Offset(cx, cy - 6), 11, dot);
        canvas.drawLine(Offset(cx, cy + 5), Offset(cx, cy + 14), linePaint);
        break;
      case 'to':
      case 'toward':
        drawArrow(Offset(cx - 48, cy), Offset(cx + 12, cy));
        drawBox(Rect.fromCenter(center: Offset(cx + 36, cy), width: 34, height: 38));
        break;
      case 'from':
        drawBox(Rect.fromCenter(center: Offset(cx - 36, cy), width: 34, height: 38));
        drawArrow(Offset(cx - 12, cy), Offset(cx + 48, cy));
        break;
      case 'into':
        drawArrow(Offset(cx - 54, cy), Offset(cx - 2, cy));
        drawBox(Rect.fromCenter(center: Offset(cx + 18, cy), width: 52, height: 46));
        break;
      case 'out of':
        drawBox(Rect.fromCenter(center: Offset(cx - 22, cy), width: 50, height: 46));
        drawArrow(Offset(cx - 8, cy), Offset(cx + 52, cy));
        break;
      case 'through':
        drawBox(Rect.fromCenter(center: Offset(cx, cy), width: 46, height: 46));
        drawArrow(Offset(cx - 56, cy), Offset(cx + 56, cy));
        break;
      case 'across':
        canvas.drawLine(Offset(cx - 60, cy + 12), Offset(cx + 60, cy + 12), boxStroke);
        canvas.drawLine(Offset(cx - 60, cy + 20), Offset(cx + 60, cy + 20), boxStroke);
        drawArrow(Offset(cx - 40, cy - 10), Offset(cx + 40, cy - 10));
        break;
      case 'before':
      case 'after':
      case 'since':
      case 'for':
      case 'until':
        canvas.drawLine(Offset(cx - 56, cy + 4), Offset(cx + 56, cy + 4), boxStroke);
        canvas.drawCircle(Offset(cx, cy + 4), 6, Paint()..color = strokeColor);
        if (word == 'before') {
          drawArrow(Offset(cx - 48, cy - 14), Offset(cx - 8, cy - 14));
        } else if (word == 'after') {
          drawArrow(Offset(cx + 8, cy - 14), Offset(cx + 48, cy - 14));
        } else if (word == 'since') {
          canvas.drawCircle(Offset(cx - 32, cy + 4), 7, dot);
          drawArrow(Offset(cx - 25, cy - 14), Offset(cx + 44, cy - 14));
        } else if (word == 'until') {
          drawArrow(Offset(cx - 44, cy - 14), Offset(cx + 26, cy - 14));
          canvas.drawCircle(Offset(cx + 34, cy + 4), 7, dot);
        } else {
          canvas.drawLine(Offset(cx - 34, cy - 14), Offset(cx + 34, cy - 14), linePaint);
          canvas.drawCircle(Offset(cx - 34, cy - 14), 5, dot);
          canvas.drawCircle(Offset(cx + 34, cy - 14), 5, dot);
        }
        break;
      default:
        canvas.drawCircle(Offset(cx - 24, cy), 12, dot);
        canvas.drawCircle(Offset(cx + 24, cy), 12, boxFill);
        canvas.drawCircle(Offset(cx + 24, cy), 12, boxStroke);
        drawArrow(Offset(cx - 10, cy), Offset(cx + 10, cy));
        break;
    }
  }

  @override
  bool shouldRepaint(covariant _PrepositionDiagramPainter oldDelegate) {
    return oldDelegate.word != word || oldDelegate.accent != accent;
  }
}

class VisualExamplesSection extends StatefulWidget {
  const VisualExamplesSection({
    super.key,
    required this.onSelectLessonId,
  });

  final ValueChanged<String> onSelectLessonId;

  static const List<({String word, String lessonId, String caption, Color color})> gallery = [
    (word: 'in', lessonId: 'place_in', caption: 'Inside the box', color: AppTheme.primarySeed),
    (word: 'on', lessonId: 'place_on', caption: 'On the surface', color: AppTheme.accentTeal),
    (word: 'under', lessonId: 'place_under', caption: 'Below the box', color: AppTheme.accentAmber),
    (word: 'behind', lessonId: 'place_behind', caption: 'At the back', color: Color(0xFF7C3AED)),
    (word: 'beside', lessonId: 'place_beside', caption: 'Next to the box', color: Color(0xFF0284C7)),
    (word: 'between', lessonId: 'place_between', caption: 'In the middle', color: AppTheme.accentRose),
    (word: 'into', lessonId: 'dir_into', caption: 'Moving inside', color: Color(0xFF059669)),
    (word: 'out of', lessonId: 'dir_out_of', caption: 'Moving outside', color: Color(0xFFEA580C)),
    (word: 'through', lessonId: 'dir_through', caption: 'In and out', color: AppTheme.primarySeed),
    (word: 'across', lessonId: 'dir_across', caption: 'Side to side', color: AppTheme.accentTeal),
  ];

  @override
  State<VisualExamplesSection> createState() => _VisualExamplesSectionState();
}

class _VisualExamplesSectionState extends State<VisualExamplesSection> {
  bool _expanded = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => setState(() => _expanded = !_expanded),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppTheme.accentAmber.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.visibility_rounded, color: AppTheme.accentAmber, size: 20),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Visual Examples',
                          style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        Text(
                          'Illustrated diagrams for spatial & movement words',
                          style: theme.textTheme.labelSmall?.copyWith(color: colors.onSurfaceVariant),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    _expanded ? Icons.expand_less_rounded : Icons.expand_more_rounded,
                    color: colors.onSurfaceVariant,
                  ),
                ],
              ),
            ),
            if (_expanded) ...[
              const SizedBox(height: 12),
              SizedBox(
                height: 138,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: VisualExamplesSection.gallery.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    final item = VisualExamplesSection.gallery[index];
                    return SizedBox(
                      width: 146,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () => widget.onSelectLessonId(item.lessonId),
                        child: Column(
                          children: [
                            PrepositionVisualDiagram(
                              word: item.word,
                              color: item.color,
                              height: 92,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              item.word.toUpperCase(),
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: item.color,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              item.caption,
                              style: theme.textTheme.labelSmall?.copyWith(color: colors.onSurfaceVariant),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

extension PrepositionLessonDiagram on PrepositionLesson {
  Widget buildVisualDiagram() => PrepositionVisualDiagram(word: word, color: category.color);
}
