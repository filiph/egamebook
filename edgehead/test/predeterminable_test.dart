import 'package:edgehead/fractal_stories/action.dart';
import 'package:edgehead/fractal_stories/actor.dart';
import 'package:edgehead/src/fight/slash/slash_defense/slash_defense_situation.dart';
import 'package:edgehead/src/predetermined_result.dart';
import 'package:test/test.dart';

import 'src/test_random.dart';

void main() {
  group('Predeterminable.predeterminedChance', () {
    final attacker = Actor.initialized(1, testRandomIdGetter, 'Attacker');
    final target = Actor.initialized(2, testRandomIdGetter, 'Target');
    const fallback = ReasonedSuccessChance<Object>(0.5);

    test('is absent when there is no predetermination', () {
      final situation = createSlashDefenseSituation(
        1,
        attacker,
        target,
        Predetermination.none,
      );

      expect(situation.predeterminedChance, isNull);
      expect(situation.predeterminedChance ?? fallback, same(fallback));
      expect(situation.actionsGuaranteedToSucceed, isFalse);
      expect(situation.actionsGuaranteedToFail, isFalse);
    });

    test('is sure failure when failure is guaranteed', () {
      final situation = createSlashDefenseSituation(
        1,
        attacker,
        target,
        Predetermination.failureGuaranteed,
      );

      expect(situation.predeterminedChance, isNotNull);
      expect((situation.predeterminedChance ?? fallback).value, 0.0);
      expect(situation.actionsGuaranteedToSucceed, isFalse);
      expect(situation.actionsGuaranteedToFail, isTrue);
    });

    test('is sure success when success is guaranteed', () {
      final situation = createSlashDefenseSituation(
        1,
        attacker,
        target,
        Predetermination.successGuaranteed,
      );

      expect(situation.predeterminedChance, isNotNull);
      expect((situation.predeterminedChance ?? fallback).value, 1.0);
      expect(situation.actionsGuaranteedToSucceed, isTrue);
      expect(situation.actionsGuaranteedToFail, isFalse);
    });
  });
}
