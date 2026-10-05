import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spec/object/object_sheet.dart';

import '../support/fonts.dart';

const _canvas = Size(402, 874);

/// Android's three-button bar under an edge-to-edge app.
const _navBar = 48.0;

void main() {
  setUpAll(loadSpecFonts);

  testWidgets('the last row clears the system navigation bar', (tester) async {
    tester.view
      ..physicalSize = _canvas * 3
      ..devicePixelRatio = 3
      ..padding = const FakeViewPadding(bottom: _navBar * 3);
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => Center(
            child: GestureDetector(
              onTap: () => showObjectSheet(
                context,
                items: [
                  SheetItem(label: 'Move to zone', onTap: () {}),
                  SheetItem(label: 'Delete', isDestructive: true, onTap: () {}),
                ],
              ),
              child: const Text('OPEN'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('OPEN'));
    await tester.pumpAndSettle();

    // The whole tap row, not just its label: the label alone cleared the bar
    // by 6pt while a quarter of the row sat under it.
    final row = find
        .ancestor(
          of: find.text('Delete'),
          matching: find.byType(GestureDetector),
        )
        .first;
    expect(
      tester.getBottomLeft(row).dy,
      lessThanOrEqualTo(_canvas.height - _navBar),
    );
  });
}
