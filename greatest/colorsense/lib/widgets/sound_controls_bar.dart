import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';
import '../models/sound_controller.dart';
import '../theme/app_theme.dart';

Future<void> showSoundControlsSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (_) => const SoundControlsSheet(),
  );
}

class SoundMuteButton extends StatefulWidget {
  const SoundMuteButton({super.key});

  @override
  State<SoundMuteButton> createState() => _SoundMuteButtonState();
}

class _SoundMuteButtonState extends State<SoundMuteButton> {
  final SoundController _sound = SoundController.instance;

  @override
  void initState() {
    super.initState();
    _sound.addListener(_onSound);
  }

  void _onSound() {
    if (!mounted) return;
    if (SchedulerBinding.instance.schedulerPhase == SchedulerPhase.persistentCallbacks) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) setState(() {});
      });
    } else {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _sound.removeListener(_onSound);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final muted = _sound.isAllMuted;
    return IconButton(
      onPressed: () => showSoundControlsSheet(context),
      tooltip: muted ? 'Sound Muted (Tap for Audio Controls)' : 'Audio & Mute Controls',
      icon: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.92),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Icon(
          muted ? Icons.volume_off_rounded : Icons.volume_up_rounded,
          color: muted ? const Color(0xFFFF6A88) : AppColors.deepPurple,
          size: 22,
        ),
      ),
    );
  }
}

class SoundControlsSheet extends StatefulWidget {
  const SoundControlsSheet({super.key});

  @override
  State<SoundControlsSheet> createState() => _SoundControlsSheetState();
}

class _SoundControlsSheetState extends State<SoundControlsSheet> {
  final SoundController _sound = SoundController.instance;

  @override
  void initState() {
    super.initState();
    _sound.addListener(_onSound);
  }

  void _onSound() {
    if (!mounted) return;
    if (SchedulerBinding.instance.schedulerPhase == SchedulerPhase.persistentCallbacks) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) setState(() {});
      });
    } else {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _sound.removeListener(_onSound);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Sound, Music & Story Voices',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      color: AppColors.ink,
                    ),
                  ),
                ),
                FilledButton.tonalIcon(
                  onPressed: _sound.toggleMuteAll,
                  icon: Icon(
                    _sound.isAllMuted ? Icons.volume_up_rounded : Icons.volume_off_rounded,
                    size: 18,
                  ),
                  label: Text(_sound.isAllMuted ? 'Unmute All' : 'Mute All'),
                ),
              ],
            ),
            const SizedBox(height: 14),
            _AudioToggleRow(
              icon: Icons.music_note_rounded,
              title: 'Background Music',
              subtitle: _sound.musicEnabled
                  ? '${_sound.selectedMusicTrack} (${(_sound.musicVolume * 100).round()}%)'
                  : 'Muted',
              value: _sound.musicEnabled,
              onChanged: (_) => _sound.toggleMusic(),
            ),
            Slider(
              value: _sound.musicVolume,
              onChanged: _sound.musicEnabled ? _sound.setMusicVolume : null,
              activeColor: AppColors.deepPurple,
            ),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                for (final track in SoundController.musicTracks)
                  ChoiceChip(
                    label: Text(track),
                    selected: _sound.selectedMusicTrack == track,
                    onSelected: (_) => _sound.setMusicTrack(track),
                  ),
                ActionChip(
                  avatar: Icon(
                    _sound.isMusicPlaying ? Icons.stop_rounded : Icons.play_arrow_rounded,
                    size: 18,
                  ),
                  label: Text(_sound.isMusicPlaying ? 'Stop Music' : 'Play Music'),
                  onPressed: _sound.musicEnabled
                      ? () => _sound.isMusicPlaying
                          ? _sound.stopMusic()
                          : _sound.startMusic()
                      : null,
                ),
              ],
            ),
            const Divider(height: 22),
            _AudioToggleRow(
              icon: Icons.record_voice_over_rounded,
              title: 'Story Voices',
              subtitle: _sound.voiceEnabled
                  ? '${_sound.selectedStoryVoice} (${(_sound.voiceVolume * 100).round()}%)'
                  : 'Muted',
              value: _sound.voiceEnabled,
              onChanged: (_) => _sound.toggleVoice(),
            ),
            Slider(
              value: _sound.voiceVolume,
              onChanged: _sound.voiceEnabled ? _sound.setVoiceVolume : null,
              activeColor: AppColors.deepPurple,
            ),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                for (final voice in SoundController.storyVoices)
                  ChoiceChip(
                    label: Text(voice),
                    selected: _sound.selectedStoryVoice == voice,
                    onSelected: (_) => _sound.setStoryVoice(voice),
                  ),
              ],
            ),
            const Divider(height: 22),
            _AudioToggleRow(
              icon: Icons.surround_sound_rounded,
              title: 'Sound Effects',
              subtitle: _sound.sfxEnabled
                  ? 'Taps, games & rewards (${(_sound.sfxVolume * 100).round()}%)'
                  : 'Muted',
              value: _sound.sfxEnabled,
              onChanged: (_) => _sound.toggleSfx(),
            ),
            Slider(
              value: _sound.sfxVolume,
              onChanged: _sound.sfxEnabled ? _sound.setSfxVolume : null,
              activeColor: AppColors.deepPurple,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _sound.voiceEnabled ? _sound.testBuddyVoice : null,
                    icon: const Icon(Icons.record_voice_over_rounded, size: 18),
                    label: const Text('Test Buddy Voice'),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.deepPurple,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _sound.sfxEnabled ? _sound.testSoundEffects : null,
                    icon: const Icon(Icons.music_note_rounded, size: 18),
                    label: const Text('Test SFX'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _AudioToggleRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _AudioToggleRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: const Color(0xFFF3EEFF),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: AppColors.deepPurple),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: AppColors.ink,
                ),
              ),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.ink.withValues(alpha: 0.65),
                ),
              ),
            ],
          ),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeThumbColor: AppColors.deepPurple,
        ),
      ],
    );
  }
}
