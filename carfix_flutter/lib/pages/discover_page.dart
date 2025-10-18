import 'package:flutter/material.dart';

class DiscoverPage extends StatefulWidget {
  const DiscoverPage({super.key});

  @override
  State<DiscoverPage> createState() => _DiscoverPageState();
}

class _DiscoverPageState extends State<DiscoverPage> {
  final PageController _controller = PageController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = List.generate(5, (i) => i);
    return Stack(
      children: [
        PageView.builder(
          controller: _controller,
          scrollDirection: Axis.vertical,
          itemCount: items.length,
          itemBuilder: (_, index) => _ReelCard(index: index),
        ),
        Positioned(
          top: MediaQuery.of(context).padding.top + 8,
          right: 16,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('اكتشف', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text('فيديوهات تعليمية قصيرة', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white70)),
            ],
          ),
        ),
      ],
    );
  }
}

class _ReelCard extends StatelessWidget {
  final int index;
  const _ReelCard({required this.index});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    return Stack(
      fit: StackFit.expand,
      children: [
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [color.primary.withOpacity(0.25), color.secondary.withOpacity(0.25)],
            ),
          ),
        ),
        Align(
          alignment: Alignment.center,
          child: Container(
            width: 92,
            height: 92,
            decoration: const BoxDecoration(color: Colors.orange, shape: BoxShape.circle),
            child: const Icon(Icons.play_arrow, size: 56, color: Colors.white),
          ),
        ),
        Positioned(
          right: 12,
          bottom: 120,
          child: Column(
            children: [
              IconButton(onPressed: () {}, icon: const Icon(Icons.favorite_border)),
              const Text('3,400'),
              const SizedBox(height: 16),
              IconButton(onPressed: () {}, icon: const Icon(Icons.mode_comment_outlined)),
              const Text('1,020'),
              const SizedBox(height: 16),
              IconButton(onPressed: () {}, icon: const Icon(Icons.share_outlined)),
            ],
          ),
        ),
        Positioned(
          left: 16,
          bottom: 32,
          right: 16,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const CircleAvatar(radius: 16, backgroundColor: Colors.black54),
                  const SizedBox(width: 8),
                  Text('أحمد الميكانيكي', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(width: 8),
                  Chip(label: const Text('صيانة'), backgroundColor: color.primaryContainer.withOpacity(0.9)),
                ],
              ),
              const SizedBox(height: 8),
              Text('كيفية تغيير زيت المحرك بنفسك', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              Text('شرح مبسط لطريقة تغيير زيت المحرك في المنزل', style: Theme.of(context).textTheme.bodyMedium),
            ],
          ),
        )
      ],
    );
  }
}
