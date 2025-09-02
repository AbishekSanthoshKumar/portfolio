import 'package:flutter/material.dart';

// Import your existing pages:
import 'pages/hero.page.dart';
import 'pages/name_animation_page.dart';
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

  final _pages = const <Widget>[
    HeroPage(),
    // NameAnimationPage(),
    AboutPage(),
    ProjectsPage(),
    ExperiencePage(),
    EducationPage(),
    SkillsPage(),
    ContactPage(),
  ];

  static const _labels = <String>[
    '',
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
  }

  @override
  void dispose() {
    _pageCtrl.dispose();
    super.dispose();
  }

  void _go(int i) {
    _pageCtrl.animateToPage(
      i,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 1050;

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      // Optional minimal app bar showing current section
      appBar: AppBar(
        title: Text(_labels[_index]),
        backgroundColor: const Color(0xFF121212).withOpacity(0.7),
        actions: [
          ElevatedButton.icon(onPressed: () {
            final nextIndex = (_index - 1) % _pages.length;
            _pageCtrl.animateToPage(
              nextIndex,
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeInOutCubic,
            );
          }, label: Text("Prev"),
          icon: Icon(Icons.arrow_upward_rounded),),
          ElevatedButton.icon(onPressed: () {
            final nextIndex = (_index + 1) % _pages.length;
            _pageCtrl.animateToPage(
              nextIndex,
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeInOutCubic,
            );
          }, label: Text("Next"),
          icon: Icon(Icons.arrow_downward_rounded),),
        ],
      ),
      body: Stack(
        children: [
          // The magic: vertical, snapping full-screen pages
          PageView(
            controller: _pageCtrl,
            scrollDirection: Axis.vertical,
            physics: const NeverScrollableScrollPhysics(),
            onPageChanged: (i) => setState(() => _index = i),
            children: _pages,
          ),

          // Side dots / quick nav (optional)
          Positioned(
            right: 16,
            top: 0,
            bottom: 0,
            child: IgnorePointer(
              ignoring: false,
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.20),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: List.generate(_pages.length, (i) {
                      final selected = i == _index;
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: InkWell(
                          onTap: () => _go(i),
                          borderRadius: BorderRadius.circular(99),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            width: selected ? 14 : 10,
                            height: selected ? 14 : 10,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: selected
                                  ? const Color(0xFFFFD700)
                                  : Colors.white.withOpacity(0.6),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
