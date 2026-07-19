import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

class ProjectsPage extends StatelessWidget {
  final ScrollController? scrollController;
  const ProjectsPage({super.key, this.scrollController});

  @override
  Widget build(BuildContext context) {
    final projects = _demoProjects;

    return Scaffold(
      body: Focus(
        autofocus: true,
        onKeyEvent: (node, event) {
          if (event is KeyDownEvent || event is KeyRepeatEvent) {
            final controller = scrollController;
            if (controller != null && controller.hasClients) {
              if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
                controller.animateTo(
                  (controller.offset + 100).clamp(0, controller.position.maxScrollExtent),
                  duration: const Duration(milliseconds: 100),
                  curve: Curves.easeOut,
                );
                return KeyEventResult.handled;
              } else if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
                controller.animateTo(
                  (controller.offset - 100).clamp(0, controller.position.maxScrollExtent),
                  duration: const Duration(milliseconds: 100),
                  curve: Curves.easeOut,
                );
                return KeyEventResult.handled;
              }
            }
          }
          return KeyEventResult.ignored;
        },
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: ListView(
              controller: scrollController,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
              children: [
                LayoutBuilder(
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
              ],
            ),
          ),
        ),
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
    title: 'Sift - AI Confidence Matching',
    description:
    'Turn a raw account list into the companies worth contacting. Sift researches every company against your criteria, scores fit, and keeps the final list ready for outreach.',
    tags: ['Python', 'LLMs', 'RAG', 'Scraping', 'Prompt Engineering'],
    images: [
      "assets/projects/sift_signup.png",
      "assets/projects/sift_example.png",
      "assets/projects/sift_dashboard.png",
    ],
  ),
  _Project(
    title: 'Food Lab OCR Pipeline',
    description:
    'Engineered a YOLO-based computer vision pipeline to automate data extraction from nutrition tables and barcodes, improving lab reporting accuracy by removing manual bottlenecks.',
    tags: ['Python', 'YOLO', 'Computer Vision', 'OCR'],
    images: [
      "assets/projects/yolo.png",
      "assets/projects/yolo_sample.png",
    ],
  ),
  _Project(
    title: 'Selorce - SFA Platform',
    description:
        'Architected a sales-force automation ecosystem serving 75,000+ retailers. Scaled REST APIs on AWS (EC2, Lambda) to handle peak loads and improved field team efficiency.',
    tags: ['Node.js', 'PostgreSQL', 'AWS', 'REST APIs', 'Distributed Systems'],
    images: [
      "assets/projects/selorce0.png",
      "assets/projects/selorce1.png",
      "assets/projects/selorce2.png",
      "assets/projects/selorce3.png",
    ],
  ),
  _Project(
    title: 'Healthcare App',
    description:
        'A healthcare assistant app that allows guardians of old-aged people to monitor health related activites and notifications.',
    tags: ['Flutter', 'Node.js', 'PostgreSQL', 'AWS', 'REST APIs', 'Distributed Systems'],
    images: [
      "assets/projects/health1.png",
      "assets/projects/health2.png",
      "assets/projects/health3.png",
      "assets/projects/health4.png",
      "assets/projects/health5.png",
    ],
  ),
  _Project(
    title: 'Vitaran Live - B2B Trade',
    description:
        'A production B2B trading platform for FMCG wholesalers. Shipped real-time order tracking and delivery-partner interfaces used daily in the field.',
    tags: ['Node.js', 'PostgreSQL', 'WebSockets', 'Google Maps'],
    images: [
      "assets/projects/vl0.png",
      "assets/projects/vl1.png",
      "assets/projects/vl2.png",
    ],
  ),
  _Project(
    title: 'LOPE - Steel Marketplace',
    description:
        'A high-frequency steel trading marketplace with real-time price streaming and instant matching engines for industrial traders.',
    tags: ['Node.js', 'PostgreSQL', 'WebSockets', 'Real-time Data'],
    images: [
      "assets/projects/lope0.png",
      "assets/projects/lope1.png",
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

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      throw Exception('Could not launch $url');
    }
  }

  void _showGallery(BuildContext context) {
    if (widget.project.images == null || widget.project.images!.isEmpty) return;
    
    showDialog(
      context: context,
      builder: (context) => _GalleryDialog(images: widget.project.images!),
    );
  }

  @override
  Widget build(BuildContext context) {
    final fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    final slide = Tween<Offset>(
      begin: const Offset(0, 0.04),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));

    final bg = Colors.white.withOpacity(0.02);
    final border = Colors.white.withOpacity(0.08);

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
                  onTap: () => _showGallery(context),
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: bg,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                widget.project.title,
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineSmall
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                            ),
                            const SizedBox(width: 8),
                            if (widget.project.githubUrl != null)
                              _LinkPill(
                                icon: Icons.code_rounded,
                                label: 'Code',
                                onTap: () => _launchUrl(widget.project.githubUrl!),
                              ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          widget.project.description,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.white70,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 20),
                        _TagWrap(tags: widget.project.tags),
                        const SizedBox(height: 20),
                        if (widget.project.images != null && widget.project.images!.isNotEmpty)
                          SizedBox(
                            height: 80,
                            child: CarouselView(
                              itemExtent: 80,
                              shrinkExtent: 60,
                              children: widget.project.images!
                                  .map((e) => ClipRRect(
                                        borderRadius: BorderRadius.circular(8),
                                        child: Image.asset(
                                          e, 
                                          fit: BoxFit.cover,
                                          errorBuilder: (_, __, ___) => Container(
                                            color: Colors.white12,
                                            child: const Icon(Icons.image_not_supported_outlined, color: Colors.white24, size: 20),
                                          ),
                                        ),
                                      ))
                                  .toList(),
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

class _GalleryDialog extends StatefulWidget {
  final List<String> images;

  const _GalleryDialog({required this.images});

  @override
  State<_GalleryDialog> createState() => _GalleryDialogState();
}

class _GalleryDialogState extends State<_GalleryDialog> {
  late final PageController _pageController;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _next() {
    if (_currentIndex < widget.images.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _prev() {
    if (_currentIndex > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Focus(
      autofocus: true,
      onKeyEvent: (node, event) {
        if (event is KeyDownEvent) {
          if (event.logicalKey == LogicalKeyboardKey.arrowRight) {
            _next();
            return KeyEventResult.handled;
          } else if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
            _prev();
            return KeyEventResult.handled;
          } else if (event.logicalKey == LogicalKeyboardKey.escape) {
            Navigator.pop(context);
            return KeyEventResult.handled;
          }
        }
        return KeyEventResult.ignored;
      },
      child: Dialog.fullscreen(
        backgroundColor: Colors.black.withOpacity(0.9),
        child: Stack(
          children: [
            PageView.builder(
              controller: _pageController,
              itemCount: widget.images.length,
              onPageChanged: (index) => setState(() => _currentIndex = index),
              itemBuilder: (context, index) {
                return InteractiveViewer(
                  child: Center(
                    child: Image.asset(
                      widget.images[index],
                      fit: BoxFit.contain,
                    ),
                  ),
                );
              },
            ),
            // Close Button
            Positioned(
              top: 20,
              right: 20,
              child: IconButton(
                icon: const Icon(Icons.close, color: Colors.white, size: 30),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            // Left Button
            if (_currentIndex > 0)
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.only(left: 16),
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 40),
                    onPressed: _prev,
                  ),
                ),
              ),
            // Right Button
            if (_currentIndex < widget.images.length - 1)
              Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: IconButton(
                    icon: const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 40),
                    onPressed: _next,
                  ),
                ),
              ),
            if (widget.images.length > 1)
              Positioned(
                bottom: 20,
                left: 0,
                right: 0,
                child: Center(
                  child: Text(
                    '${_currentIndex + 1} / ${widget.images.length}',
                    style: const TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _TagWrap extends StatelessWidget {
  const _TagWrap({required this.tags});

  final List<String> tags;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: tags
          .map(
            (t) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFFFFD700).withOpacity(0.1),
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: const Color(0xFFFFD700).withOpacity(0.2)),
              ),
              child: Text(
                t, 
                style: const TextStyle(
                  color: Color(0xFFFFD700), 
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                )
              ),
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
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(28),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: Colors.white10),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: const Color(0xFFFFD700)),
            const SizedBox(width: 8),
            Text(
              label, 
              style: const TextStyle(
                color: Colors.white, 
                fontSize: 12, 
                fontWeight: FontWeight.bold,
              )
            ),
          ],
        ),
      ),
    );
  }
}
