import 'dart:async';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:material_ui/material_ui.dart';

class SoundController extends ChangeNotifier {
  SoundController._();
  static final SoundController instance = SoundController._();

  bool musicEnabled = true;
  bool sfxEnabled = true;
  bool voiceEnabled = true;

  double musicVolume = 0.65;
  double sfxVolume = 0.85;
  double voiceVolume = 0.95;

  String selectedMusicTrack = 'Sunny Meadow';
  String selectedStoryVoice = 'Rainbow Buddy';

  bool isMusicPlaying = false;
  bool isNaturePlaying = false;
  bool isSpeaking = false;
  String? activeNatureMode;
  String? lastSpokenLine;

  AudioPlayer? _musicPlayer;
  AudioPlayer? _naturePlayer;
  AudioPlayer? _sfxPlayer;
  FlutterTts? _tts;
  bool _ttsInitialized = false;

  static const List<String> musicTracks = [
    'Sunny Meadow',
    'Ocean Calm',
    'Starlight Lullaby',
  ];

  static const List<String> storyVoices = [
    'Rainbow Buddy',
    'Gentle Owl',
    'Cheerful Fox',
  ];

  static const Map<String, String> _musicAssets = {
    'Sunny Meadow': 'audio/music_sunny_meadow.wav',
    'Ocean Calm': 'audio/music_ocean_calm.wav',
    'Starlight Lullaby': 'audio/music_starlight_lullaby.wav',
  };

  static const Map<String, String> _natureAssets = {
    'balloon': 'audio/nature_balloon.wav',
    'flower': 'audio/nature_flower.wav',
    'ocean': 'audio/nature_ocean.wav',
  };

  bool get isAllMuted => !musicEnabled && !sfxEnabled && !voiceEnabled;

  Future<void> _ensureTts() async {
    if (_ttsInitialized && _tts != null) return;
    try {
      final tts = FlutterTts();
      tts.setCompletionHandler(() {
        isSpeaking = false;
        notifyListeners();
      });
      tts.setCancelHandler(() {
        isSpeaking = false;
        notifyListeners();
      });
      tts.setErrorHandler((_) {
        isSpeaking = false;
        notifyListeners();
      });
      _tts = tts;
      _ttsInitialized = true;
    } catch (_) {
      // Safe no-op in headless/test environments without platform channels.
    }
  }

  AudioPlayer _getMusicPlayer() => _musicPlayer ??= AudioPlayer(playerId: 'cs_music');
  AudioPlayer _getNaturePlayer() => _naturePlayer ??= AudioPlayer(playerId: 'cs_nature');
  AudioPlayer _getSfxPlayer() => _sfxPlayer ??= AudioPlayer(playerId: 'cs_sfx');

  Future<void> _applyTtsVoiceSettings() async {
    await _ensureTts();
    final tts = _tts;
    if (tts == null) return;
    try {
      final (pitch, rate) = switch (selectedStoryVoice) {
        'Gentle Owl' => (0.95, 0.44),
        'Cheerful Fox' => (1.22, 0.50),
        _ => (1.15, 0.48), // Rainbow Buddy
      };
      await tts.setLanguage('en-US');
      await tts.setPitch(pitch);
      await tts.setSpeechRate(rate);
      await tts.setVolume(voiceVolume);
    } catch (_) {}
  }

  Future<void> startMusic() async {
    if (!musicEnabled) {
      await stopMusic();
      return;
    }
    final asset = _musicAssets[selectedMusicTrack] ?? _musicAssets.values.first;
    isMusicPlaying = true;
    notifyListeners();
    try {
      final player = _getMusicPlayer();
      await player.stop();
      await player.setReleaseMode(ReleaseMode.loop);
      await player.setVolume(musicVolume);
      await player.play(AssetSource(asset));
    } catch (_) {}
  }

  Future<void> stopMusic() async {
    if (!isMusicPlaying && _musicPlayer == null) return;
    isMusicPlaying = false;
    notifyListeners();
    try {
      await _musicPlayer?.stop();
    } catch (_) {}
  }

  Future<void> startNatureSound(String mode) async {
    activeNatureMode = mode;
    if (!musicEnabled) {
      await stopNatureSound();
      return;
    }
    final asset = _natureAssets[mode] ?? _natureAssets['ocean']!;
    isNaturePlaying = true;
    notifyListeners();
    try {
      final player = _getNaturePlayer();
      await player.stop();
      await player.setReleaseMode(ReleaseMode.loop);
      await player.setVolume(musicVolume);
      await player.play(AssetSource(asset));
    } catch (_) {}
  }

