import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spec/home/home_tokens.dart';
import 'package:spec/object/object_tokens.dart';
import 'package:spec/theme/spec_tokens.dart';

/// WCAG AA for body text. The mono labels run down to 9pt, so nothing here
/// qualifies for the large-text allowance.
const _minContrast = 4.5;

double _contrast(Color text, Color ground) {
  final a = Color.alphaBlend(text, ground).computeLuminance();
  final b = ground.computeLuminance();
  final (light, dark) = a > b ? (a, b) : (b, a);
  return (light + 0.05) / (dark + 0.05);
}

void main() {
  final pairs = <String, (Color, Color)>{
    'the faintest ink on paper': (SpecColors.ink45, SpecColors.bg),
    'side labels on paper': (SpecColors.ink62, SpecColors.bg),
    'cobalt text on paper': (SpecColors.accent, SpecColors.bg),
    'cobalt text on a tile': (SpecColors.accent, SpecColors.tile),
    'the red of Delete on paper': (ObjectColors.destructive, SpecColors.bg),
    'a label on a cobalt button': (SpecColors.onAccent, SpecColors.accent),
    'a card with no photo': (SpecColors.onPhoto85, HomeColors.cardTile),
  };

  for (final MapEntry(key: name, value: (text, ground)) in pairs.entries) {
    test('$name stays readable', () {
      expect(_contrast(text, ground), greaterThanOrEqualTo(_minContrast));
    });
  }
}
