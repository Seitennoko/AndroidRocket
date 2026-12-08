import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/enum/enum.dart';
import 'package:fl_clash/views/dashboard/layout.dart';
import 'package:fl_clash/views/dashboard/style.dart';
import 'package:fl_clash/views/dashboard/widgets/widgets.dart';
import 'package:fl_clash/widgets/widgets.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The 資料 tab: connection status and service reachability, moved
/// off the home page.
class ShadowDataView extends ConsumerWidget {
  const ShadowDataView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      barBackgroundColor: shadowBarBlue,
      title: PageLabel.data.label,
      body: CustomScrollView(
        slivers: [
          SliverLayoutBuilder(
            builder: (context, constraints) {
              final side = dashboardMobileSideOf(constraints.crossAxisExtent);
              return SliverPadding(
                padding: EdgeInsets.fromLTRB(
                  side,
                  context.contentTopPadding,
                  side,
                  24 + context.bottomInset,
                ),
                sliver: const SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: 16,
                    children: [
                      RepaintBoundary(child: CurrentOutboundCard()),
                      RepaintBoundary(child: ServiceStatusCard(columns: 1)),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
