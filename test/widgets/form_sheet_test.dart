import 'package:fl_clash/features/form/form.dart';
import 'package:fl_clash/providers/app.dart';
import 'package:fl_clash/ui/ui.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/test_app.dart';
import '../helpers/host_scaffold.dart';

class _Form extends StatefulWidget {
  const _Form({this.onDismiss});

  final SheetDismissHandler? onDismiss;

  @override
  State<_Form> createState() => _FormState();
}

class _FormState extends State<_Form> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (widget.onDismiss case final onDismiss?) {
      SheetDismissScope.of(context)!.value = onDismiss;
    }
  }

  @override
  Widget build(BuildContext context) {
    return FormPage(
      title: 'Form',
      onSave: () {},
      children: [
        generateSection(
          atTop: true,
          items: const [FormRow(title: 'Name', trailing: FormRowTextField())],
        ),
      ],
    );
  }
}

/// A form whose only child is a bare field, as the shadow edit sheets
/// build theirs: no section above it to keep the bar's gap for it.
class _BareFieldForm extends StatefulWidget {
  const _BareFieldForm({this.error});

  final String? error;

  @override
  State<_BareFieldForm> createState() => _BareFieldFormState();
}

class _BareFieldFormState extends State<_BareFieldForm> {
  final _controller = TextEditingController(
    text: 'https://example.com/generate_204',
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FormPage(
      title: 'Form',
      onSave: () {},
      error: widget.error,
      children: [
        TextFormField(
          controller: _controller,
          autocorrect: false,
          decoration: const InputDecoration(hintText: 'http://…'),
        ),
      ],
    );
  }
}

