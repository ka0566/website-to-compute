import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: _SectionHeader(title: 'المشاكل الشائعة', subtitle: 'الأكثر بحثاً هذا الأسبوع'),
          ),
        ),
        SliverList.builder(
          itemBuilder: (context, index) => const _IssueCard(),
          itemCount: 4,
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 120)),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  const _SectionHeader({required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
        if (subtitle != null)
          Padding(
            padding: const EdgeInsets.only(top: 4.0),
            child: Text(subtitle!, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white70)),
          ),
      ],
    );
  }
}

class _IssueCard extends StatelessWidget {
  const _IssueCard();

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Card(
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              height: 160,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [color.primary.withOpacity(0.3), color.secondary.withOpacity(0.2)]),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: color.primaryContainer.withOpacity(0.8),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text('المحرك', style: TextStyle(color: color.onPrimaryContainer)),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(color: Colors.red.shade600, borderRadius: BorderRadius.circular(10)),
                        child: const Text('عاجل'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text('دخان أبيض من العادم', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text(
                    'ظهور دخان أبيض كثيف من العادم عند التشغيل الصباحي',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(Icons.remove_red_eye_outlined, size: 18, color: color.primary),
                      const SizedBox(width: 6),
                      const Text('1520'),
                      const SizedBox(width: 16),
                      Icon(Icons.handyman_outlined, size: 18, color: color.primary),
                      const SizedBox(width: 6),
                      const Text('12 حل'),
                      const Spacer(),
                      IconButton(onPressed: () {}, icon: const Icon(Icons.favorite_border)),
                      IconButton(onPressed: () {}, icon: const Icon(Icons.mode_comment_outlined)),
                      IconButton(onPressed: () {}, icon: const Icon(Icons.share_outlined)),
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
