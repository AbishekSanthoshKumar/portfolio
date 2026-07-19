import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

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

  // In a real scenario, this would link to the hosted resume.pdf
  Future<void> _downloadCV() async {
    const url = 'https://github.com/AbishekSanthoshKumar'; // Replace with actual PDF link
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Widget _backdrop() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0A0A0A), Color(0xFF121212)],
        ),
      ),
    );
  }

  TextStyle _baseNameStyle(double scale) => TextStyle(
    fontFamily: 'Montserrat',
    fontSize: 48 * scale,
    fontWeight: FontWeight.w900,
    letterSpacing: -1.5,
    color: Colors.white,
  );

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
    final scale = (w / 1200).clamp(0.5, 1.1);
    final nameStyle = _baseNameStyle(scale);

    final sizeA = _measureText('Abishek', nameStyle, w);
    final sizeS = _measureText('Santhosh', nameStyle, w);
    final sizeK = _measureText('Kumar', nameStyle, w);

    final gap = (w * 0.04).clamp(12.0, 32.0);
    final totalRowWidth = sizeA.width + gap + sizeS.width + gap + sizeK.width;
    final rowStartX = (w - totalRowWidth) / 2;

    final ax = rowStartX + sizeA.width / 2;
    final sx = rowStartX + sizeA.width + gap + sizeS.width / 2;
    final kx = rowStartX + sizeA.width + gap + sizeS.width + gap + sizeK.width / 2;

    final baseY = h * 0.44;

    final abishekStart = Offset(w / 2, -h * 0.2);
    final santhoshStart = Offset(-w * 0.3, baseY);
    final kumarStart = Offset(w * 1.3, baseY);
    final centerPos = Offset(w / 2, baseY);

    return Stack(
      children: [
        _backdrop(),
        // Subtle background decoration
        Positioned(
          top: -100,
          right: -100,
          child: Container(
            width: 400,
            height: 400,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFFFFD700).withOpacity(0.03),
            ),
          ),
        ),
        AnimatedBuilder(
          animation: _ctrl,
          builder: (context, _) {
            final t = _ctrl.value;

            final aToCenterT = _segment(t, 0.00, 0.35);
            final sToCenterT = _segment(t, 0.15, 0.50);
            final kToCenterT = _segment(t, 0.35, 0.70);
            final toFinalT   = _segment(t, 0.70, 1.00);

            final abishekPos = _lerpChain(abishekStart, centerPos, Offset(ax, baseY), aToCenterT, toFinalT);
            final santhoshPos = _lerpChain(santhoshStart, centerPos, Offset(sx, baseY), sToCenterT, toFinalT);
            final kumarPos = _lerpChain(kumarStart, centerPos, Offset(kx, baseY), kToCenterT, toFinalT);

            final abishekOpacity = _opacityOver(t, enter: 0.00, solid: 0.20);
            final santhoshOpacity = _opacityOver(t, enter: 0.15, solid: 0.30);
            final kumarOpacity = _opacityOver(t, enter: 0.35, solid: 0.45);

            final subOpacity = Curves.easeOut.transform(_segment(t, 0.75, 1.0));

            return Stack(
              children: [
                Positioned.fill(
                  top: baseY + 80 * scale,
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: Opacity(
                      opacity: subOpacity,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'CRAFTING HIGH-PERFORMANCE DIGITAL EXPERIENCES',
                            style: TextStyle(
                              letterSpacing: 4,
                              fontSize: 14 * scale,
                              fontWeight: FontWeight.w300,
                              color: Colors.white70,
                            ),
                          ),
                          const SizedBox(height: 32),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              FilledButton(
                                onPressed: _downloadCV,
                                style: FilledButton.styleFrom(
                                  backgroundColor: const Color(0xFFFFD700),
                                  foregroundColor: Colors.black,
                                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                ),
                                child: const Text('VIEW RESUME', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                              ),
                              const SizedBox(width: 16),
                              OutlinedButton(
                                onPressed: _replay,
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Colors.white,
                                  side: const BorderSide(color: Colors.white24),
                                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                ),
                                child: const Text('REPLAY INTRO', style: TextStyle(letterSpacing: 1.2)),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                _centeredText(offset: abishekPos, text: 'Abishek', style: nameStyle, opacity: abishekOpacity, measured: sizeA),
                _centeredText(offset: santhoshPos, text: 'Santhosh', style: nameStyle, opacity: santhoshOpacity, measured: sizeS),
                _centeredText(offset: kumarPos, text: 'Kumar', style: nameStyle, opacity: kumarOpacity, measured: sizeK),
              ],
            );
          },
        ),
      ],
    );
  }

  double _segment(double t, double start, double end) => (t <= start) ? 0.0 : (t >= end) ? 1.0 : (t - start) / (end - start);

  Offset _lerpChain(Offset from, Offset mid, Offset to, double toMidT, double toFinalT) {
    final first = Offset.lerp(from, mid, Curves.easeOutCubic.transform(toMidT))!;
    return Offset.lerp(first, to, Curves.easeInOutCubic.transform(toFinalT))!;
  }

  double _opacityOver(double t, {required double enter, required double solid}) {
    final fadeIn = _segment(t, enter, enter + 0.1);
    final hold = _segment(t, solid, 1.0);
    return Curves.easeOut.transform(fadeIn) * hold;
  }

  Widget _centeredText({required Offset offset, required String text, required TextStyle style, required double opacity, required Size measured}) {
    return Positioned(
      left: offset.dx - measured.width / 2,
      top: offset.dy - measured.height * 0.6,
      child: Opacity(
        opacity: opacity,
        child: Text(text, style: style),
      ),
    );
  }
}