Future<void> _open(
  WidgetTester tester,
  Size size, {
  Widget form = const _Form(),
  ThemeMode? themeMode,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(
    TestApp(
      themeMode: themeMode,
      overrides: [viewSizeProvider.overrideWithBuild((_, _) => size)],
      child: Builder(
        builder: (context) => HostScaffold(
          body: TextButton(
            onPressed: () =>
                showFormSheet<void>(context: context, builder: (_) => form),
            child: const Text('open'),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
}

SheetType? _sheetType(WidgetTester tester) =>
    SheetProvider.of(tester.element(find.byType(FormRowTextField)))?.type;

TextField _field(WidgetTester tester) =>
    tester.widget<TextField>(find.byType(TextField));

void main() {
  testWidgets('a desktop form is a card centered over the window', (
    tester,
  ) async {
    await _open(tester, const Size(1200, 800));

    expect(_sheetType(tester), SheetType.formSheet);
    final card = find
        .ancestor(of: find.byType(FormPage), matching: find.byType(Surface))
        .first;
    expect(tester.getCenter(card).dx, 600);
    expect(tester.getSize(card).width, 440);
    expect(_field(tester).textAlign, TextAlign.end);
    expect(_field(tester).decoration?.border, isA<NoInputBorder>());
    expect(find.widgetWithText(TextButton, 'Cancel'), findsOneWidget);
    expect(find.widgetWithText(TextButton, 'Save'), findsOneWidget);
    expect(find.byTooltip('Save'), findsNothing);
    expect(find.byTooltip('Close'), findsNothing);
  });

  testWidgets('a card under a status bar lays its form out as without one', (
    tester,
  ) async {
    Future<(double, double)> titleAndHeight() async {
      await _open(tester, const Size(1000, 1400));
      final card = find
          .ancestor(of: find.byType(FormPage), matching: find.byType(Surface))
          .first;
      final top = tester.getTopLeft(card).dy;
      return (
        tester.getTopLeft(find.text('Form').last).dy - top,
        tester.getSize(card).height,
      );
    }

    final bare = await titleAndHeight();
    Navigator.of(tester.element(find.byType(FormPage))).pop();
    await tester.pumpAndSettle();
    tester.view.padding = const FakeViewPadding(top: 72);
    tester.view.viewPadding = const FakeViewPadding(top: 72);
    addTearDown(tester.view.resetPadding);
    addTearDown(tester.view.resetViewPadding);

    expect(await titleAndHeight(), bare);
  });

  testWidgets('a mobile form is a bottom sheet with bare fields', (
    tester,
  ) async {
    await _open(tester, const Size(390, 844));

    expect(_sheetType(tester), SheetType.bottomSheet);
    expect(_field(tester).textAlign, TextAlign.end);
    expect(_field(tester).decoration?.border, isA<NoInputBorder>());
    expect(find.byTooltip('Save'), findsOneWidget);
    expect(find.byTooltip('Close'), findsOneWidget);
    expect(find.widgetWithText(TextButton, 'Cancel'), findsNothing);
  });

  testWidgets('a bare field floats no label, whose focus animation would lay '
      'the form out on every frame', (tester) async {
    await _open(tester, const Size(390, 844));
  });

  testWidgets('cancel at the foot closes the card', (tester) async {
    await _open(tester, const Size(1200, 800));

    await tester.tap(find.widgetWithText(TextButton, 'Cancel'));
    await tester.pumpAndSettle();

    expect(find.byType(FormPage), findsNothing);
  });

  testWidgets('a tap outside the card closes it', (tester) async {
    await _open(tester, const Size(1200, 800));

    await tester.tapAt(const Offset(20, 20));
    await tester.pumpAndSettle();

    expect(find.byType(FormPage), findsNothing);
  });

  testWidgets('a tap outside goes to the form when it takes the dismiss', (
    tester,
  ) async {
    var asked = 0;
    await _open(
      tester,
      const Size(1200, 800),
      form: _Form(onDismiss: () async => asked++),
    );

    await tester.tapAt(const Offset(20, 20));
    await tester.pumpAndSettle();

    expect(asked, 1);
    expect(find.byType(FormPage), findsOneWidget);
  });

  group('the form body clears the sheet bar', () {
    // The snap sheet scales its content, so clearance is judged against
    // the bar's own rects rather than the unscaled bar height.
    void expectClearOfBar(WidgetTester tester, Finder content) {
      final rect = tester.getRect(content);
      final barRects = [
        tester.getRect(find.text('Form').last),
        tester.getRect(find.byTooltip('Save')),
        tester.getRect(find.byTooltip('Close')),
      ];
      for (final barRect in barRects) {
        expect(
          rect.overlaps(barRect),
          isFalse,
          reason: 'content overlaps the sheet bar',
        );
      }
      final barBottom = barRects
          .map((rect) => rect.bottom)
          .reduce((a, b) => a > b ? a : b);
      expect(
        rect.top - barBottom,
        greaterThanOrEqualTo(4),
        reason: 'content starts under the sheet bar',
      );
    }

    testWidgets('a bare field sits below the bar, text unclipped', (
      tester,
    ) async {
      await _open(tester, const Size(390, 844), form: const _BareFieldForm());

      expectClearOfBar(tester, find.byType(TextFormField));
      final field = tester.getRect(find.byType(TextFormField));
      final editable = tester.getRect(find.byType(EditableText));
      expect(field.contains(editable.topLeft), isTrue);
      expect(field.contains(editable.bottomRight), isTrue);
    });

    testWidgets('a bare field sits below the bar in dark mode', (tester) async {
      await _open(
        tester,
        const Size(390, 844),
        form: const _BareFieldForm(),
        themeMode: ThemeMode.dark,
      );

      expectClearOfBar(tester, find.byType(TextFormField));
    });

    testWidgets('a first section sits below the bar', (tester) async {
      await _open(tester, const Size(390, 844));

      expectClearOfBar(tester, find.byType(FormRow));
    });

    testWidgets('a refused save banner sits below the bar', (tester) async {
      await _open(
        tester,
        const Size(390, 844),
        form: const _BareFieldForm(error: 'Not a number.'),
      );

      expectClearOfBar(tester, find.text('Not a number.'));
      expectClearOfBar(tester, find.byType(TextFormField));
    });

    testWidgets('the keyboard covers neither the field nor the save check', (
      tester,
    ) async {
      await _open(tester, const Size(390, 844), form: const _BareFieldForm());
      tester.view.viewInsets = const FakeViewPadding(bottom: 320);
      addTearDown(tester.view.resetViewInsets);
      await tester.pumpAndSettle();

      const keyboardTop = 844 - 320;
      expect(
        tester.getRect(find.byType(TextFormField)).bottom,
        lessThanOrEqualTo(keyboardTop + 0.5),
      );
      expect(
        tester.getRect(find.byTooltip('Save')).bottom,
        lessThanOrEqualTo(keyboardTop + 0.5),
      );
      expectClearOfBar(tester, find.byType(TextFormField));
    });
  });
}
