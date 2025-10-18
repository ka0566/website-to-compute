import 'package:flutter/material.dart';

class CommunityPage extends StatelessWidget {
  const CommunityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('المجتمع', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        Text('شارك خبراتك واستفد من الآخرين', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white70)),
        const SizedBox(height: 12),
        _composer(context),
        const SizedBox(height: 12),
        ...List.generate(3, (i) => const _PostCard()),
      ],
    );
  }

  Widget _composer(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            const CircleAvatar(radius: 20),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'شارك تجربتك أو اطرح سؤالاً...',
                  border: InputBorder.none,
                ),
              ),
            ),
            CircleAvatar(
              backgroundColor: color.secondary,
              child: const Icon(Icons.send, color: Colors.white),
            )
          ],
        ),
      ),
    );
  }
}

class _PostCard extends StatelessWidget {
  const _PostCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(radius: 18),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('عبدالله السعيد', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                      Text('منذ ساعتين', style: Theme.of(context).textTheme.bodySmall),
                    ],
                  ),
                ),
                Chip(label: const Text('نصائح'), backgroundColor: Theme.of(context).colorScheme.primaryContainer.withOpacity(0.9)),
              ],
            ),
            const SizedBox(height: 10),
            const Text('نصيحة اليوم: تأكد من فحص ضغط الإطارات كل أسبوعين...'),
            const SizedBox(height: 8),
            Row(
              children: [
                IconButton(onPressed: () {}, icon: const Icon(Icons.favorite_border)),
                const Text('234'),
                const SizedBox(width: 8),
                IconButton(onPressed: () {}, icon: const Icon(Icons.mode_comment_outlined)),
                const Text('45'),
                const Spacer(),
                IconButton(onPressed: () {}, icon: const Icon(Icons.share_outlined)),
              ],
            )
          ],
        ),
      ),
    );
  }
}
