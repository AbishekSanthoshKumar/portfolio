import 'package:flutter/material.dart';

class ExperiencePage extends StatelessWidget {
  const ExperiencePage({super.key});

  @override
  Widget build(BuildContext context) {
    final experiences = _demoExperiences;

    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
            itemBuilder: (context, i) {
              final exp = experiences[i];
              return _ExperienceTile(exp: exp, index: i);
            },
            separatorBuilder: (_, __) => const SizedBox(height: 28),
            itemCount: experiences.length,
          ),
        ),
      ),
    );
  }
}

class _Experience {
  final String role;
  final String company;
  final String period;
  final String description;
  final List<String> highlights;

  const _Experience({
    required this.role,
    required this.company,
    required this.period,
    required this.description,
    required this.highlights,
  });
}

const _demoExperiences = <_Experience>[
  _Experience(
    role: 'Software Engineer',
    company: 'Echno Technologies Pvt Ltd',
    period: 'Sep 2022 – Present',
    description:
    'Leading the development team in building scalable apps and AI projects.',
    highlights: [
      'Led the development and deployment of mobile apps using Flutter, successfully deploying to Google Play Store and Apple App Store.',
    'Worked extensively with Node.js and PostgreSQL databases to build scalable backend systems along with AWS services to ensure seamless cloud integration and scaling.',
    'Managed the deployment of server code to production and ensured continuous service availability.',
    'Developed Flask APIs and integrated them with front-end services, streamlining the product pipeline. ',
        'Collaborated on Al related projects, implementing Al models into products to solve specific business challenges.',
    'Took a leadership role in modifying production systems and ensuring they met project and client needs.',

    ],
  ),
  _Experience(
    role: 'Mobile Developer Intern',
    company: 'Echno Technologies Pvt Ltd',
    period: 'Jun 2022 – Aug 2022',
    description:
    'Contributed to cross-platform apps with Flutter and native plugins.',
    highlights: [
      '•Assisted in the development of user interfaces for mobile applications using Flutter, ensuring adherence to Material Design principles.',
  'Worked with object detection projects using yolo-v7 to identify the cards available in e-commerce websites.',
  'Worked on writing server code in AWS Lambda and NodeJS projects with PostgreSQL DB',
    ],
  ),
];

class _ExperienceTile extends StatefulWidget {
  const _ExperienceTile({required this.exp, required this.index});

  final _Experience exp;
  final int index;

  @override
  State<_ExperienceTile> createState() => _ExperienceTileState();
}

class _ExperienceTileState extends State<_ExperienceTile>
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
    final exp = widget.exp;
    final theme = Theme.of(context);

    final fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    final slide = Tween<Offset>(
      begin: Offset(widget.index.isEven ? -0.12 : 0.12, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));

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
                color: theme.colorScheme.surfaceVariant.withOpacity(0.08),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: theme.colorScheme.outline.withOpacity(0.10),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Role + period row
                  Wrap(
                    children: [
                      Expanded(
                        child: Text(
                          exp.role,
                          style: theme.textTheme.headlineMedium
                              ?.copyWith(fontSize: 22),
                        ),
                      ),
                      SizedBox(width: 16,),
                      Text(
                        exp.period,
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    exp.company,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: const Color(0xFFFFD700),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    exp.description,
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: exp.highlights
                        .map(
                          (h) => Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "• ",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFFFFD700)),
                            ),
                            Expanded(
                              child: Text(
                                h,
                                style: theme.textTheme.bodyMedium,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                        .toList(),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
