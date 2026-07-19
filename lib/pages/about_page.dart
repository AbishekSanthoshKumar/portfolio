import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutPage extends StatefulWidget {
  final ScrollController? scrollController;
  const AboutPage({super.key, this.scrollController});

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
    final w = MediaQuery.sizeOf(context).width;
    final isWide = w >= 900;

    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: SingleChildScrollView(
            controller: widget.scrollController,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: isWide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 4, child: _LeftPanel(controller: _leftCtrl)),
                      const SizedBox(width: 48),
                      Expanded(flex: 6, child: _RightPanel(controller: _rightCtrl)),
                    ],
                  )
                : Column(
                    children: [
                      _LeftPanel(controller: _leftCtrl),
                      const SizedBox(height: 32),
                      _RightPanel(controller: _rightCtrl),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class _LeftPanel extends StatelessWidget {
  const _LeftPanel({required this.controller});
  final AnimationController controller;

  @override
  Widget build(BuildContext context) {
    final slide = Tween<Offset>(begin: const Offset(-0.05, 0), end: Offset.zero)
        .animate(CurvedAnimation(parent: controller, curve: Curves.easeOutCubic));
    final fade = CurvedAnimation(parent: controller, curve: Curves.easeOut);

    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return Opacity(
          opacity: fade.value,
          child: Transform.translate(
            offset: slide.value * 100,
            child: Container(
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.02),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: Colors.white10),
              ),
              child: Column(
                children: [
                  Container(
                    width: 180,
                    height: 180,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0xFFFFD700), width: 2),
                      image: const DecorationImage(
                        image: AssetImage("assets/profile.png"),
                        fit: BoxFit.cover,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFFFD700).withOpacity(0.15),
                          blurRadius: 30,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Abishek Santhosh Kumar',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Software Engineer • Backend • AI • Distributed Systems',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFFFFD700),
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 32),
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

  Future<void> _launch(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) await launchUrl(uri);
  }

  @override
  Widget build(BuildContext context) {
    final items = [
      (Icons.location_on_rounded, 'Bengaluru, India', null),
      (Icons.email_rounded, 'abhisheksanthosh77@gmail.com', 'mailto:abhisheksanthosh77@gmail.com'),
      (Icons.business_center_rounded, 'LinkedIn Profile', 'https://linkedin.com/in/abishek-santhosh-kumar-9a87581b2/'),
      (Icons.terminal_rounded, 'GitHub Profile', 'https://github.com/AbishekSanthoshKumar'),
    ];

    return Column(
      children: items.map((item) => Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: InkWell(
          onTap: item.$3 != null ? () => _launch(item.$3!) : null,
          borderRadius: BorderRadius.circular(8),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFD700).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(item.$1, size: 18, color: const Color(0xFFFFD700)),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  item.$2,
                  style: const TextStyle(fontSize: 14, color: Colors.white70),
                ),
              ),
            ],
          ),
        ),
      )).toList(),
    );
  }
}

class _RightPanel extends StatelessWidget {
  const _RightPanel({required this.controller});
  final AnimationController controller;

  @override
  Widget build(BuildContext context) {
    final slide = Tween<Offset>(begin: const Offset(0.05, 0), end: Offset.zero)
        .animate(CurvedAnimation(parent: controller, curve: Curves.easeOutCubic));
    final fade = CurvedAnimation(parent: controller, curve: Curves.easeOut);

    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return Opacity(
          opacity: fade.value,
          child: Transform.translate(
            offset: slide.value * 100,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Professional Summary', style: Theme.of(context).textTheme.headlineMedium),
                const SizedBox(height: 20),
                const Text(
                  "Backend-focused Software Engineer with 4 years of experience designing and shipping distributed systems, REST APIs, and AI-powered platforms using Node.js, PostgreSQL, and AWS. "
                  "Owned end-to-end delivery of production systems serving 75,000+ retailers. Comfortable with ambiguity and actively building in Go.",
                  style: TextStyle(fontSize: 17, height: 1.7, color: Colors.white),
                ),
                const SizedBox(height: 40),
                const _HighlightsRow(),
                const SizedBox(height: 40),
                Text('Core Expertise', style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 20),
                const _SkillWrap(
                  skills: [
                    'Node.js', 'Go (Learning)', 'PostgreSQL', 'Distributed Systems', 
                    'AWS (EC2, Lambda, API Gateway, S3, Route53)', 'REST APIs',
                    'RAG Pipelines', 'LLMs', 'Vector Search (Milvus)', 'Docker', 'CI/CD', 
                    'Flutter (Mobile Side)'
                  ],
                ),
                const SizedBox(height: 40),
                Text('Languages', style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 20),
                const _SkillWrap(
                  skills: [
                    'English (C2)', 'German (A1)', 'Spanish (A1)'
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
  const _HighlightsRow();
  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 20,
      runSpacing: 20,
      children: const [
        _MetricCard(label: 'Production Systems', value: '4 Owned'),
        _MetricCard(label: 'Retailers Supported', value: '75k+'),
        _MetricCard(label: 'Experience', value: '4 Yrs'),
      ],
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFD700).withOpacity(0.03),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFFFD700).withOpacity(0.1)),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Color(0xFFFFD700),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 13, color: Colors.white60),
          ),
        ],
      ),
    );
  }
}

class _SkillWrap extends StatelessWidget {
  const _SkillWrap({required this.skills});
  final List<String> skills;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: skills.map((s) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: Colors.white10),
        ),
        child: Text(
          s,
          style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500),
        ),
      )).toList(),
    );
  }
}
