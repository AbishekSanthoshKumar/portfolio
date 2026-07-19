import 'package:flutter/material.dart';

class EducationPage extends StatelessWidget {
  final ScrollController? scrollController;
  const EducationPage({super.key, this.scrollController});

  @override
  Widget build(BuildContext context) {
    final items = _demoEducation;

    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: ListView(
            controller: scrollController,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
            children: [
              ...items.asMap().entries.map((e) => Padding(
                padding: const EdgeInsets.only(bottom: 24),
                child: _EducationTile(item: e.value, index: e.key),
              )),
              const _CertificationsRow(),
            ],
          ),
        ),
      ),
    );
  }
}

class _EducationItem {
  final String degree;
  final String school;
  final String period;
  final String location;
  final List<String> bullets;
  final String? score;

  const _EducationItem({
    required this.degree,
    required this.school,
    required this.period,
    required this.location,
    required this.bullets,
    this.score,
  });
}

const _demoEducation = <_EducationItem>[
  _EducationItem(
    degree: 'MCA (Master of Computer Applications)',
    school: 'Amity University',
    period: '2022 – 2024',
    location: 'Noida, India',
    bullets: [
      'Specialized in Cloud Computing and Advanced Database Systems.',
      'Developed a high-performance productivity app featuring offline-first synchronization as a capstone project.',
    ],
    score: 'GPA 6.71 / 10',
  ),
  _EducationItem(
    degree: 'BCA (Bachelor of Computer Applications)',
    school: 'University of Kerala',
    period: '2019 – 2022',
    location: 'Trivandrum, India',
    bullets: [
      'Focused on Software Engineering principles and Data Structures.',
      'Ranked in top 10% of the class for Application Development.',
    ],
    score: 'GPA 7.74 / 10',
  ),
];

class _EducationTile extends StatefulWidget {
  const _EducationTile({required this.item, required this.index});

  final _EducationItem item;
  final int index;

  @override
  State<_EducationTile> createState() => _EducationTileState();
}

class _EducationTileState extends State<_EducationTile>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    )..forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final item = widget.item;

    final fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    final slide = Tween<Offset>(
      begin: Offset(widget.index.isEven ? -0.05 : 0.05, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));

    final bg = Colors.white.withOpacity(0.02);
    final border = Colors.white.withOpacity(0.08);

    return AnimatedBuilder(
      animation: _ctrl,
      builder: (context, _) {
        return Opacity(
          opacity: fade.value,
          child: Transform.translate(
            offset: slide.value * 50,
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
                          item.degree,
                          style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                        ),
                      ),
                      if (item.score != null)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFD700).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: const Color(0xFFFFD700).withOpacity(0.3)),
                          ),
                          child: Text(
                            item.score!,
                            style: const TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold, fontSize: 12),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${item.school} • ${item.location}',
                    style: const TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.w600),
                  ),
                  Text(item.period, style: theme.textTheme.bodySmall),
                  const SizedBox(height: 16),
                  _Bullets(bullets: item.bullets),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _Bullets extends StatelessWidget {
  const _Bullets({required this.bullets});
  final List<String> bullets;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: bullets.map((b) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.only(top: 6),
              child: Icon(Icons.circle, size: 6, color: Color(0xFFFFD700)),
            ),
            const SizedBox(width: 12),
            Expanded(child: Text(b, style: Theme.of(context).textTheme.bodyMedium)),
          ],
        ),
      )).toList(),
    );
  }
}

class _CertificationsRow extends StatelessWidget {
  const _CertificationsRow();

  @override
  Widget build(BuildContext context) {
    final certs = [
      {'title': 'Flutter Professional', 'issuer': 'Google / Udacity'},
      {'title': 'Dart & Animations Masterclass', 'issuer': 'Udemy'},
      {'title': 'Clean Architecture in Flutter', 'issuer': 'ResoCoder'},
      {'title': 'AWS Certified Cloud Practitioner', 'issuer': 'Amazon'},
    ];

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.01),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.workspace_premium, color: Color(0xFFFFD700)),
              SizedBox(width: 12),
              Text('Professional Certifications', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: certs.map((c) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFFFD700).withOpacity(0.05),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: const Color(0xFFFFD700).withOpacity(0.2)),
              ),
              child: Text('${c['title']} • ${c['issuer']}', style: const TextStyle(fontSize: 13)),
            )).toList(),
          ),
        ],
      ),
    );
  }
}
