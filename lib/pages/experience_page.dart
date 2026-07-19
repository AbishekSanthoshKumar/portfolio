import 'package:flutter/material.dart';

class ExperiencePage extends StatelessWidget {
  final ScrollController? scrollController;
  const ExperiencePage({super.key, this.scrollController});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: ListView.builder(
            controller: scrollController,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
            itemCount: _experiences.length,
            itemBuilder: (context, i) => _ExperienceCard(
              exp: _experiences[i],
              isLast: i == _experiences.length - 1,
            ),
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

const _experiences = [
  _Experience(
    role: 'Software Engineer',
    company: 'Echno Technologies',
    period: 'Sep 2022 – Present',
    description: 'Owned architecture and delivery of distributed systems and production applications serving 75,000+ retailers.',
    highlights: [
      'Owned architecture and delivery of four production applications across backend (Node.js, PostgreSQL, AWS) and mobile (Flutter).',
      'Designed and scaled REST APIs for Selorce automation platform — led infrastructure improvements on EC2, Lambda, and API Gateway that reduced latency and improved resilience.',
      'Built advAIsor, an agentic RAG chatbot using local LLMs with Zendesk, HubSpot, and Pipedrive integrations via OAuth.',
      'Developed a YOLO-based OCR pipeline for food-testing labs that detects nutrition tables and handwritten text, removing manual data bottlenecks.',
      'Led architecture/code reviews and drove adoption of engineering standards to make release cycles more predictable.',
    ],
  ),
  _Experience(
    role: 'Mobile Developer Intern',
    company: 'Echno Technologies',
    period: 'Jun 2022 – Aug 2022',
    description: 'Shipped production-ready features for a live B2B trading platform within the first sprint.',
    highlights: [
      'Delivered trader and delivery-partner interfaces for Vitaran Live, used by FMCG wholesalers.',
      'Integrated Google Maps for real-time tracking, reducing navigation-related support queries.',
      'Mastered GitHub workflows and structured code reviews while pairing with senior engineers.',
    ],
  ),
];

class _ExperienceCard extends StatelessWidget {
  const _ExperienceCard({required this.exp, required this.isLast});
  final _Experience exp;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFD700),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFFD700).withOpacity(0.4),
                      blurRadius: 12,
                    ),
                  ],
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    color: Colors.white.withOpacity(0.1),
                    margin: const EdgeInsets.symmetric(vertical: 8),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 32),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 48),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    exp.role,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Text(
                        exp.company,
                        style: const TextStyle(
                          color: Color(0xFFFFD700),
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text('•', style: TextStyle(color: Colors.white24)),
                      const SizedBox(width: 8),
                      Text(
                        exp.period,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.5),
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    exp.description,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 24),
                  ...exp.highlights.map((h) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(top: 6),
                          child: Icon(
                            Icons.arrow_right_alt_rounded,
                            size: 18,
                            color: Color(0xFFFFD700),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            h,
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.white.withOpacity(0.8),
                              height: 1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
