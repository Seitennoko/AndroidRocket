import 'package:fl_clash/enum/enum.dart';
import 'package:fl_clash/providers/providers.dart';
import 'package:fl_clash/state.dart';
import 'package:fl_clash/views/dashboard/dashboard.dart';
import 'package:fl_clash/views/dashboard/widgets/widgets.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/test_app.dart';
import '../../helpers/test_profiles.dart';

/// The Shadowrocket home is a fixed layout: card editing is gone on
/// every form factor, so no edit entry or editor ever appears.
void main() {
  late ProviderContainer container;

  setUp(() {
    container = ProviderContainer(
      overrides: [profilesProvider.overrideWith(TestProfiles.new)],
    );
    globalState.container = container;
  });

  tearDown(() => container.dispose());

  Future<void> pumpDashboard(
    WidgetTester tester, {
    SupportPlatform platform = SupportPlatform.Android,
    Size size = const Size(412, 1400),
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    container.read(viewSizeProvider.notifier).value = size;

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: TestApp(child: DashboardView(platform: platform)),
      ),
    );
    await tester.pump();
  }

  Future<void> teardown(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 5));
  }

  testWidgets('a portrait phone gets the fixed home without an edit mode', (
    tester,
  ) async {
    await pumpDashboard(tester);

    expect(find.text('RocketClash'), findsOneWidget);
    expect(find.byTooltip('Edit dashboard'), findsNothing);

    await teardown(tester);
  });

  testWidgets('a landscape phone gets the fixed grid without an edit mode', (
    tester,
  ) async {
    await pumpDashboard(tester, size: const Size(915, 412));

    expect(find.byTooltip('Edit dashboard'), findsNothing);
    expect(find.byType(OutboundModeBar), findsOneWidget);

    await teardown(tester);
  });

  testWidgets('the desktop grid keeps its fixed layout without an edit mode', (
    tester,
  ) async {
    await pumpDashboard(
      tester,
      platform: SupportPlatform.MacOS,
      size: const Size(1220, 900),
    );

    expect(find.byTooltip('Edit dashboard'), findsNothing);

    await teardown(tester);
  });
}
