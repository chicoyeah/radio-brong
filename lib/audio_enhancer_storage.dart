import 'dart:io';

import 'package:path_provider/path_provider.dart';

typedef AudioEnhancerDirectoryProvider = Future<Directory> Function();

class AudioEnhancerStorage {
  AudioEnhancerStorage({AudioEnhancerDirectoryProvider? directoryProvider})
    : _directoryProvider =
          directoryProvider ?? getApplicationDocumentsDirectory;

  final AudioEnhancerDirectoryProvider _directoryProvider;

  Future<File> get _settingsFile async {
    final directory = await _directoryProvider();
    return File('${directory.path}/radio_brong_audio_enhancer.txt');
  }

  Future<bool> loadEnabled() async {
    final file = await _settingsFile;
    if (!await file.exists()) return false;

    final value = (await file.readAsString()).trim();
    if (value == 'true') return true;
    if (value == 'false') return false;
    throw FormatException('Invalid audio enhancer setting: $value');
  }

  Future<void> saveEnabled(bool enabled) async {
    final file = await _settingsFile;
    await file.writeAsString(enabled.toString());
  }
}
