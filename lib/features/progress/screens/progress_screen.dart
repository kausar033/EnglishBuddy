import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/storage/preferences_service.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final prefService = context.watch<PreferencesService>();

    return Scaffold(
      appBar: AppBar(title: const Text('Your Progress')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            _buildBigMetric(
              context,
              '${prefService.getStreak()}',
              'Day Streak',
              Icons.local_fire_department,
              Colors.orange,
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: _buildSmallMetric(
                    context,
                    '${(prefService.getConfidence() * 100).toInt()}%',
                    'Confidence',
                    Icons.trending_up,
                    Colors.green,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildSmallMetric(
                    context,
                    '0 mins',
                    'Total Spoken',
                    Icons.mic,
                    Colors.blue,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            _buildAchievementCard(
              context,
              'First Step',
              'You spoke your first sentence!',
              true,
            ),
            _buildAchievementCard(
              context,
              'Week Warrior',
              'Speak for 7 days in a row.',
              prefService.getStreak() >= 7,
            ),
            _buildAchievementCard(
              context,
              'Confident Speaker',
              'Reach 50% confidence level.',
              prefService.getConfidence() >= 0.5,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBigMetric(
    BuildContext context,
    String value,
    String label,
    IconData icon,
    Color color,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 64),
          const SizedBox(height: 16),
          Text(
            value,
            style: Theme.of(
              context,
            ).textTheme.displayLarge?.copyWith(color: color),
          ),
          Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(color: color.withOpacity(0.7)),
          ),
        ],
      ),
    );
  }

  Widget _buildSmallMetric(
    BuildContext context,
    String value,
    String label,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          Icon(icon, color: color),
          const SizedBox(height: 12),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(label, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }

  Widget _buildAchievementCard(
    BuildContext context,
    String title,
    String desc,
    bool isUnlocked,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        leading: Icon(
          isUnlocked ? Icons.stars : Icons.stars_outlined,
          color: isUnlocked ? Colors.amber : Colors.grey.shade400,
          size: 40,
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isUnlocked ? Colors.black : Colors.grey,
          ),
        ),
        subtitle: Text(
          desc,
          style: TextStyle(color: isUnlocked ? Colors.black54 : Colors.grey),
        ),
        trailing: isUnlocked
            ? const Icon(Icons.check_circle, color: Colors.green)
            : const Icon(Icons.lock_outline),
      ),
    );
  }
}
