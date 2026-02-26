import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '/utils/constants/k_colors.dart';
import '/utils/constants/k_routes.dart';
import '../../../components/appbars/wit_appbar.dart';
import '../../../components/screen_wrapper.dart';

class HomeScreen extends HookConsumerWidget {
  static const id = KRoutes.homeScreen;
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ScrollController scroll = useScrollController();

    return Scaffold(
      appBar: WitAppBar(
        shouldBack: false,
        title: "Hi User",
      ),
      body: RefreshIndicator(
        color: KColors.primaryColor,
        onRefresh: () async {},
        child: RawScrollbar(
          thumbColor: KColors.grey600,
          controller: scroll,
          child: CustomScrollView(
            controller: scroll,
            slivers: <Widget>[
              SliverToBoxAdapter(
                child: ScreenWrapper(
                  emptyMessage: "",
                  isFetching: false,
                  isEmpty: false,
                  child: SizedBox.shrink(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
