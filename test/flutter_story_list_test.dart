import 'package:flutter_story_list/flutter_story_list.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget _wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

Widget _list({
  int itemCount = 10,
  VoidCallback? onPressedIcon,
  double height = 200,
}) {
  return _wrap(
    Column(
      children: [
        StoryList(
          height: height,
          onPressedIcon: onPressedIcon,
          image: const ColoredBox(color: Colors.red),
          text: const Text('Create Story'),
          itemCount: itemCount,
          itemBuilder: (context, index) => Center(child: Text('Item $index')),
        ),
      ],
    ),
  );
}

void main() {
  group('StoryList', () {
    testWidgets('renders the create item and the first items', (tester) async {
      await tester.pumpWidget(_list());

      // The create item is built twice: as the first list item (a hidden
      // placeholder) and as the overlay that stays on top while scrolling.
      expect(find.text('Create Story'), findsNWidgets(2));
      expect(find.byType(StoryListAddIcon), findsNWidgets(2));
      expect(find.text('Item 0'), findsOneWidget);
    });

    testWidgets('uses the requested height', (tester) async {
      await tester.pumpWidget(_list(height: 150));

      final container = tester.widget<Container>(
        find
            .descendant(
              of: find.byType(StoryList),
              matching: find.byType(Container),
            )
            .first,
      );
      expect(container.constraints?.maxHeight, 150);
    });

    testWidgets('builds only the items near the viewport', (tester) async {
      await tester.pumpWidget(_list(itemCount: 100));

      expect(find.text('Item 0'), findsOneWidget);
      expect(find.text('Item 99'), findsNothing);
    });

    testWidgets('calls onPressedIcon when the add icon is tapped', (
      tester,
    ) async {
      var taps = 0;
      await tester.pumpWidget(_list(onPressedIcon: () => taps++));

      await tester.tap(find.byType(StoryListAddIcon).last);
      await tester.pump();

      expect(taps, 1);
    });

    testWidgets('collapses the create item when the list scrolls', (
      tester,
    ) async {
      await tester.pumpWidget(_list(itemCount: 30));

      final before = tester.getSize(find.byType(StoryListAddIcon).last);

      await tester.drag(find.byType(ListView), const Offset(-2000, 0));
      await tester.pumpAndSettle();

      final after = tester.getSize(find.byType(StoryListAddIcon).last);
      expect(after.width, lessThan(before.width));
      final opacity = tester.widget<Opacity>(
        find
            .ancestor(
              of: find.text('Create Story').last,
              matching: find.byType(Opacity),
            )
            .first,
      );
      expect(opacity.opacity, 0);
    });

    testWidgets('expands the create item again when scrolled back', (
      tester,
    ) async {
      await tester.pumpWidget(_list(itemCount: 30));
      final before = tester.getSize(find.byType(StoryListAddIcon).last);

      await tester.drag(find.byType(ListView), const Offset(-2000, 0));
      await tester.pumpAndSettle();
      await tester.drag(find.byType(ListView), const Offset(5000, 0));
      await tester.pumpAndSettle();

      expect(tester.getSize(find.byType(StoryListAddIcon).last), before);
    });
  });

  group('StoryListAddIcon', () {
    testWidgets('shows an add icon with the given size and color', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          const Center(
            child: StoryListAddIcon(size: 30, iconColor: Colors.green),
          ),
        ),
      );

      final icon = tester.widget<Icon>(find.byIcon(Icons.add));
      expect(icon.size, 30);
      expect(icon.color, Colors.green);
    });

    testWidgets('is disabled without onPressed', (tester) async {
      await tester.pumpWidget(_wrap(const Center(child: StoryListAddIcon())));

      final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
      expect(button.onPressed, isNull);
    });

    testWidgets('calls onPressed when tapped', (tester) async {
      var taps = 0;
      await tester.pumpWidget(
        _wrap(Center(child: StoryListAddIcon(onPressed: () => taps++))),
      );

      await tester.tap(find.byType(StoryListAddIcon));

      expect(taps, 1);
    });
  });
}
