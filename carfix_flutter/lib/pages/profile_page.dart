import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        _ProfileHeader(),
        SizedBox(height: 16),
        _SettingsList(),
      ],
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader();

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [color.primary.withOpacity(0.6), color.secondary.withOpacity(0.6)],
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const CircleAvatar(radius: 28),
          const SizedBox(height: 8),
          Text('أحمد محمد', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          const Text('ahmed@example.com'),
          const SizedBox(height: 16),
          Row(
            children: const [
              Expanded(child: _StatCard(icon: Icons.directions_car, value: '2', label: 'سيارة')),
              SizedBox(width: 12),
              Expanded(child: _StatCard(icon: Icons.build, value: '3', label: 'صيانة')),
              SizedBox(width: 12),
              Expanded(child: _StatCard(icon: Icons.workspace_premium, value: '12', label: 'إنجاز')),
            ],
          )
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  const _StatCard({required this.icon, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 86,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon),
            const SizedBox(height: 6),
            Text(value, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            Text(label),
          ],
        ),
      ),
    );
  }
}

class _SettingsList extends StatelessWidget {
  const _SettingsList();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8),
        Text('الإعدادات', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        _tile(context, icon: Icons.dark_mode, title: 'المظهر', subtitle: 'الوضع الليلي'),
        _tile(context, icon: Icons.language, title: 'اللغة', subtitle: 'العربية'),
        _tile(context, icon: Icons.notifications_none, title: 'الإشعارات'),
        _tile(context, icon: Icons.query_stats, title: 'الإحصائيات'),
        _tile(context, icon: Icons.settings_outlined, title: 'الإعدادات العامة'),
        _tile(context, icon: Icons.place_outlined, title: 'إضافة ورشتي'),
        const SizedBox(height: 12),
        const Divider(height: 1),
        const SizedBox(height: 12),
        const Text('الدعم'),
        const SizedBox(height: 8),
        const SupportCallTile(phoneNumber: '+966555555555'),
      ],
    );
  }

  Widget _tile(BuildContext context, {required IconData icon, required String title, String? subtitle}) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: subtitle != null ? Text(subtitle) : null,
        trailing: const Icon(Icons.chevron_left),
        onTap: () {},
      ),
    );
  }
}

class SupportCallTile extends StatelessWidget {
  final String phoneNumber;
  const SupportCallTile({super.key, required this.phoneNumber});

  Future<void> _launchDialer(BuildContext context) async {
    final uri = Uri(scheme: 'tel', path: phoneNumber);
    final can = await canLaunchUrl(uri);
    if (can) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تعذر فتح تطبيق الهاتف')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        leading: const Icon(Icons.phone),
        title: const Text('الاتصال بالدعم'),
        subtitle: Text(phoneNumber),
        trailing: const Icon(Icons.chevron_left),
        onTap: () => _launchDialer(context),
      ),
    );
  }
}
