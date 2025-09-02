import 'package:flutter/material.dart';

class EducationPage extends StatelessWidget {
  const EducationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = _demoEducation;

    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
            itemCount: items.length + 1, // +1 for cert row at the end
            separatorBuilder: (_, __) => const SizedBox(height: 22),
            itemBuilder: (context, i) =>
                _EducationTile(item: items[i], index: i),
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
  final String summary;
  final List<String> bullets;
  final String? score;

  const _EducationItem({
    required this.degree,
    required this.school,
    required this.period,
    required this.location,
    required this.summary,
    required this.bullets,
    this.score,
  });
}

const _demoEducation = <_EducationItem>[
  _EducationItem(
    degree: 'MCA ( Master of Computer Applications )',
    school: 'Amity University',
    period: '2022 – 2024',
    location: 'Noida, India',
    summary: '',
    bullets: [
      'Final-year capstone: cross-platform productivity app with offline sync.',
    ],
    score: 'GPA 6.71 / 10',
  ),
  _EducationItem(
    degree: 'BCA ( Bachelor of Computer Applications )',
    school: 'University of Kerala',
    period: '2019 – 2022',
    location: 'Trivandrum, India',
    summary: '',
    bullets: [
      'Built a food-delivery and ordering cross platform app as a project.',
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
      begin: Offset(widget.index.isEven ? -0.1 : 0.1, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));

    final bg = theme.colorScheme.surfaceVariant.withOpacity(0.08);
    final border = theme.colorScheme.outline.withOpacity(0.10);

    // Build the two panels WITHOUT Expanded first
    Widget leftPanel() => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Degree + score pill
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                item.degree,
                style: theme.textTheme.headlineMedium?.copyWith(fontSize: 20),
              ),
            ),
            if (item.score != null)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFD700).withOpacity(0.12),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: const Color(0xFFFFD700).withOpacity(0.4),
                  ),
                ),
                child: Text(
                  item.score!,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: const Color(0xFFFFD700),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          '${item.school} • ${item.location}',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: const Color(0xFFFFD700),
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        Text(item.period, style: theme.textTheme.bodyMedium),
        const SizedBox(height: 12),
        Text(item.summary, style: theme.textTheme.bodyMedium),
        const SizedBox(height: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: item.bullets
              .map(
                (b) => Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        '• ',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFFFD700),
                        ),
                      ),
                      Expanded(
                        child: Text(b, style: theme.textTheme.bodyMedium),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );

    Widget rightPanel() => _BadgeCard(
      icon: Icons.school_rounded,
      title: 'Coursework',
      lines: const [
        'Data Structures & Algorithms',
        'Operating Systems',
        'Database Systems',
        'Computer Networks',
        'Mobile App Development',
      ],
    );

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
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: border),
              ),
              child: LayoutBuilder(
                builder: (context, c) {
                  final isWide = c.maxWidth > 640;

                  // ✅ Use Expanded ONLY in the wide Row layout.
                  if (isWide) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 6, child: leftPanel()),
                        const SizedBox(width: 20),
                        Expanded(flex: 4, child: rightPanel()),
                      ],
                    );
                  }

                  // ✅ On narrow layout, NO Expanded inside Column.
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      leftPanel(),
                      const SizedBox(height: 16),
                      rightPanel(),
                    ],
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}

class _BadgeCard extends StatelessWidget {
  const _BadgeCard({
    required this.icon,
    required this.title,
    required this.lines,
  });

  final IconData icon;
  final String title;
  final List<String> lines;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bg = theme.colorScheme.surfaceVariant.withOpacity(0.06);
    final border = theme.colorScheme.outline.withOpacity(0.10);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: const Color(0xFFFFD700)),
              const SizedBox(width: 8),
              Text(
                title,
                style: theme.textTheme.headlineMedium?.copyWith(fontSize: 18),
              ),
            ],
          ),
          const SizedBox(height: 10),
          for (final l in lines)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '– ',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFFFD700),
                    ),
                  ),
                  Expanded(child: Text(l, style: theme.textTheme.bodyMedium)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _CertificationsRow extends StatelessWidget {
  const _CertificationsRow();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bg = theme.colorScheme.surfaceVariant.withOpacity(0.06);
    final border = theme.colorScheme.outline.withOpacity(0.10);

    // Use a list of maps instead of records
    final certs = const [
      {'title': 'Flutter Professional', 'issuer': 'Google / Udacity'},
      {'title': 'Dart Fundamentals', 'issuer': 'Udemy'},
      {'title': 'Clean Architecture', 'issuer': 'CodeLabs'},
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.workspace_premium_rounded,
                color: Color(0xFFFFD700),
              ),
              const SizedBox(width: 8),
              Text(
                'Certifications',
                style: theme.textTheme.headlineMedium?.copyWith(fontSize: 18),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: certs
                .map(
                  (c) => Chip(
                    label: Text('${c['title']} • ${c['issuer']}'),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 2,
                    ),
                    backgroundColor: theme.colorScheme.surfaceVariant
                        .withOpacity(0.08),
                    shape: StadiumBorder(side: BorderSide(color: border)),
                    labelStyle: theme.textTheme.bodyMedium,
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
