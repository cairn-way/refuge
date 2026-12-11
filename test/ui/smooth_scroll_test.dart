import 'package:flutter/gestures.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refuge/ui/smooth_scroll.dart';

void main() {
  testWidgets('wheel notches glide to their summed offset', (tester) async {
    final controller = SmoothScrollController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: ListView(
          controller: controller,
          children: [
            for (var i = 0; i < 100; i++)
              SizedBox(height: 50, child: Text('$i')),
          ],
        ),
      ),
    );

    final center = tester.getCenter(find.byType(ListView));
    for (var i = 0; i < 2; i++) {
      tester.binding.handlePointerEvent(
        PointerScrollEvent(position: center, scrollDelta: const Offset(0, 100)),
      );
    }
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 16));
    expect(controller.offset, greaterThan(0));
    expect(controller.offset, lessThan(200));

    await tester.pumpAndSettle();
    expect(controller.offset, 200);
  });
}
