import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';

// Import your existing pages:
import 'pages/hero.page.dart';
import 'pages/about_page.dart';
import 'pages/projects_page.dart';
import 'pages/experience_page.dart';
import 'pages/education_page.dart';
import 'pages/skills_page.dart';
import 'pages/contact_page.dart';

class ScrollShell extends StatefulWidget {
  const ScrollShell({super.key});

  @override
  State<ScrollShell> createState() => _ScrollShellState();
}

class _ScrollShellState extends State<ScrollShell> {
  late final PageController _pageCtrl;
  int _index = 0;
  bool _isAnimating = false;

  // Controllers for each scrollable page
  late final List<ScrollController> _controllers;

  final _labels = const <String>[
    'Home',
    'About Me',
    'My Projects',
    'Experience',
    'Education',
    'Skills',
    'Contact',
  ];

  @override
  void initState() {
    super.initState();
    _pageCtrl = PageController();
    // Initialize 7 controllers for 7 pages
    _controllers = List.generate(7, (index) => ScrollController());
  }

  @override
  void dispose() {
    _pageCtrl.dispose();
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _go(int i) async {
    if (i < 0 || i >= _labels.length || _isAnimating) return;
    
    setState(() => _isAnimating = true);
    await _pageCtrl.animateToPage(
      i,
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeInOutCubic,
    );
    if (mounted) {
      setState(() => _isAnimating = false);
    }
  }

  void _handlePointerSignal(PointerSignalEvent event) {
    if (event is PointerScrollEvent && !_isAnimating) {
      final controller = _controllers[_index];
      
      // If the page has a scrollable area, check boundaries
      if (controller.hasClients) {
        final pos = controller.position;
        final delta = event.scrollDelta.dy;

        if (delta > 0) {
          // Scrolling Down: Only move to next page if reached bottom
          if (pos.pixels >= pos.maxScrollExtent - 1.0) {
            _go(_index + 1);
          }
        } else if (delta < 0) {
          // Scrolling Up: Only move to prev page if reached top
          if (pos.pixels <= pos.minScrollExtent + 1.0) {
            _go(_index - 1);
          }
        }
      } else {
        // Page is not scrollable (like Hero), just switch pages
        if (event.scrollDelta.dy > 10) {
          _go(_index + 1);
        } else if (event.scrollDelta.dy < -10) {
          _go(_index - 1);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      const HeroPage(),
      AboutPage(scrollController: _controllers[1]),
      ProjectsPage(scrollController: _controllers[2]),
      ExperiencePage(scrollController: _controllers[3]),
      EducationPage(scrollController: _controllers[4]),
      SkillsPage(scrollController: _controllers[5]),
      ContactPage(scrollController: _controllers[6]),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      // Requirement #3: Prevent appbar from being on top of body
      extendBodyBehindAppBar: false,
      appBar: AppBar(
        title: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: Text(
            _labels[_index],
            key: ValueKey(_index),
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 1.2),
          ),
        ),
        // Requirement #3: Invisible background
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        actions: [
          IconButton(
            onPressed: () => _go(_index - 1),
            icon: const Icon(Icons.keyboard_arrow_up_rounded, size: 28),
            tooltip: 'Previous Section',
          ),
          IconButton(
            onPressed: () => _go(_index + 1),
            icon: const Icon(Icons.keyboard_arrow_down_rounded, size: 28),
            tooltip: 'Next Section',
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: Listener(
        onPointerSignal: _handlePointerSignal,
        child: Stack(
          children: [
            PageView(
              controller: _pageCtrl,
              scrollDirection: Axis.vertical,
              physics: const NeverScrollableScrollPhysics(),
              onPageChanged: (i) => setState(() => _index = i),
              children: pages,
            ),
            
            // Side navigation indicator
            Positioned(
              right: 20,
              top: 0,
              bottom: 0,
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(pages.length, (i) {
                    final selected = i == _index;
                    return GestureDetector(
                      onTap: () => _go(i),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        width: selected ? 10 : 6,
                        height: selected ? 10 : 6,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: selected ? const Color(0xFFFFD700) : Colors.white24,
                          boxShadow: selected ? [
                            BoxShadow(
                              color: const Color(0xFFFFD700).withOpacity(0.3),
                              blurRadius: 6,
                            )
                          ] : null,
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
