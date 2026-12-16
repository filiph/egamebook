import 'package:edgehead/edgehead_lib.dart';
import 'package:edgehead/edgehead_save_serialize.dart';
import 'package:test/test.dart';

import '../bin/default_savegames.dart';

void main() {
  for (final entry in defaultSavegames.entries) {
    if (entry.value.trim().isEmpty) continue;
    test('default savegame "${entry.key}" loads and round-trips', () {
      final game = EdgeheadGame(
        saveGameSerialized: entry.value,
        randomizeAfterPlayerChoice: false,
      );

      final serialized = serializeWorldState(game.world);
      final reloaded = EdgeheadGame(
        saveGameSerialized: serialized,
        randomizeAfterPlayerChoice: false,
      );

      expect(reloaded.world, game.world);
      expect(reloaded.playerCharacter?.id, game.playerCharacter?.id);
    });
  }
}
