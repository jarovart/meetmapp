import 'package:casttime/app/di/injection.dart';
import 'package:casttime/app/localization/l10n_extension.dart';
import 'package:casttime/app/navigation/widgets/back_bar.dart';
import 'package:casttime/app/navigation/widgets/dock_container.dart';
import 'package:casttime/features/profile/domain/model/location_list_type.dart';
import 'package:casttime/features/profile/domain/model/user_profile.dart';
import 'package:casttime/features/profile/presentation/cubit/created_locations_cubit.dart';
import 'package:casttime/features/profile/presentation/cubit/joined_locations_cubit.dart';
import 'package:casttime/features/profile/presentation/cubit/liked_locations_cubit.dart';
import 'package:casttime/features/profile/presentation/widgets/profile_body.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileScaffold extends StatelessWidget {
  const ProfileScaffold({
    required this.profile,
    required this.isMyProfile,
    required this.showBackBar,
    required this.onRefreshProfile,
  });

  final UserProfile profile;
  final bool isMyProfile;
  final bool showBackBar;
  final Future<void> Function() onRefreshProfile;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final tabCount = isMyProfile ? 3 : 2;
    final content = ProfileBody(
      profile: profile,
      isMyProfile: isMyProfile,
      onRefreshProfile: onRefreshProfile,
    );

    return DefaultTabController(
      length: tabCount,
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => getIt<CreatedLocationsCubit>(
              param1: profile.username,
              param2: LocationListType.created,
            )..load(),
          ),
          BlocProvider(
            create: (_) => getIt<JoinedLocationsCubit>(
              param1: profile.username,
              param2: LocationListType.joined,
            )..load(),
          ),
          if (isMyProfile)
            BlocProvider(
              create: (_) => getIt<LikedLocationsCubit>(
                param1: profile.username,
                param2: LocationListType.liked,
              )..load(),
            ),
        ],
        child: showBackBar
            ? Scaffold(
                extendBody: true,
                bottomNavigationBar: DockContainer(
                  child: BackBarRow(title: profile.username),
                ),
                body: content,
              )
            : Scaffold(
                appBar: AppBar(title: Text(l10n.profileOf(profile.username))),
                body: content,
              ),
      ),
    );
  }
}
