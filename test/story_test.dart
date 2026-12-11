import 'package:flutter_test/flutter_test.dart';
import 'package:ticket_hell/main.dart';

void main() {
  test('all three answers advance to the next quest or shift summary', () {
    const route = [
      'intro',
      'school',
      'folder',
      'one_c',
      'meeting',
      'sound',
      'shift_done',
    ];
    expect(scenes.keys, orderedEquals(route));
    for (var index = 0; index < route.length - 1; index++) {
      final choices = scenes[route[index]]!.choices;
      expect(choices, hasLength(index == 0 ? 1 : 3));
      for (final choice in choices) {
        expect(choice.next, route[index + 1]);
        if (index != 0) {
          expect(choice.result, isNotEmpty);
        }
      }
    }
    expect(scenes[route.last]!.ending, isTrue);
  });

  test('every choice points to an existing scene', () {
    for (final scene in scenes.values) {
      for (final choice in scene.choices) {
        expect(
          scenes.containsKey(choice.next),
          isTrue,
          reason: '${scene.id} -> ${choice.next}',
        );
      }
    }
  });
}
