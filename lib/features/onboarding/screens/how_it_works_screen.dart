import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/localization/localization_provider.dart';
import 'language_selection_screen.dart';

class HowItWorksScreen extends StatelessWidget {
  const HowItWorksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final localize = context.watch<LocalizationProvider>();

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                localize.translate('how_it_works'),
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).primaryColor,
                ),
              ),
              const SizedBox(height: 32),
              _buildStep(
                context,
                Icons.lightbulb_outline,
                localize.translate('get_topic'),
              ),
              const SizedBox(height: 24),
              _buildStep(
                context,
                Icons.mic_none,
                localize.translate('speak_1min'),
              ),
              const SizedBox(height: 24),
              _buildStep(
                context,
                Icons.trending_up,
                localize.translate('build_conf'),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LanguageSelectionScreen(),
                    ),
                  );
                },
                child: Text(localize.translate('continue')),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStep(BuildContext context, IconData icon, String text) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Theme.of(context).primaryColor.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: Theme.of(context).primaryColor, size: 32),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Text(text, style: Theme.of(context).textTheme.titleLarge),
        ),
      ],
    );
  }
}
