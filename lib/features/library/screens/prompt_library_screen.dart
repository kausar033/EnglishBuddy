import 'package:flutter/material.dart';
import '../../speaking/screens/recording_screen.dart';

class PromptLibraryScreen extends StatelessWidget {
  const PromptLibraryScreen({super.key});

  final List<Map<String, dynamic>> _categories = const [
    {
      'name': 'Daily Life',
      'icon': Icons.home_outlined,
      'color': Colors.blue,
      'prompts': [
        'Describe your morning routine.',
        'What did you eat for lunch today?',
        'Talk about your favorite hobby.',
      ],
    },
    {
      'name': 'Study & Job',
      'icon': Icons.work_outline,
      'color': Colors.orange,
      'prompts': [
        'What is your dream job?',
        'Describe your favorite subject in school.',
        'Why do you want to learn English?',
      ],
    },
    {
      'name': 'Travel',
      'icon': Icons.flight_takeoff,
      'color': Colors.green,
      'prompts': [
        'Where do you want to travel next?',
        'Describe a beautiful place in Bangladesh.',
        'Have you ever been on a long trip?',
      ],
    },
    {
      'name': 'Opinions',
      'icon': Icons.forum_outlined,
      'color': Colors.purple,
      'prompts': [
        'Do you prefer city life or village life?',
        'Is technology good or bad for us?',
        'What makes a person successful?',
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Prompt Library')),
      body: GridView.builder(
        padding: const EdgeInsets.all(24),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.8,
        ),
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final category = _categories[index];
          return GestureDetector(
            onTap: () => _showPrompts(context, category),
            child: Container(
              decoration: BoxDecoration(
                color: category['color'].withOpacity(0.1),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: category['color'].withOpacity(0.2)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(category['icon'], color: category['color'], size: 48),
                  const SizedBox(height: 16),
                  Text(
                    category['name'],
                    style: TextStyle(
                      color: category['color'],
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${(category['prompts'] as List).length} Prompts',
                    style: TextStyle(color: category['color'].withOpacity(0.7)),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _showPrompts(BuildContext context, Map<String, dynamic> category) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (context) {
        final prompts = category['prompts'] as List<String>;
        return Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                category['name'],
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: category['color'],
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: prompts.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(prompts[index]),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                RecordingScreen(prompt: prompts[index]),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
