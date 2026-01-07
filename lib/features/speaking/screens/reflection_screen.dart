import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:provider/provider.dart';
import '../../../core/localization/localization_provider.dart';
import '../../../core/storage/preferences_service.dart';

class ReflectionScreen extends StatefulWidget {
  final String audioPath;
  final int duration;

  const ReflectionScreen({
    super.key,
    required this.audioPath,
    required this.duration,
  });

  @override
  State<ReflectionScreen> createState() => _ReflectionScreenState();
}

class _ReflectionScreenState extends State<ReflectionScreen> {
  late AudioPlayer _audioPlayer;
  bool _isPlaying = false;
  Duration _position = Duration.zero;
  Duration _duration = Duration.zero;

  @override
  void initState() {
    super.initState();
    _audioPlayer = AudioPlayer();
    _initAudio();
  }

  Future<void> _initAudio() async {
    _audioPlayer.onDurationChanged.listen((d) => setState(() => _duration = d));
    _audioPlayer.onPositionChanged.listen((p) => setState(() => _position = p));
    _audioPlayer.onPlayerStateChanged.listen((state) {
      if (mounted) {
        setState(() {
          _isPlaying = state == PlayerState.playing;
        });
      }
    });
  }

  void _togglePlayback() async {
    if (_isPlaying) {
      await _audioPlayer.pause();
    } else {
      await _audioPlayer.play(DeviceFileSource(widget.audioPath));
    }
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final localize = context.watch<LocalizationProvider>();
    final prefService = context.read<PreferencesService>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Well Done!'),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const Icon(Icons.check_circle, color: Colors.green, size: 80),
            const SizedBox(height: 16),
            Text(
              localize.translate('well_done'),
              style: Theme.of(
                context,
              ).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            Text(
              localize.translate('spoke_today'),
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const Spacer(),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          iconSize: 64,
                          icon: Icon(
                            _isPlaying ? Icons.pause_circle : Icons.play_circle,
                          ),
                          color: Theme.of(context).primaryColor,
                          onPressed: _togglePlayback,
                        ),
                      ],
                    ),
                    Slider(
                      value: _position.inSeconds.toDouble(),
                      max: _duration.inSeconds.toDouble() > 0
                          ? _duration.inSeconds.toDouble()
                          : widget.duration.toDouble(),
                      onChanged: (value) {
                        _audioPlayer.seek(Duration(seconds: value.toInt()));
                      },
                    ),
                    Text('Duration: ${widget.duration} seconds'),
                  ],
                ),
              ),
            ),
            const Spacer(),
            const Card(
              color: Colors.amberAccent,
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Text(
                  'Your English is improving with every sentence! No grammar check, no judgment – just pure practice.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () async {
                // Update streak logic
                int currentStreak = prefService.getStreak();
                String? lastDate = prefService.getLastSpokenDate();
                String today = DateTime.now().toIso8601String().substring(
                  0,
                  10,
                );

                if (lastDate != today) {
                  await prefService.setLastSpokenDate(today);
                  await prefService.setStreak(currentStreak + 1);
                  // Update confidence slightly
                  double conf = prefService.getConfidence();
                  await prefService.setConfidence(
                    (conf + 0.05).clamp(0.0, 1.0),
                  );
                }

                if (context.mounted) {
                  Navigator.popUntil(context, (route) => route.isFirst);
                }
              },
              child: const Text('Finish'),
            ),
          ],
        ),
      ),
    );
  }
}
