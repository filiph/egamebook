[![Build status](https://github.com/filiph/egamebook/actions/workflows/dart.yml/badge.svg)](https://github.com/filiph/egamebook/actions/workflows/dart.yml)

Welcome to the code repository for the egamebook project.

This repository contains all the moving parts needed for running egamebook
campaigns, in one place, using the [monorepo][] approach. 

If you choose to play around with egamebook, you will probably spend 
most of your time in the `edgehead/` subdirectory. Edgehead is the canonical
example of an egamebook, and it provides a way of running the game
in terminal. Go read Edgehead's [README][] to learn more about playing,
playtesting, and developing Edgehead.

If you're thinking of building your own egamebook, the easiest way to start
is to make a copy of the `edgehead` subdirectory and start changing
the text files and the Dart files there.

If you're looking for more info about egamebook itself, visit [egamebook.com][].

To play the IFCOMP 2017 entry called _Insignificant Little Vermin_,
[click here][vermin].

[monorepo]: https://danluu.com/monorepo/
[README]: https://github.com/filiph/egamebook/tree/master/edgehead#edgehead-
[egamebook.com]: https://egamebook.com/
[vermin]: https://egamebook.com/vermin/

## Development

This repository is a Dart [pub workspace][workspace] containing the `edgehead`
game and the `egamebook_builder` source-generation package.

The toolchain is configured through [FVM][fvm] at the repository root and uses
the current Dart `stable` channel. Run Dart commands through `fvm`:

    fvm dart pub get

For example, to analyze or test a package:

    cd edgehead
    fvm dart analyze --fatal-infos --fatal-warnings .
    fvm dart test

CI is defined in [.github/workflows/dart.yml][ci] and runs formatting, strict
analysis, source-generation drift checks, and tests for both packages.

[workspace]: https://dart.dev/tools/pub/workspaces
[fvm]: https://fvm.app/
[ci]: https://github.com/filiph/egamebook/blob/master/.github/workflows/dart.yml
