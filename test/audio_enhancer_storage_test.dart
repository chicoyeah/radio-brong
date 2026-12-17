import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:radio_brong/audio_enhancer_storage.dart';

void main() {
  test('audio enhancer preference persists and defaults to disabled', () async {
    final tempDir = await Directory.systemTemp.createTemp(
      'audio_enhancer_test',
    );
    final storage = AudioEnhancerStorage(
      directoryProvider: () async => tempDir,
    );

    expect(await storage.loadEnabled(), isFalse);
    await storage.saveEnabled(true);
    expect(await storage.loadEnabled(), isTrue);
    await storage.saveEnabled(false);
    expect(await storage.loadEnabled(), isFalse);

    await tempDir.delete(recursive: true);
  });
}
