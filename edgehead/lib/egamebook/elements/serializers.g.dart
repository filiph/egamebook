// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'serializers.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializers _$serializers =
    (Serializers().toBuilder()
          ..add(Choice.serializer)
          ..add(ChoiceBlock.serializer)
          ..add(ErrorElement.serializer)
          ..add(LogElement.serializer)
          ..add(LoseGame.serializer)
          ..add(SaveGame.serializer)
          ..add(SlotMachine.serializer)
          ..add(StatInitialization.serializer)
          ..add(StatUpdate.serializer)
          ..add(TextOutput.serializer)
          ..add(WinGame.serializer)
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(Choice)]),
            () => ListBuilder<Choice>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(int)]),
            () => ListBuilder<int>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          ))
        .build();

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
