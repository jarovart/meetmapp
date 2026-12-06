import 'package:casttime/app/navigation/widgets/app_bottom_bar.dart';
import 'package:casttime/app/presentation/banner/appbottom_banner.dart';
import 'package:casttime/app/presentation/cubit/app_busy_cubit.dart';
import 'package:casttime/app/presentation/cubit/app_busy_state.dart';
import 'package:casttime/app/presentation/widget/upload_overlay_widget.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class MainNavigationShell extends StatelessWidget {
  const MainNavigationShell({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final width = MediaQuery.of(context).size.width;
    final dockWidth = width >= 700 ? 520.0 : width - 24;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      extendBody: true,
      body: Stack(
        children: [
          GestureDetector(
            onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
            behavior: HitTestBehavior.opaque,
            child: navigationShell, // ← hier herum
          ),
          BlocBuilder<AppBusyCubit, AppBusyState>(
            builder: (context, AppBusyState state) => state.isBusy
                ? UploadOverlay(messageKey: state.messageKey)
                : const SizedBox.shrink(),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(12, 0, 12, 12),
        child: Align(
          alignment: Alignment.bottomCenter,
          child: SizedBox(
            width: dockWidth,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              decoration: BoxDecoration(
                color: colors.surface.withValues(alpha: 0.66),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: colors.outlineVariant),
                boxShadow: [
                  if (Theme.of(context).brightness != Brightness.dark)
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.16),
                      blurRadius: 24,
                      offset: const Offset(0, 10),
                    ),
                ],
              ),
              child: Column(
                key: null,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const AppBottomBanner(),
                  AppBottomBar(navigationShell: navigationShell),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
