import 'package:flutter/material.dart';

class DiagnosePage extends StatefulWidget {
  const DiagnosePage({super.key});

  @override
  State<DiagnosePage> createState() => _DiagnosePageState();
}

class _DiagnosePageState extends State<DiagnosePage> {
  final Set<String> _selected = {};

  @override
  Widget build(BuildContext context) {
    final items = <Map<String, String>>[
      {'title': 'دخان من العادم', 'subtitle': 'أبيض، أسود أو أزرق', 'tag': 'العادم'},
      {'title': 'أصوات غريبة', 'subtitle': 'طقطقة، صفير أو صرير', 'tag': 'المحرك'},
      {'title': 'اهتزاز', 'subtitle': 'في المقود أو الجسم', 'tag': 'الميكانيكا'},
      {'title': 'رائحة وقود', 'subtitle': 'داخل السيارة', 'tag': 'الوقود'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('تشخيص ذكي', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text('اختر الأعراض التي تلاحظها', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white70)),
              const SizedBox(height: 16),
              LinearProgressIndicator(value: (_selected.length / 6).clamp(0, 1).toDouble()),
              const SizedBox(height: 6),
              Text('${_selected.length} من 6 أعراض محددة', style: Theme.of(context).textTheme.labelMedium),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: items.length,
            itemBuilder: (_, i) {
              final data = items[i];
              final isSelected = _selected.contains(data['title']);
              return _SymptomCard(
                title: data['title']!,
                subtitle: data['subtitle']!,
                tag: data['tag']!,
                selected: isSelected,
                onTap: () {
                  setState(() {
                    if (isSelected) {
                      _selected.remove(data['title']);
                    } else {
                      _selected.add(data['title']!);
                    }
                  });
                },
              );
            },
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: FilledButton.icon(
              onPressed: _selected.isEmpty ? null : () => _showResult(context),
              icon: const Icon(Icons.psychology_alt),
              label: const Text('عرض التشخيص'),
            ),
          ),
        )
      ],
    );
  }

  void _showResult(BuildContext context) {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (ctx) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.6,
        builder: (_, controller) => ListView(
          controller: controller,
          padding: const EdgeInsets.all(16),
          children: [
            Text('نتائج مبدئية', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            const Text('استنادًا إلى الأعراض المحددة، هذه بعض الأسباب المحتملة:'),
            const SizedBox(height: 12),
            ..._selected.map((s) => ListTile(
                  leading: const Icon(Icons.warning_amber_rounded, color: Colors.orange),
                  title: Text(s),
                  subtitle: const Text('أسباب محتملة وإجراءات مقترحة'),
                )),
            const SizedBox(height: 12),
            FilledButton.icon(onPressed: () {}, icon: const Icon(Icons.bluetooth), label: const Text('الاتصال بـ OBD-II')),
          ],
        ),
      ),
    );
  }
}

class _SymptomCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String tag;
  final bool selected;
  final VoidCallback onTap;

  const _SymptomCard({
    required this.title,
    required this.subtitle,
    required this.tag,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(16),
        height: 160,
        decoration: BoxDecoration(
          color: selected ? color.primaryContainer.withOpacity(0.35) : Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: selected ? color.primary : Colors.transparent, width: 1.2),
          image: const DecorationImage(
            image: AssetImage('assets/placeholder.jpg'),
            fit: BoxFit.cover,
            opacity: 0.12,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.circular(10)),
              child: Text(tag),
            ),
            const Spacer(),
            Text(title, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}
