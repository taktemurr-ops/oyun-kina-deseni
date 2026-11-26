import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_kina_deseni/oyun_kina_deseni.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(kinaDeseniConfig.title.length, 33);
    expect(kinaDeseniConfig.tagline.length, 33);
    for (final s in kinaDeseniConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(kinaDeseniConfig.gameId, kinaDeseniId);
    expect(kinaDeseniRules.gameId, kinaDeseniId);
  });

  test('bölümler kurulur ve doğrulanır', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(kinaDeseniRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: kinaDeseniId, optionalMechanics: kinaDeseniRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(kinaDeseniRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
