import 'package:build/build.dart';
import 'package:egamebook_builder/src/parse_writers_input/parse_writers_input.dart';
import 'package:test/test.dart';

void main() {
  test('parseWritersOutput parses ROOM and ACTION objects', () {
    final lines =
        '''
// A comment is ignored.
ROOM: meadow
NAME: Meadow
DESCRIPTION: A nice place.

ACTION: wave
NAME: Wave
COMMAND: wave
'''
            .split('\n');

    final objects = parseWritersOutput(
      lines,
      AssetId('egamebook_builder', 'test.egb.txt'),
    ).map((object) => Map<String, String>.from(object)).toList();

    expect(objects, hasLength(2));
    expect(objects[0]['ROOM'], 'meadow');
    expect(objects[0]['NAME'], 'Meadow');
    expect(objects[0]['DESCRIPTION'], 'A nice place.');
    expect(objects[1]['ACTION'], 'wave');
    expect(objects[1]['NAME'], 'Wave');
    expect(objects[1]['COMMAND'], 'wave');
  });
}
