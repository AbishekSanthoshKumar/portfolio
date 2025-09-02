import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class ProjectsPage extends StatelessWidget {
  const ProjectsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final projects = _demoProjects;

    return Scaffold(
      body: ListView(
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              child: LayoutBuilder(
                builder: (context, c) {
                  final maxW = c.maxWidth;
                  final crossCount = maxW >= 1100
                      ? 3
                      : maxW >= 750
                      ? 2
                      : 1;
                  final cardW = (maxW - (16.0 * (crossCount - 1))) / crossCount;

                  return Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    children: projects
                        .map(
                          (p) => SizedBox(width: cardW, child: _ProjectCard(p)),
                        )
                        .toList(),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Project {
  final String title;
  final String description;
  final List<String> tags;
  final String? githubUrl;
  final String? liveUrl;
  final List<String>? images;

  const _Project({
    required this.title,
    required this.description,
    required this.tags,
    this.githubUrl,
    this.liveUrl,
    this.images,
  });
}

const _demoProjects = <_Project>[
  _Project(
    title: 'FOODIYO - Food Delivery App',
    description:
        'An app that enables food ordering for customers and menu creating for restaurants',
    tags: ['Flutter', 'Animations', 'UI'],
    githubUrl: 'https://github.com/example/motion-gallery',
    liveUrl: null,
    images: [
      "assets/projects/foodiyo0.png",
      "assets/projects/foodiyo1.png",
      "assets/projects/foodiyo2.png",
      "assets/projects/foodiyo3.png",
      "assets/projects/foodiyo4.png",
    ],
  ),
  _Project(
    title: 'Expense Calculator',
    description:
        'An app where you can track your expenses and calculate your savings',
    tags: ['Flutter', 'Firebase', 'Clean Architecture'],
    githubUrl: 'https://github.com/example/habitcraft',
    liveUrl: 'https://example.com/habitcraft',
    images: [
      "assets/projects/exp0.png",
      "assets/projects/exp1.png",
      "assets/projects/exp2.png",
    ],
  ),
  _Project(
    title: 'Vitaran Live',
    description:
        'A trading app for wholesalers, retailers and distributors to trade with FMCG or other category products.',
    tags: ['Flutter', 'State Management', 'Caching', 'Google Maps'],
    githubUrl: 'https://github.com/example/foodsnap',
    liveUrl: null,
    images: [
      "assets/projects/vl0.png",
      "assets/projects/vl1.png",
      "assets/projects/vl2.png",
      "assets/projects/vl3.png",
    ],
  ),
  _Project(
    title: 'Vitaran Laabh Retailer',
    description:
        'A trading app for wholesalers, retailers and distributors to trade with FMCG or other category products.',
    tags: ['Flutter', 'State Management', 'Caching', 'Google Maps'],
    githubUrl: 'https://github.com/example/foodsnap',
    liveUrl: null,
    images: [
      "assets/projects/vla0.png",
      "assets/projects/vla1.png",
      "assets/projects/vla2.png",
      "assets/projects/vla3.png",
    ],
  ),
  _Project(
    title: 'Vitaran Live Partner',
    description:
        'A partner app for delivery partners to deliver the products on time',
    tags: ['Flutter', 'State Management', 'Caching', 'Google Maps'],
    githubUrl: 'https://github.com/example/foodsnap',
    liveUrl: null,
    images: [
      "assets/projects/vld0.png",
      "assets/projects/vld1.png",
      "assets/projects/vld2.png",
    ],
  ),
  _Project(
    title: 'Selorce',
    description:
        'An app provided to manufacturer and distributor companies to enable their salesmen to take the orders from retailer shops.',
    tags: ['Flutter', 'Responsive UI', 'Google Maps'],
    githubUrl: 'https://github.com/example/flutter-portfolio',
    liveUrl: null,
    images: [
      "assets/projects/selorce0.png",
      "assets/projects/selorce1.png",
      "assets/projects/selorce2.png",
      "assets/projects/selorce3.png",
      "assets/projects/selorce5.png",
      "assets/projects/selorce6.png",
      "assets/projects/selorce7.png",
    ],
  ),
  _Project(
    title: 'LOPE',
    description:
        'A steel trading app for traders and manufacturers to trade with each other.',
    tags: ['Flutter', 'Streams', 'Theming'],
    githubUrl: 'https://github.com/example/chatz',
    liveUrl: 'https://example.com/chatz',
    images: [
      "assets/projects/lope0.png",
      "assets/projects/lope1.png",
      "assets/projects/lope2.png",
      "assets/projects/lope3.png",
      "assets/projects/lope4.png",
    ],
  ),
];

class _ProjectCard extends StatefulWidget {
  const _ProjectCard(this.project);

  final _Project project;

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  bool _hovering = false;
  bool _pressed = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    )..forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    final slide = Tween<Offset>(
      begin: const Offset(0, 0.06),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));

    final bg = Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.08);
    final border = Theme.of(context).colorScheme.outline.withOpacity(0.10);

    final scale = _pressed
        ? 0.98
        : _hovering
        ? 1.02
        : 1.0;

    return MouseRegion(
      onEnter: (_) {
        if (kIsWeb ||
            defaultTargetPlatform == TargetPlatform.macOS ||
            defaultTargetPlatform == TargetPlatform.windows ||
            defaultTargetPlatform == TargetPlatform.linux) {
          setState(() => _hovering = true);
        }
      },
      onExit: (_) => setState(() => _hovering = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedBuilder(
        animation: _ctrl,
        builder: (context, _) {
          return AnimatedOpacity(
            opacity: fade.value,
            duration: const Duration(milliseconds: 200),
            child: AnimatedSlide(
              offset: slide.value,
              duration: const Duration(milliseconds: 200),
              child: AnimatedScale(
                scale: scale,
                duration: const Duration(milliseconds: 140),
                child: GestureDetector(
                  onTapDown: (_) => setState(() => _pressed = true),
                  onTapCancel: () => setState(() => _pressed = false),
                  onTapUp: (_) => setState(() => _pressed = false),
                  onTap: () {
                    // You can route to a detail page or launch URLs here.
                    // For URL launch, add url_launcher later if you wish.
                  },
                  child: Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: bg,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title + optional links row
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                widget.project.title,
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineMedium
                                    ?.copyWith(fontSize: 22),
                              ),
                            ),
                            const SizedBox(width: 8),
                            if (widget.project.githubUrl != null)
                              _LinkPill(
                                icon: Icons.code_rounded,
                                label: 'Code',
                                onTap: () {
                                  // add url_launcher later if needed
                                },
                              ),
                            if (widget.project.liveUrl != null)
                              Padding(
                                padding: const EdgeInsets.only(left: 8),
                                child: _LinkPill(
                                  icon: Icons.open_in_new_rounded,
                                  label: 'Live',
                                  onTap: () {
                                    // add url_launcher later if needed
                                  },
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          widget.project.description,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 14),
                        _TagWrap(tags: widget.project.tags),
                        SizedBox(
                          height: 100,
                          child: CarouselView(
                            itemExtent: 100,
                            children: (widget.project.images ?? [])
                                .map((e) => Image.asset(e))
                                .toList(),
                            backgroundColor: Colors.transparent,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _TagWrap extends StatelessWidget {
  const _TagWrap({required this.tags});

  final List<String> tags;

  @override
  Widget build(BuildContext context) {
    final chipBg = Theme.of(
      context,
    ).colorScheme.surfaceVariant.withOpacity(0.08);
    final chipBorder = Theme.of(context).colorScheme.outline.withOpacity(0.10);
    final textStyle = Theme.of(context).textTheme.bodyMedium;

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: tags
          .map(
            (t) => Chip(
              label: Text(t, style: textStyle),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              backgroundColor: chipBg,
              shape: StadiumBorder(side: BorderSide(color: chipBorder)),
            ),
          )
          .toList(),
    );
  }
}

class _LinkPill extends StatelessWidget {
  const _LinkPill({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bg = Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.08);
    final border = Theme.of(context).colorScheme.outline.withOpacity(0.10);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(28),
        child: Ink(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: border),
          ),
          child: Row(
            children: [
              Icon(icon, size: 16, color: const Color(0xFFFFD700)),
              const SizedBox(width: 6),
              Text(label, style: Theme.of(context).textTheme.bodyMedium),
            ],
          ),
        ),
      ),
    );
  }
}
