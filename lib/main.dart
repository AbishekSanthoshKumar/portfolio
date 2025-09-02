import 'package:flutter/material.dart';
import 'package:my_portfolio/pages/hero.page.dart';
import 'package:my_portfolio/scroll_shell.dart';

// Pages
import 'pages/name_animation_page.dart';
import 'pages/about_page.dart';
import 'pages/projects_page.dart';
import 'pages/experience_page.dart';
import 'pages/education_page.dart';
import 'pages/skills_page.dart';
import 'pages/contact_page.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Abishek • Flutter Portfolio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFFFD700)),
        scaffoldBackgroundColor: const Color(0xFF121212),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF121212),
          foregroundColor: Colors.white,
        ),
        useMaterial3: true,
        textTheme: const TextTheme(
          headlineMedium: TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 32,
            fontWeight: FontWeight.w700,
            color: Color(0xFFFAFAFA),
          ),
          bodyMedium: TextStyle(
            fontFamily: 'Inter',
            fontSize: 16,
            color: Color(0xFFB0B0B0),
          ),
        ),
      ),
      home: ScrollShell(),
    );
  }
}

class _Shell extends StatefulWidget {
  const _Shell({super.key});

  @override
  State<_Shell> createState() => _ShellState();
}

class _ShellState extends State<_Shell> {
  int _index = 0;

  // Keep labels/icons/pages aligned by index.
  static const _labels = <String>[
    'Hero',
    'Name Scroll',
    'About',
    'Projects',
    'Experience',
    'Education',
    'Skills',
    'Contact',
  ];

  static const _icons = <IconData>[
    Icons.home_rounded,
    Icons.animation_rounded,
    Icons.person_rounded,
    Icons.apps_rounded,
    Icons.work_history_rounded,
    Icons.school_rounded,
    Icons.star_rounded,
    Icons.email_rounded,
  ];

  final _pages = const <Widget>[
    HeroPage(),
    NameAnimationPage(),
    AboutPage(),
    ProjectsPage(),
    ExperiencePage(),
    EducationPage(),
    SkillsPage(),
    ContactPage(),
  ];

  void _go(int i) => setState(() => _index = i);

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 1050;

    final drawer = NavigationDrawer(
      backgroundColor: Colors.black,
      selectedIndex: _index,
      onDestinationSelected: _go,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(28, 18, 16, 8),
          child: Text(
            'Abishek • Portfolio',
            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18),
          ),
        ),
        const Divider(),
        for (var i = 0; i < _labels.length; i++)
          NavigationDrawerDestination(
            icon: Icon(_icons[i]),
            label: Text(_labels[i]),
          ),
        const SizedBox(height: 8),
      ],
    );

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF121212).withOpacity(0.7),
        title: Text(
          _labels[_index],
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        leading: isWide
            ? null
            : Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu_rounded),
            onPressed: () => Scaffold.of(context).openDrawer(),
            tooltip: 'Menu',
          ),
        ),
      ),
      drawer: isWide ? null : Drawer(child: SafeArea(child: drawer)),
      body: Row(
        children: [
          if (isWide) SizedBox(width: 280, child: SafeArea(child: drawer)),
          Expanded(
            child: SafeArea(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                switchInCurve: Curves.easeOut,
                switchOutCurve: Curves.easeIn,
                child: _pages[_index],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