  Future<void> stopNatureSound() async {
    isNaturePlaying = false;
    activeNatureMode = null;
    notifyListeners();
    try {
      await _naturePlayer?.stop();
    } catch (_) {}
  }

  Future<void> _playSfxAsset(String asset) async {
    if (!sfxEnabled) return;
    try {
      SystemSound.play(SystemSoundType.click);
      final player = _getSfxPlayer();
      await player.stop();
      await player.setReleaseMode(ReleaseMode.stop);
      await player.setVolume(sfxVolume);
      await player.play(AssetSource(asset));
    } catch (_) {}
  }

  void playTapSfx() {
    _playSfxAsset('audio/sfx_click.wav');
  }

  void playSuccessSfx() {
    _playSfxAsset('audio/sfx_success.wav');
  }

  void playCelebrationSfx() {
    _playSfxAsset('audio/sfx_celebration.wav');
  }

  Future<void> speakBuddy(String line) async {
    await startStoryVoice(line);
  }

  Future<void> startStoryVoice(String line) async {
    if (!voiceEnabled) {
      await stopStoryVoice();
      return;
    }
    lastSpokenLine = line;
    isSpeaking = true;
    notifyListeners();
    try {
      await _applyTtsVoiceSettings();
      await _tts?.stop();
      await _tts?.speak(line);
    } catch (_) {}
  }

  Future<void> stopStoryVoice() async {
    isSpeaking = false;
    notifyListeners();
    try {
      await _tts?.stop();
    } catch (_) {}
  }

  Future<void> testBuddyVoice() async {
    await speakBuddy(
      'Hi there! I am $selectedStoryVoice. Your ColorSense voice is working!',
    );
  }

  Future<void> testSoundEffects() async {
    await _playSfxAsset('audio/sfx_celebration.wav');
  }

  void _safeCall(Future<dynamic>? future) {
    if (future == null) return;
    unawaited(future.then((_) {}, onError: (_) {}));
  }

  void setMusicVolume(double value) {
    musicVolume = value.clamp(0.0, 1.0);
    notifyListeners();
    _safeCall(_musicPlayer?.setVolume(musicVolume));
    _safeCall(_naturePlayer?.setVolume(musicVolume));
  }

  void setSfxVolume(double value) {
    sfxVolume = value.clamp(0.0, 1.0);
    notifyListeners();
    _safeCall(_sfxPlayer?.setVolume(sfxVolume));
  }

  void setVoiceVolume(double value) {
    voiceVolume = value.clamp(0.0, 1.0);
    notifyListeners();
    _safeCall(_tts?.setVolume(voiceVolume));
  }

  void toggleMusic() {
    musicEnabled = !musicEnabled;
    if (!musicEnabled) {
      stopMusic();
      stopNatureSound();
    }
    notifyListeners();
  }

  void toggleSfx() {
    sfxEnabled = !sfxEnabled;
    notifyListeners();
    if (!sfxEnabled) {
      _safeCall(_sfxPlayer?.stop());
    } else {
      playTapSfx();
    }
  }

  void toggleVoice() {
    voiceEnabled = !voiceEnabled;
    if (!voiceEnabled) {
      isSpeaking = false;
      _safeCall(_tts?.stop());
    }
    notifyListeners();
  }

  void toggleMuteAll() {
    final mute = !isAllMuted;
    musicEnabled = !mute;
    sfxEnabled = !mute;
    voiceEnabled = !mute;
    if (mute) {
      isMusicPlaying = false;
      isNaturePlaying = false;
      activeNatureMode = null;
      isSpeaking = false;
      _safeCall(_musicPlayer?.stop());
      _safeCall(_naturePlayer?.stop());
      _safeCall(_tts?.stop());
      _safeCall(_sfxPlayer?.stop());
    }
    notifyListeners();
  }

  void setMusicTrack(String track) {
    if (!musicTracks.contains(track)) return;
    selectedMusicTrack = track;
    if (isMusicPlaying && musicEnabled) {
      startMusic();
    } else {
      notifyListeners();
    }
  }

  void setStoryVoice(String voice) {
    if (!storyVoices.contains(voice)) return;
    selectedStoryVoice = voice;
    notifyListeners();
  }
}
