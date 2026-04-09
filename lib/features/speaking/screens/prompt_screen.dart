import 'package:flutter/material.dart';
import 'recording_screen.dart';
import 'dart:math';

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
    {
      'title': 'Your favorite food',
      'bn': 'আপনার প্রিয় খাবার',
      'example': 'I really love eating...',
    },
    {
      'title': 'A place you want to visit',
      'bn': 'এমন একটি জায়গা যেখানে আপনি যেতে চান',
      'example': 'I have always dreamed of visiting...',
    },
    {
      'title': 'Describe your house',
      'bn': 'আপনার বাড়ি সম্পর্কে বলুন',
      'example': 'I live in a...',
    },
    {
      'title': 'Your favorite season',
      'bn': 'আপনার প্রিয় ঋতু',
      'example': 'My favorite season is...',
    },
    {
      'title': 'Talk about your family',
      'bn': 'আপনার পরিবার সম্পর্কে বলুন',
      'example': 'There are five members in my...',
    },
    {
      'title': 'A book you recently read',
      'bn': 'সম্প্রতি পড়া একটি বই',
      'example': 'The last book I read was...',
    },
    {
      'title': 'Your favorite holiday',
      'bn': 'আপনার প্রিয় ছুটির দিন',
      'example': 'I love holidays because...',
    },
    {
      'title': 'Talk about your childhood',
      'bn': 'আপনার শৈশব সম্পর্কে বলুন',
      'example': 'When I was a child, I used to...',
    },
    {
      'title': 'Describe your school or college',
      'bn': 'আপনার স্কুল বা কলেজ সম্পর্কে বলুন',
      'example': 'My school was located in...',
    },
    {
      'title': 'Your dream job',
      'bn': 'আপনার স্বপ্নের চাকরি',
      'example': 'In the future, I want to be...',
    },
    {
      'title': 'A person you admire',
      'bn': 'এমন একজন ব্যক্তি যাকে আপনি শ্রদ্ধা করেন',
      'example': 'I really admire...',
    },
    {
      'title': 'Talk about your hobbies',
      'bn': 'আপনার শখ সম্পর্কে বলুন',
      'example': 'In my free time, I like to...',
    },
    {
      'title': 'Describe your city',
      'bn': 'আপনার শহর সম্পর্কে বলুন',
      'example': 'I live in a city called...',
    },
    {
      'title': 'Your favorite sport',
      'bn': 'আপনার প্রিয় খেলা',
      'example': 'I am a big fan of...',
    },
    {
      'title': 'A memorable trip',
      'bn': 'একটি স্মরণীয় ভ্রমণ',
      'example': 'One of my most memorable trips was to...',
    },
    {
      'title': 'How you spent your last weekend',
      'bn': 'গত উইকএন্ড আপনি কীভাবে কাটিয়েছেন',
      'example': 'Last weekend, I went to...',
    },
    {
      'title': 'Your favorite teacher',
      'bn': 'আপনার প্রিয় শিক্ষক',
      'example': 'My favorite teacher was...',
    },
    {
      'title': 'Talk about a festival',
      'bn': 'একটি উৎসব সম্পর্কে কথা বলুন',
      'example': 'The most popular festival in my country is...',
    },
    {
      'title': 'Describe a typical morning',
      'bn': 'একটি সাধারণ সকাল সম্পর্কে বলুন',
      'example': 'My morning starts with...',
    },
    {
      'title': 'A shopping experience',
      'bn': 'কেনাকাটার একটি অভিজ্ঞতা',
      'example': 'Last week, I went shopping for...',
    },
    {
      'title': 'Your favorite animal',
      'bn': 'আপনার প্রিয় প্রাণী',
      'example': 'I like animals, especially...',
    },
    {
      'title': 'Describe a traditional dress',
      'bn': 'একটি ঐতিহ্যবাহী পোশাক সম্পর্কে বলুন',
      'example': 'The traditional dress of our country is...',
    },
    {
      'title': 'Talk about your neighbors',
      'bn': 'আপনার প্রতিবেশী সম্পর্কে বলুন',
      'example': 'My neighbors are very...',
    },
    {
      'title': 'Advantages of mobile phones',
      'bn': 'মোবাইল ফোনের সুবিধা',
      'example': 'Mobile phones are very useful because...',
    },
    {
      'title': 'Disadvantages of social media',
      'bn': 'সোশ্যাল মিডিয়ার অসুবিধা',
      'example': 'Social media can be bad because...',
    },
    {
      'title': 'Describe your favorite restaurant',
      'bn': 'আপনার প্রিয় রেস্টুরেন্ট সম্পর্কে বলুন',
      'example': 'My favorite place to eat is...',
    },
    {
      'title': 'Talk about the weather today',
      'bn': 'আজকের আবহাওয়া সম্পর্কে কথা বলুন',
      'example': 'The weather today is...',
    },
    {
      'title': 'How to make tea',
      'bn': 'চা বানানোর পদ্ধতি',
      'example': 'First, you need to boil...',
    },
    {
      'title': 'Describe a beautiful garden',
      'bn': 'একটি সুন্দর বাগান সম্পর্কে বলুন',
      'example': 'I saw a beautiful garden full of...',
    },
    {
      'title': 'Why learning English is important',
      'bn': 'ইংরেজি শেখা কেন গুরুত্বপূর্ণ',
      'example': 'English is a global language that...',
    },
    {
      'title': 'Your favorite music genre',
      'bn': 'আপনার প্রিয় গানের ধরণ',
      'example': 'I enjoy listening to...',
    },
    {
      'title': 'A goal for the future',
      'bn': 'ভবিষ্যতের একটি লক্ষ্য',
      'example': 'My main goal for next year is...',
    },
    {
      'title': 'Describe a local market',
      'bn': 'একটি স্থানীয় বাজার সম্পর্কে বলুন',
      'example': 'In our local market, you can find...',
    },
    {
      'title': 'Talk about your laptop or computer',
      'bn': 'আপনার ল্যাপটপ বা কম্পিউটার সম্পর্কে বলুন',
      'example': 'I use my laptop for...',
    },
    {
      'title': 'Your favorite fruit',
      'bn': 'আপনার প্রিয় ফল',
      'example': 'The fruit I like most is...',
    },
    {
      'title': 'A piece of advice you received',
      'bn': 'আপনার পাওয়া একটি উপদেশ',
      'example': 'The best advice I ever got was...',
    },
    {
      'title': 'Describe a famous personality',
      'bn': 'একজন বিখ্যাত ব্যক্তিত্ব সম্পর্কে বলুন',
      'example': 'He/She is a well-known...',
    },
    {
      'title': 'Talk about your pets',
      'bn': 'আপনার পোষা প্রাণী সম্পর্কে বলুন',
      'example': 'I have a pet cat named...',
    },
    {
      'title': 'Importance of trees',
      'bn': 'গাছের গুরুত্ব',
      'example': 'Trees are essential for our...',
    },
    {
      'title': 'Describe a rainy day',
      'bn': 'একটি বৃষ্টির দিন সম্পর্কে বলুন',
      'example': 'On a rainy day, I love to...',
    },
    {
      'title': 'A talent or skill you have',
      'bn': 'আপনার একটি প্রতিভা বা দক্ষতা',
      'example': 'I am quite good at...',
    },
    {
      'title': 'Describe a wedding ceremony',
      'bn': 'একটি বিয়ের অনুষ্ঠান সম্পর্কে বলুন',
      'example': 'A wedding ceremony in our country is...',
    },
    {
      'title': 'Talk about healthy habits',
      'bn': 'স্বাস্থ্যকর অভ্যাস সম্পর্কে বলুন',
      'example': 'To stay healthy, one should...',
    },
    {
      'title': 'Your favorite color',
      'bn': 'আপনার প্রিয় রঙ',
      'example': 'My favorite color is blue because...',
    },
    {
      'title': 'Describe a park nearby',
      'bn': 'কাছাকাছি একটি পার্ক সম্পর্কে বলুন',
      'example': 'There is a small park where...',
    },
    {
      'title': 'An interesting news story',
      'bn': 'একটি মজার খবরের গল্প',
      'example': 'I recently heard a news story about...',
    },
    {
      'title': 'Talk about your dream car',
      'bn': 'আপনার স্বপ্নের গাড়ি সম্পর্কে বলুন',
      'example': 'My dream car would be a...',
    },
    {
      'title': 'Importance of sleep',
      'bn': 'ঘুমের গুরুত্ব',
      'example': 'Sleep is very important for our...',
    },
    {
      'title': 'Describe your favorite toy (childhood)',
      'bn': 'আপনার প্রিয় খেলনা সম্পর্কে বলুন (শৈশব)',
      'example': 'When I was little, I loved playing with...',
    },
    {
      'title': 'Talk about a historical place',
      'bn': 'একটি ঐতিহাসিক স্থান সম্পর্কে কথা বলুন',
      'example': 'A famous historical place in my country is...',
    },
  ];

  int _currentIndex = 0;

  void _nextPrompt() {
    var random = Random();
    int min = 1;
    int max = _prompts.length;
    int result = min + random.nextInt(max - min + 1);
    setState(() {
      _currentIndex = result % _prompts.length;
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
