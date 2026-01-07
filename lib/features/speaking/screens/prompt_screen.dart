import 'package:flutter/material.dart';
import 'recording_screen.dart';

class PromptScreen extends StatefulWidget {
  const PromptScreen({super.key});

  @override
  State<PromptScreen> createState() => _PromptScreenState();
}

class _PromptScreenState extends State<PromptScreen> {
  final List<Map<String, String>> _prompts = [
    {
      'title': 'Describe your favorite movie',
      'bn': 'আপনার প্রিয় সিনেমা সম্পর্কে বলুন',
      'example': 'My favorite movie is...',
    },
    {
      'title': 'Talk about your daily routine',
      'bn': 'আপনার প্রতিদিনের রুটিন সম্পর্কে বলুন',
      'example': 'Every day, I wake up at...',
    },
    {
      'title': 'Describe your best friend',
      'bn': 'আপনার প্রিয় বন্ধু সম্পর্কে বলুন',
      'example': 'My best friend is someone who...',
    },
  ];

  int _currentIndex = 0;

  void _nextPrompt() {
    setState(() {
      _currentIndex = (_currentIndex + 1) % _prompts.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    final prompt = _prompts[_currentIndex];

    return Scaffold(
      appBar: AppBar(title: const Text('Topic Selection'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const Spacer(),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(32.0),
                child: Column(
                  children: [
                    Text(
                      prompt['title']!,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        color: Theme.of(context).primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      prompt['bn']!,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: Colors.grey.shade600,
                      ),
                    ),
                    const SizedBox(height: 32),
                    if (prompt['example'] != null) ...[
                      const Text(
                        'Example starter:',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '"${prompt['example']}"',
                        style: const TextStyle(fontStyle: FontStyle.italic),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.timer_outlined, color: Colors.grey),
                const SizedBox(width: 8),
                Text(
                  'Goal: 1 minute',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        RecordingScreen(prompt: prompt['title']!),
                  ),
                );
              },
              child: const Text('Start Speaking'),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: _nextPrompt,
              child: const Text('Change Topic'),
            ),
          ],
        ),
      ),
    );
  }
}
