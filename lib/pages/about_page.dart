import 'package:flutter/material.dart';

/// A responsive "About Me" section (pure Flutter).
/// - Left: avatar placeholder + quick facts
/// - Right: intro text, highlights, skill chips
/// - Subtle entrance animations with AnimatedOpacity/AnimatedSlide
class AboutPage extends StatefulWidget {
  const AboutPage({super.key});

  @override
  State<AboutPage> createState() => _AboutPageState();
}

class _AboutPageState extends State<AboutPage> with TickerProviderStateMixin {
  late final AnimationController _leftCtrl;
  late final AnimationController _rightCtrl;

  @override
  void initState() {
    super.initState();
    _leftCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    )..forward();
    _rightCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    // Stagger
    Future.delayed(const Duration(milliseconds: 150), () {
      if (mounted) _rightCtrl.forward();
    });
  }

  @override
  void dispose() {
    _leftCtrl.dispose();
    _rightCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final w = MediaQuery.sizeOf(context).width;
    final isWide = w >= 900;

    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: isWide
                ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 4, child: _LeftPanel(controller: _leftCtrl)),
                const SizedBox(width: 32),
                Expanded(flex: 6, child: _RightPanel(controller: _rightCtrl)),
              ],
            )
                : ListView(
              children: [
                _LeftPanel(controller: _leftCtrl),
                const SizedBox(height: 24),
                Expanded(child: _RightPanel(controller: _rightCtrl)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// LEFT SIDE: Avatar + quick facts
class _LeftPanel extends StatelessWidget {
  const _LeftPanel({required this.controller});

  final AnimationController controller;

  @override
  Widget build(BuildContext context) {
    final slide = Tween<Offset>(begin: const Offset(-0.12, 0), end: Offset.zero)
        .animate(CurvedAnimation(parent: controller, curve: Curves.easeOutCubic));
    final fade = CurvedAnimation(parent: controller, curve: Curves.easeOut);

    final cardColor = Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.12);
    final borderColor = Theme.of(context).colorScheme.outline.withOpacity(0.12);

    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return AnimatedOpacity(
          opacity: fade.value,
          duration: Duration.zero,
          child: AnimatedSlide(
            offset: slide.value,
            duration: Duration.zero,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: borderColor),
              ),
              child: Column(
                children: [
                  // Avatar placeholder
                  Container(
                    width: 180,
                    height: 180,
                    decoration: BoxDecoration(
                      image: DecorationImage(image: AssetImage("assets/profile.png"), fit: BoxFit.fill),
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        colors: [Color(0xFFFFD700), Color(0xFFFF8C00)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black54,
                          blurRadius: 18,
                          offset: Offset(0, 10),
                        ),
                      ],
                    ),
                    // child: const Center(
                    //   child: Text(
                    //     'A',
                    //     style: TextStyle(
                    //       color: Colors.black,
                    //       fontSize: 72,
                    //       fontWeight: FontWeight.w900,
                    //     ),
                    //   ),
                    // ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Abishek Santhosh Kumar',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Software Engineer • Flutter Developer',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 20),
                  const _QuickFacts(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _QuickFacts extends StatelessWidget {
  const _QuickFacts();

  @override
  Widget build(BuildContext context) {
    final items = const [
      (Icons.location_on_rounded, 'Bengaluru, India'),
      (Icons.email_rounded, 'abhisheksanthosh77@gmail.com'),
      (Icons.link_rounded, 'linkedin.com/in/abishek-santhosh-kumar-9a87581b2/'),
      (Icons.code_rounded, 'github.com/AbishekSanthoshKumar'),
    ];

    return Column(
      children: [
        for (final (icon, label) in items) ...[
          const SizedBox(height: 10),
          Row(
            children: [
              Icon(icon, size: 20, color: const Color(0xFFFFD700)),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  label,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

/// RIGHT SIDE: Intro, highlights, and skill chips
class _RightPanel extends StatelessWidget {
  const _RightPanel({required this.controller});

  final AnimationController controller;

  @override
  Widget build(BuildContext context) {
    final slide =
    Tween<Offset>(begin: const Offset(0.12, 0), end: Offset.zero).animate(
      CurvedAnimation(parent: controller, curve: Curves.easeOutCubic),
    );
    final fade = CurvedAnimation(parent: controller, curve: Curves.easeOut);

    final headline = Theme.of(context)
        .textTheme
        .headlineMedium
        ?.copyWith(fontSize: 30, fontWeight: FontWeight.w800);

    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return AnimatedOpacity(
          opacity: fade.value,
          duration: Duration.zero,
          child: AnimatedSlide(
            offset: slide.value,
            duration: Duration.zero,
            child: Column(
              // crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('About Me', style: headline),
                const SizedBox(height: 12),
                Text(
                  "I'm a Flutter developer focused on crafting high-performance, "
                      "polished mobile apps with delightful motion and clean architecture. "
                      "I care about design systems, pixel-perfect UI, and scalable code.",
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 24),
                _HighlightsRow(),
                const SizedBox(height: 24),
                Text('Skills', style: headline),
                const SizedBox(height: 12),
                _SkillWrap(
                  skills: const [
                    'Flutter',
                    'Dart',
                    'Animations',
                    'State Management',
                    'REST / GraphQL',
                    'Firebase',
                    'Clean Architecture',
                    'Unit / Widget Testing',
                    'CI/CD',
                    'Git',
                    'Material 3',
                    'Responsive UI',
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _HighlightsRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cards = const [
      _MetricCard(label: 'Experience', value: '3+ yrs'),
      _MetricCard(label: 'Projects', value: '15+'),
      _MetricCard(label: 'Avg. FPS', value: '60'),
    ];
    return LayoutBuilder(
      builder: (context, c) {
        final isWide = c.maxWidth > 800;
        return Wrap(
          spacing: 12,
          runSpacing: 12,
          children: cards
              .map((e) => SizedBox(
            width: isWide ? (c.maxWidth - 24) / 3 : c.maxWidth,
            child: e,
          ))
              .toList(),
        );
      },
    );
  }
}

class _MetricCard extends StatefulWidget {
  const _MetricCard({required this.label, required this.value});

  final String label;
  final String value;

  @override
  State<_MetricCard> createState() => _MetricCardState();
}

class _MetricCardState extends State<_MetricCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bg = Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.08);
    final border = Theme.of(context).colorScheme.outline.withOpacity(0.08);

    final fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    final slide = Tween<Offset>(begin: const Offset(0, 0.08), end: Offset.zero)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));

    return AnimatedBuilder(
      animation: _ctrl,
      builder: (context, _) {
        return AnimatedOpacity(
          opacity: fade.value,
          duration: Duration.zero,
          child: AnimatedSlide(
            offset: slide.value,
            duration: Duration.zero,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
              decoration: BoxDecoration(
                color: bg,
                border: Border.all(color: border),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.value,
                      style: Theme.of(context).textTheme.headlineMedium),
                  const SizedBox(height: 6),
                  Text(widget.label, style: Theme.of(context).textTheme.bodyMedium),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _SkillWrap extends StatelessWidget {
  const _SkillWrap({required this.skills});

  final List<String> skills;

  @override
  Widget build(BuildContext context) {
    final chipBg =
    Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.08);
    final chipBorder =
    Theme.of(context).colorScheme.outline.withOpacity(0.10);

    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: skills
          .map(
            (s) => Chip(
          label: Text(s),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          backgroundColor: chipBg,
          shape: StadiumBorder(side: BorderSide(color: chipBorder)),
          labelStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.black),
        ),
      )
          .toList(),
    );
  }
}
