import 'package:flutter/material.dart';

/// Hero section with staged name animation:
/// 1) Abishek from top
/// 2) Santhosh from left
/// 3) Kumar from right
/// 4) All three align in a horizontal row (no overlap)
class HeroPage extends StatefulWidget {
  const HeroPage({super.key});

  @override
  State<HeroPage> createState() => _HeroPageState();
}

class _HeroPageState extends State<HeroPage> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  static const _total = Duration(milliseconds: 2800);

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: _total)..forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _replay() => _ctrl.forward(from: 0);

  // Background
  Widget _backdrop() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0E0E0E), Color(0xFF1A1A1A)],
        ),
      ),
    );
  }

  TextStyle _baseNameStyle(double scale) => TextStyle(
    fontFamily: 'Montserrat',
    fontSize: 42 * scale, // responsive base size
    fontWeight: FontWeight.w800,
    letterSpacing: 1.0,
    color: const Color(0xFFF5F5F5),
  );

  // Measure text size precisely for layout
  Size _measureText(String text, TextStyle style, double maxWidth) {
    final tp = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
      maxLines: 1,
    )..layout(minWidth: 0, maxWidth: maxWidth);
    return tp.size;
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final h = MediaQuery.sizeOf(context).height;
    final scale = (w / 1200).clamp(0.6, 1.25);
    final nameStyle = _baseNameStyle(scale);

    // Pre-measure widths to compute non-overlapping row
    final sizeA = _measureText('Abishek', nameStyle, w);
    final sizeS = _measureText('Santhosh', nameStyle, w);
    final sizeK = _measureText('Kumar', nameStyle, w);

    // Adaptive gap: keep at least 16px, scale with width but not too large
    final gap = (w * 0.05).clamp(16.0, 48.0);

    // Total width of the final row (A + gap + S + gap + K)
    final totalRowWidth = sizeA.width + gap + sizeS.width + gap + sizeK.width;

    // Start X for the final row (center the whole row)
    final rowStartX = (w - totalRowWidth) / 2;

    // Final centers for each word (we position by center to simplify animation math)
    final ax = rowStartX + sizeA.width / 2;
    final sx = rowStartX + sizeA.width + gap + sizeS.width / 2;
    final kx = rowStartX + sizeA.width + gap + sizeS.width + gap + sizeK.width / 2;

    // Y position a bit above center
    final baseY = h * 0.46;

    // Entrance start positions (off-screen)
    final abishekStart = Offset(w / 2, -h * 0.35); // from top
    final santhoshStart = Offset(-w * 0.40, baseY); // from left
    final kumarStart = Offset(w * 1.40, baseY); // from right

    // Center staging (they meet here briefly before spreading into row)
    final centerPos = Offset(w / 2, baseY);

    return Stack(
      children: [
        _backdrop(),
        LayoutBuilder(
          builder: (context, constraints) {
            return AnimatedBuilder(
              animation: _ctrl,
              builder: (context, _) {
                final t = _ctrl.value;

                // Timeline segments
                final aToCenterT = _segment(t, 0.00, 0.35);
                final sToCenterT = _segment(t, 0.15, 0.50);
                final kToCenterT = _segment(t, 0.35, 0.70);
                final toFinalT   = _segment(t, 0.70, 1.00);

                // Positions (two-step: start -> center -> final)
                final abishekPos = _lerpChain(
                  abishekStart,
                  centerPos,
                  Offset(ax, baseY),
                  aToCenterT,
                  toFinalT,
                );
                final santhoshPos = _lerpChain(
                  santhoshStart,
                  centerPos,
                  Offset(sx, baseY),
                  sToCenterT,
                  toFinalT,
                );
                final kumarPos = _lerpChain(
                  kumarStart,
                  centerPos,
                  Offset(kx, baseY),
                  kToCenterT,
                  toFinalT,
                );

                // Opacities (fade in per entrance)
                final abishekOpacity = _opacityOver(t, enter: 0.00, solid: 0.20);
                final santhoshOpacity = _opacityOver(t, enter: 0.15, solid: 0.30);
                final kumarOpacity = _opacityOver(t, enter: 0.35, solid: 0.45);

                // Subheading reveal
                final subOpacity = Curves.easeOut.transform(_segment(t, 0.72, 0.95));

                return Stack(
                  children: [
                    // Subheading + CTA
                    Positioned.fill(
                      top: baseY + 56 * scale,
                      child: Align(
                        alignment: Alignment.topCenter,
                        child: Opacity(
                          opacity: subOpacity,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Flutter Developer • UI Engineer',
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  fontSize: 16 * scale,
                                  color: const Color(0xFFBEBEBE),
                                ),
                              ),
                              const SizedBox(height: 16),
                              FilledButton.icon(
                                onPressed: _replay,
                                icon: const Icon(Icons.replay),
                                label: const Text('Replay'),
                                style: FilledButton.styleFrom(
                                  backgroundColor: const Color(0xFFFFD700),
                                  foregroundColor: Colors.black,
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 20 * scale,
                                    vertical: 14 * scale,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    // Names (positioned by measured size, centered on their offsets)
                    _centeredText(
                      offset: abishekPos,
                      text: 'Abishek',
                      style: nameStyle,
                      opacity: abishekOpacity,
                      measured: sizeA,
                    ),
                    _centeredText(
                      offset: santhoshPos,
                      text: 'Santhosh',
                      style: nameStyle,
                      opacity: santhoshOpacity,
                      measured: sizeS,
                    ),
                    _centeredText(
                      offset: kumarPos,
                      text: 'Kumar',
                      style: nameStyle,
                      opacity: kumarOpacity,
                      measured: sizeK,
                    ),
                  ],
                );
              },
            );
          },
        ),
      ],
    );
  }

  // Helpers -------------------------------------------------------------

  double _segment(double t, double start, double end) {
    if (t <= start) return 0.0;
    if (t >= end) return 1.0;
    return (t - start) / (end - start);
  }

  Offset _lerpChain(Offset from, Offset mid, Offset to, double toMidT, double toFinalT) {
    final first = Offset.lerp(from, mid, Curves.easeOutCubic.transform(toMidT))!;
    return Offset.lerp(first, to, Curves.easeInOutCubic.transform(toFinalT))!;
  }

  double _opacityOver(double t, {required double enter, required double solid}) {
    final fadeIn = _segment(t, enter, enter + 0.12);
    final hold = _segment(t, solid, 1.0);
    return Curves.easeOut.transform(fadeIn) * hold;
  }

  Widget _centeredText({
    required Offset offset,
    required String text,
    required TextStyle style,
    required double opacity,
    required Size measured,
  }) {
    // Place top-left so that (offset) becomes the visual center of the text
    final left = offset.dx - measured.width / 2;
    final top = offset.dy - measured.height * 0.65; // optical centering tweak

    return Positioned(
      left: left,
      top: top,
      child: Opacity(
        opacity: opacity,
        child: Text(
          text,
          style: style.copyWith(
            shadows: const [
              Shadow(blurRadius: 20, color: Colors.black54, offset: Offset(0, 8)),
            ],
          ),
        ),
      ),
    );
  }
}
