import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class SkillsPage extends StatefulWidget {
  const SkillsPage({super.key});

  @override
  State<SkillsPage> createState() => _SkillsPageState();
}

class _SkillsPageState extends State<SkillsPage>
    with SingleTickerProviderStateMixin {
  String _activeFilter = 'All';
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final allSkills = _skills;
    final visible = _activeFilter == 'All'
        ? allSkills
        : allSkills.where((s) => s.category == _activeFilter).toList();

    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Filters(
                  active: _activeFilter,
                  onChanged: (v) {
                    setState(() {
                      _activeFilter = v;
                      _ctrl.forward(from: 0); // re-animate bars on filter switch
                    });
                  },
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, c) {
                      final maxW = c.maxWidth;
                      final cols = maxW >= 1000
                          ? 2
                          : maxW >= 640
                          ? 1
                          : 1;
                      final colW = (maxW - (cols == 2 ? 16 : 0)) / cols;

                      final groups = _groupByCategory(visible);

                      return SingleChildScrollView(
                        child: Wrap(
                          spacing: 16,
                          runSpacing: 16,
                          children: groups.entries
                              .map(
                                (e) => SizedBox(
                              width: colW,
                              child: _SkillGroup(
                                title: e.key,
                                skills: e.value,
                                controller: _ctrl,
                              ),
                            ),
                          )
                              .toList(),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Skill {
  final String name;
  final int percent; // 0..100
  final String category; // e.g., "Core", "Architecture", "Tooling"

  const _Skill(this.name, this.percent, this.category);
}

const _skills = <_Skill>[
  _Skill('Flutter', 92, 'Core'),
  _Skill('NodeJS', 90, 'Core'),
  _Skill('AWS', 88, 'Core'),
  _Skill('PostgreSQL', 86, 'Core'),
  _Skill('State Management', 84, 'Architecture'),
  _Skill('Clean Architecture', 82, 'Architecture'),
  _Skill('Testing (Unit/Widget)', 76, 'Architecture'),
  _Skill('Firebase', 80, 'Platform'),
  _Skill('REST', 78, 'Platform'),
  _Skill('CI/CD', 70, 'Tooling'),
  _Skill('Git', 85, 'Tooling'),
  _Skill('Performance Tuning', 79, 'Core'),
];

Map<String, List<_Skill>> _groupByCategory(List<_Skill> list) {
  final map = <String, List<_Skill>>{};
  for (final s in list) {
    map.putIfAbsent(s.category, () => []).add(s);
  }
  final entries = map.entries.toList()
    ..sort((a, b) => a.key.compareTo(b.key));
  return {for (final e in entries) e.key: e.value};
}

class _Filters extends StatelessWidget {
  const _Filters({required this.active, required this.onChanged});

  final String active;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final options = const ['All', 'Core', 'Architecture', 'Platform', 'Tooling'];
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: options
          .map((o) => _FilterChip(
        label: o,
        selected: active == o,
        onTap: () => onChanged(o),
      ))
          .toList(),
    );
  }
}

class _FilterChip extends StatefulWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  State<_FilterChip> createState() => _FilterChipState();
}

class _FilterChipState extends State<_FilterChip> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final selected = widget.selected;
    final bgBase =
    Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.08);
    final border =
    Theme.of(context).colorScheme.outline.withOpacity(0.12);

    final bg = selected
        ? const Color(0xFFFFD700).withOpacity(0.18)
        : _hover
        ? bgBase.withOpacity(0.14)
        : bgBase;

    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      cursor: kIsWeb ? SystemMouseCursors.click : MouseCursor.defer,
      child: InkWell(
        onTap: widget.onTap,
        borderRadius: BorderRadius.circular(28),
        child: Ink(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: border),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (selected) ...[
                const Icon(Icons.check_rounded, size: 16, color: Color(0xFFFFD700)),
                const SizedBox(width: 6),
              ],
              Text(
                widget.label,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SkillGroup extends StatelessWidget {
  const _SkillGroup({
    required this.title,
    required this.skills,
    required this.controller,
  });

  final String title;
  final List<_Skill> skills;
  final AnimationController controller;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bg = theme.colorScheme.surfaceVariant.withOpacity(0.06);
    final border = theme.colorScheme.outline.withOpacity(0.10);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            const Icon(Icons.star_rounded, color: Color(0xFFFFD700)),
            const SizedBox(width: 8),
            Text(
              title,
              style: theme.textTheme.headlineMedium?.copyWith(fontSize: 20),
            ),
          ]),
          const SizedBox(height: 14),
          ...skills.indexed.map(
                (e) => _SkillBar(
              name: e.$2.name,
              percent: e.$2.percent,
              // stagger each bar by its index for a cascade effect
              delay: Duration(milliseconds: 50 * e.$1),
              controller: controller,
            ),
          ),
        ],
      ),
    );
  }
}

class _SkillBar extends StatelessWidget {
  const _SkillBar({
    required this.name,
    required this.percent,
    required this.delay,
    required this.controller,
  });

  final String name;
  final int percent;
  final Duration delay;
  final AnimationController controller;

  @override
  Widget build(BuildContext context) {
    final curved = CurvedAnimation(parent: controller, curve: Interval(
      delay.inMilliseconds / 800.0,
      1.0,
      curve: Curves.easeOutCubic,
    ));

    return AnimatedBuilder(
      animation: curved,
      builder: (context, _) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Label row
              Row(
                children: [
                  Expanded(
                    child: Text(
                      name,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Text('$percent% ', style: Theme.of(context).textTheme.bodyMedium),
                ],
              ),
              const SizedBox(height: 6),
              // Progress track
              LayoutBuilder(
                builder: (context, c) {
                  final w = c.maxWidth;
                  final value = (percent / 100.0) * curved.value;
                  return Stack(
                    children: [
                      Container(
                        height: 10,
                        width: w,
                        decoration: BoxDecoration(
                          color: Theme.of(context)
                              .colorScheme
                              .surfaceVariant
                              .withOpacity(0.12),
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeOut,
                        height: 10,
                        width: w * value.clamp(0.0, 1.0),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFD700),
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
