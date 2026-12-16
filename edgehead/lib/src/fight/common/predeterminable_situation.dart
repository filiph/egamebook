import 'package:edgehead/fractal_stories/action.dart';
import 'package:edgehead/fractal_stories/situation.dart';
import 'package:edgehead/src/predetermined_result.dart';

mixin Predeterminable implements Situation {
  bool get actionsGuaranteedToFail =>
      predeterminedResult == Predetermination.failureGuaranteed;

  bool get actionsGuaranteedToSucceed =>
      predeterminedResult == Predetermination.successGuaranteed;

  ReasonedSuccessChance? get predeterminedChance {
    switch (predeterminedResult) {
      case Predetermination.none:
        return null;
      case Predetermination.failureGuaranteed:
        return ReasonedSuccessChance.sureFailure;
      case Predetermination.successGuaranteed:
        return ReasonedSuccessChance.sureSuccess;
      default:
        throw ArgumentError(predeterminedResult);
    }
  }

  Predetermination get predeterminedResult;
}
