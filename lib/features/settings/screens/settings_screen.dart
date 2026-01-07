import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/localization/localization_provider.dart';
import '../../../core/storage/preferences_service.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final localize = context.watch<LocalizationProvider>();
    final prefService = context.watch<PreferencesService>();

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          _buildSectionHeader(context, 'Language'),
          ListTile(
            leading: const Icon(Icons.language),
            title: const Text('App Language'),
            subtitle: Text(localize.locale == 'en' ? 'English' : 'বাংলা'),
            onTap: () {
              _showLanguageDialog(context, localize, prefService);
            },
          ),
          const Divider(),
          _buildSectionHeader(context, 'Practice'),
          ListTile(
            leading: const Icon(Icons.timer),
            title: const Text('Speaking Duration'),
            subtitle: const Text('1 minute'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
          const Divider(),
          _buildSectionHeader(context, 'Data'),
          ListTile(
            leading: const Icon(Icons.restart_alt, color: Colors.red),
            title: const Text(
              'Reset Progress',
              style: TextStyle(color: Colors.red),
            ),
            onTap: () {
              _showResetDialog(context, prefService);
            },
          ),
          const Divider(),
          _buildSectionHeader(context, 'About'),
          const ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('Speak English Without Fear'),
            subtitle: Text('Version 1.0.0\nAll data stays on your device.'),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
          color: Theme.of(context).primaryColor,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  void _showLanguageDialog(
    BuildContext context,
    LocalizationProvider localize,
    PreferencesService prefs,
  ) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Choose Language'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: const Text('English'),
                leading: const Text('🇬🇧', style: TextStyle(fontSize: 24)),
                onTap: () {
                  localize.setLocale('en');
                  prefs.setLocale('en');
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: const Text('বাংলা'),
                leading: const Text('🇧🇩', style: TextStyle(fontSize: 24)),
                onTap: () {
                  localize.setLocale('bn');
                  prefs.setLocale('bn');
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showResetDialog(BuildContext context, PreferencesService prefs) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Reset Progress?'),
          content: const Text(
            'This will clear your streaks and confidence level. This action cannot be undone.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () async {
                await prefs.setStreak(0);
                await prefs.setConfidence(0.0);
                await prefs.setLastSpokenDate('');
                if (context.mounted) {
                  Navigator.pop(context);
                  Navigator.pop(context); // Go back to Home
                }
              },
              child: const Text('Reset', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }
}
