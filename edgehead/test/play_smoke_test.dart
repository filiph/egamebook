import 'dart:math';

import 'package:edgehead/edgehead_lib.dart';
import 'package:test/test.dart';

import '../bin/default_savegames.dart';
import '../bin/play.dart';

void main() {
  test('automated runner makes two choices from bleedsFight', () async {
    final runner = CliRunner(
      true,
      true,
      null,
      random: Random(42),
      maxAutomatedChoicesTaken: 2,
    );
    await runner.initialize(
      EdgeheadGame(
        saveGameSerialized: defaultSavegames['bleedsFight'],
        randomizeAfterPlayerChoice: false,
      ),
    );
    try {
      runner.startBook();
      await runner.bookEnd.first;
    } finally {
      runner.close();
    }

    expect(runner.latestSaveGame, isNotNull);
  });
}
