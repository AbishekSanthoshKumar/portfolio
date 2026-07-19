import 'package:flutter/material.dart';

class SkillsPage extends StatefulWidget {
  final ScrollController? scrollController;
  const SkillsPage({super.key, this.scrollController});

  @override
  State<SkillsPage> createState() => _SkillsPageState();
}

class _SkillsPageState extends State<SkillsPage> with SingleTickerProviderStateMixin {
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
    final visibleSkills = _activeFilter == 'All'
        ? _skills
        : _skills.where((s) => s.category == _activeFilter).toList();

    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Filters(
                  active: _activeFilter,
                  onChanged: (v) {
                    setState(() {
                      _activeFilter = v;
                      _ctrl.forward(from: 0);
                    });
                  },
                ),
                const SizedBox(height: 32),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, c) {
                      final cols = c.maxWidth > 800 ? 2 : 1;
                      return SingleChildScrollView(
                        controller: widget.scrollController,
                        child: Wrap(
                          spacing: 24,
                          runSpacing: 24,
                          children: _groupByCategory(visibleSkills).entries.map((e) => SizedBox(
                            width: cols == 2 ? (c.maxWidth - 24) / 2 : c.maxWidth,
                            child: _SkillGroup(title: e.key, skills: e.value, controller: _ctrl),
                          )).toList(),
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
  final int percent;
  final String category;
  const _Skill(this.name, this.percent, this.category);
}

const _skills = [
  _Skill('Flutter / Dart', 95, 'Development'),
  _Skill('Material 3 / Adaptive UI', 95, 'Development'),
  _Skill('Node.js / Express', 88, 'Backend'),
  _Skill('Flask / Python', 82, 'Backend'),
  _Skill('AWS (Lambda/S3/EC2)', 86, 'Cloud'),
  _Skill('PostgreSQL / MongoDB', 85, 'Database'),
  _Skill('Clean Architecture', 92, 'Design Patterns'),
  _Skill('BLoC / Provider / Riverpod', 92, 'Design Patterns'),
  _Skill('Unit / Widget / Integration Testing', 84, 'Quality Assurance'),
  _Skill('CI/CD (GitHub Actions / Fastlane)', 82, 'Tools'),
  _Skill('Git / GitHub', 90, 'Tools'),
  _Skill('Firebase (Auth/Firestore/Cloud Messaging)', 88, 'Cloud'),
  _Skill('REST / GraphQL / WebSockets', 90, 'Development'),
];

Map<String, List<_Skill>> _groupByCategory(List<_Skill> list) {
  final map = <String, List<_Skill>>{};
  for (var s in list) {
    (map[s.category] ??= []).add(s);
  }
  return map;
}

class _Filters extends StatelessWidget {
  const _Filters({required this.active, required this.onChanged});
  final String active;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final options = ['All', 'Development', 'Backend', 'Cloud', 'Design Patterns', 'Quality Assurance', 'Tools'];
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: options.map((o) => ChoiceChip(
        label: Text(o),
        selected: active == o,
        onSelected: (v) => onChanged(o),
        selectedColor: const Color(0xFFFFD700).withOpacity(0.2),
        labelStyle: TextStyle(
          color: active == o ? const Color(0xFFFFD700) : Colors.white70,
          fontWeight: active == o ? FontWeight.bold : FontWeight.normal,
        ),
        backgroundColor: Colors.white.withOpacity(0.05),
        shape: StadiumBorder(side: BorderSide(color: active == o ? const Color(0xFFFFD700) : Colors.white10)),
      )).toList(),
    );
  }
}

class _SkillGroup extends StatelessWidget {
  const _SkillGroup({required this.title, required this.skills, required this.controller});
  final String title;
  final List<_Skill> skills;
  final AnimationController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.02),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title, 
            style: const TextStyle(
              fontSize: 18, 
              fontWeight: FontWeight.bold, 
              color: Color(0xFFFFD700),
              letterSpacing: 0.5,
            )
          ),
          const SizedBox(height: 24),
          ...skills.map((s) => _SkillBar(name: s.name, percent: s.percent, controller: controller)),
        ],
      ),
    );
  }
}

class _SkillBar extends StatelessWidget {
  const _SkillBar({required this.name, required this.percent, required this.controller});
  final String name;
  final int percent;
  final AnimationController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(name, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14)),
              Text('$percent%', style: const TextStyle(color: Colors.white54, fontSize: 12, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 10),
          AnimatedBuilder(
            animation: controller,
            builder: (context, _) => LinearProgressIndicator(
              value: (percent / 100) * controller.value,
              backgroundColor: Colors.white10,
              color: const Color(0xFFFFD700),
              minHeight: 6,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
        ],
      ),
    );
  }
}
