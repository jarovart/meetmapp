// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:casttime/app/di/modules/logger_module.dart' as _i186;
import 'package:casttime/app/di/modules/network_module.dart' as _i585;
import 'package:casttime/app/di/modules/storage_module.dart' as _i587;
import 'package:casttime/app/presentation/banner/appbanner_cubit.dart' as _i711;
import 'package:casttime/app/presentation/cubit/app_busy_cubit.dart' as _i975;
import 'package:casttime/app/presentation/cubit/edit_bar_cubit.dart' as _i134;
import 'package:casttime/app/presentation/cubit/profile_section_cubit.dart'
    as _i337;
import 'package:casttime/core/failure/api_failure_mapper.dart' as _i993;
import 'package:casttime/core/failure/geolocation_failure_mapper.dart' as _i455;
import 'package:casttime/core/network/auth_interceptor.dart' as _i938;
import 'package:casttime/core/network/logging_interceptor.dart' as _i994;
import 'package:casttime/core/storage/preferences_repository.dart' as _i297;
import 'package:casttime/core/storage/secure_token_storage.dart' as _i137;
import 'package:casttime/core/storage/token_storage.dart' as _i511;
import 'package:casttime/features/auth/data/api/auth_api.dart' as _i401;
import 'package:casttime/features/auth/data/repository/auth_repository_impl.dart'
    as _i17;
import 'package:casttime/features/auth/domain/repository/auth_repository.dart'
    as _i357;
import 'package:casttime/features/auth/presentation/cubit/auth_cubit.dart'
    as _i713;
import 'package:casttime/features/image/data/api/image_api.dart' as _i606;
import 'package:casttime/features/image/domain/service/image_compressor_service.dart'
    as _i796;
import 'package:casttime/features/image/domain/service/image_loader_service.dart'
    as _i1041;
import 'package:casttime/features/info/data/api/info_api.dart' as _i248;
import 'package:casttime/features/info/data/service/info_service_impl.dart'
    as _i559;
import 'package:casttime/features/info/domain/service/info_service.dart'
    as _i1030;
import 'package:casttime/features/info/presentation/bloc/info_bloc.dart'
    as _i144;
import 'package:casttime/features/location/data/api/geocoding_api.dart' as _i86;
import 'package:casttime/features/location/data/api/location_api.dart' as _i507;
import 'package:casttime/features/location/data/api/place_api.dart' as _i8;
import 'package:casttime/features/location/data/repository/geocoding_repository_impl.dart'
    as _i466;
import 'package:casttime/features/location/data/repository/location_repository_impl.dart'
    as _i113;
import 'package:casttime/features/location/data/repository/place_repository_impl.dart'
    as _i256;
import 'package:casttime/features/location/data/service/location_service_impl.dart'
    as _i449;
import 'package:casttime/features/location/data/service/navigation_service_impl.dart'
    as _i953;
import 'package:casttime/features/location/data/service/place_service_impl.dart'
    as _i881;
import 'package:casttime/features/location/domain/model/location.dart' as _i96;
import 'package:casttime/features/location/domain/repositoryinterface/geocoding_repository.dart'
    as _i493;
import 'package:casttime/features/location/domain/repositoryinterface/location_repository.dart'
    as _i310;
import 'package:casttime/features/location/domain/repositoryinterface/place_repository.dart'
    as _i702;
import 'package:casttime/features/location/domain/serviceinterface/location_service.dart'
    as _i283;
import 'package:casttime/features/location/domain/serviceinterface/navigation_service.dart'
    as _i407;
import 'package:casttime/features/location/domain/serviceinterface/place_service.dart'
    as _i911;
import 'package:casttime/features/location/domain/util/location_bounds_calculator.dart'
    as _i794;
import 'package:casttime/features/location/presentation/bloc/location_bloc.dart'
    as _i370;
import 'package:casttime/features/location/presentation/bloc/location_create_bloc.dart'
    as _i190;
import 'package:casttime/features/location/presentation/bloc/location_edit_bloc.dart'
    as _i549;
import 'package:casttime/features/location/presentation/bloc/location_list_bloc.dart'
    as _i221;
import 'package:casttime/features/location/presentation/bloc/my_locations_bloc.dart'
    as _i582;
import 'package:casttime/features/location/presentation/bloc/place_suggestion_cubit.dart'
    as _i267;
import 'package:casttime/features/location/presentation/util/sheet_size_memory.dart'
    as _i223;
import 'package:casttime/features/map/data/service/location_permission_service_impl.dart'
    as _i977;
import 'package:casttime/features/map/domain/service/location_permission_service.dart'
    as _i418;
import 'package:casttime/features/map/presentation/bloc/map_bloc.dart' as _i197;
import 'package:casttime/features/profile/data/api/user_profile_api.dart'
    as _i718;
import 'package:casttime/features/profile/data/repository/user_profile_repository_impl.dart'
    as _i266;
import 'package:casttime/features/profile/data/service/user_profile_service_impl.dart'
    as _i732;
import 'package:casttime/features/profile/domain/model/location_list_type.dart'
    as _i607;
import 'package:casttime/features/profile/domain/repository/user_profile_repository.dart'
    as _i78;
import 'package:casttime/features/profile/domain/service/user_profile_service.dart'
    as _i714;
import 'package:casttime/features/profile/presentation/bloc/profile_edit_bloc.dart'
    as _i560;
import 'package:casttime/features/profile/presentation/bloc/user_profile_bloc.dart'
    as _i995;
import 'package:casttime/features/profile/presentation/bloc/user_search_bloc.dart'
    as _i576;
import 'package:casttime/features/profile/presentation/cubit/created_locations_cubit.dart'
    as _i583;
import 'package:casttime/features/profile/presentation/cubit/joined_locations_cubit.dart'
    as _i660;
import 'package:casttime/features/profile/presentation/cubit/liked_locations_cubit.dart'
    as _i288;
import 'package:casttime/features/profile/presentation/cubit/location_list_cubit.dart'
    as _i182;
import 'package:casttime/features/profile/presentation/cubit/my_profile_cubit.dart'
    as _i715;
import 'package:casttime/features/setting/data/api/settings_api.dart' as _i871;
import 'package:casttime/features/setting/data/repository/settings_repository_impl.dart'
    as _i226;
import 'package:casttime/features/setting/domain/repository/settings_repository.dart'
    as _i287;
import 'package:casttime/features/setting/presentation/bloc/settings_form_bloc.dart'
    as _i207;
import 'package:casttime/features/setting/presentation/cubit/app_settings_cubit.dart'
    as _i101;
import 'package:dio/dio.dart' as _i361;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:latlong2/latlong.dart' as _i9;
import 'package:logger/logger.dart' as _i974;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final storageModule = _$StorageModule();
    final loggerModule = _$LoggerModule();
    final networkModule = _$NetworkModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => storageModule.sharedPreferences,
      preResolve: true,
    );
    gh.lazySingleton<_i974.Logger>(() => loggerModule.logger());
    gh.lazySingleton<_i558.FlutterSecureStorage>(
      () => storageModule.provideFlutterSecureStorage(),
    );
    gh.lazySingleton<_i711.AppBannerCubit>(() => _i711.AppBannerCubit());
    gh.lazySingleton<_i975.AppBusyCubit>(() => _i975.AppBusyCubit());
    gh.lazySingleton<_i134.EditBarCubit>(() => _i134.EditBarCubit());
    gh.lazySingleton<_i337.ProfileSectionCubit>(
      () => _i337.ProfileSectionCubit(),
    );
    gh.lazySingleton<_i994.LoggingInterceptor>(
      () => _i994.LoggingInterceptor(),
    );
    gh.lazySingleton<_i796.ImageCompressorService>(
      () => const _i796.ImageCompressorService(),
    );
    gh.lazySingleton<_i794.LocationBoundsCalculator>(
      () => const _i794.LocationBoundsCalculator(),
    );
    gh.lazySingleton<_i223.SheetSizeMemory>(() => _i223.SheetSizeMemory());
    gh.lazySingleton<_i361.Dio>(
      () => networkModule.provideImagesDio(),
      instanceName: 'images',
    );
    gh.lazySingleton<_i361.Dio>(
      () => networkModule.provideGeocodingDio(),
      instanceName: 'geocoding',
    );
    gh.lazySingleton<_i407.NavigationService>(
      () => _i953.NavigationServiceImpl(),
    );
    gh.lazySingleton<_i86.GeocodingApi>(
      () => networkModule.provideGeocodingApi(
        gh<_i361.Dio>(instanceName: 'geocoding'),
      ),
    );
    gh.lazySingleton<_i297.PreferencesRepository>(
      () => _i297.PreferencesRepository(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i993.ApiFailureMapper>(
      () => _i993.ApiFailureMapper(gh<_i974.Logger>()),
    );
    gh.lazySingleton<_i455.LocationFailureMapper>(
      () => _i455.LocationFailureMapper(gh<_i974.Logger>()),
    );
    gh.lazySingleton<_i1041.ImageLoaderService>(
      () => _i1041.ImageLoaderService(gh<_i361.Dio>(instanceName: 'images')),
    );
    gh.lazySingleton<_i361.Dio>(
      () => networkModule.plainDio(gh<_i994.LoggingInterceptor>()),
      instanceName: 'noAuth',
    );
    gh.lazySingleton<_i511.TokenStorage>(
      () => _i137.SecureTokenStorage(gh<_i558.FlutterSecureStorage>()),
    );
    gh.lazySingleton<_i418.LocationPermissionService>(
      () =>
          _i977.GeolocatorPermissionService(gh<_i455.LocationFailureMapper>()),
    );
    gh.lazySingleton<_i938.AuthInterceptor>(
      () => _i938.AuthInterceptor(
        gh<_i511.TokenStorage>(),
        gh<_i361.Dio>(instanceName: 'noAuth'),
      ),
    );
    gh.lazySingleton<_i493.GeocodingRepository>(
      () => _i466.GeocodingRepositoryImpl(
        gh<_i86.GeocodingApi>(),
        gh<_i993.ApiFailureMapper>(),
      ),
    );
    gh.lazySingleton<_i401.AuthApi>(
      () => networkModule.authApi(gh<_i361.Dio>(instanceName: 'noAuth')),
    );
    gh.lazySingleton<_i357.AuthRepository>(
      () => _i17.AuthRepositoryImpl(
        gh<_i401.AuthApi>(),
        gh<_i993.ApiFailureMapper>(),
        gh<_i511.TokenStorage>(),
      ),
    );
    gh.lazySingleton<_i361.Dio>(
      () => networkModule.dio(
        gh<_i938.AuthInterceptor>(),
        gh<_i994.LoggingInterceptor>(),
      ),
    );
    gh.lazySingleton<_i507.LocationApi>(
      () => networkModule.provideLocationApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i718.UserProfileApi>(
      () => networkModule.provideProfileApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i8.PlaceApi>(
      () => networkModule.providePlaceApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i248.InfoApi>(
      () => networkModule.provideInfoApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i871.SettingsApi>(
      () => networkModule.provideSettingsApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i606.ImageApi>(
      () => networkModule.provideImageApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i713.AuthCubit>(
      () =>
          _i713.AuthCubit(gh<_i357.AuthRepository>(), gh<_i511.TokenStorage>()),
    );
    gh.lazySingleton<_i287.SettingsRepository>(
      () => _i226.SettingsRepositoryImpl(
        gh<_i871.SettingsApi>(),
        gh<_i993.ApiFailureMapper>(),
      ),
    );
    gh.lazySingleton<_i1030.InfoService>(
      () => _i559.InfoServiceImpl(
        gh<_i248.InfoApi>(),
        gh<_i993.ApiFailureMapper>(),
      ),
    );
    gh.lazySingleton<_i702.PlaceRepository>(
      () => _i256.PlaceRepositoryImpl(
        gh<_i8.PlaceApi>(),
        gh<_i993.ApiFailureMapper>(),
      ),
    );
    gh.lazySingleton<_i101.AppSettingsCubit>(
      () => _i101.AppSettingsCubit(
        gh<_i713.AuthCubit>(),
        gh<_i287.SettingsRepository>(),
        gh<_i297.PreferencesRepository>(),
      ),
    );
    gh.lazySingleton<_i78.UserProfileRepository>(
      () => _i266.UserProfileRepositoryImpl(
        gh<_i718.UserProfileApi>(),
        gh<_i993.ApiFailureMapper>(),
      ),
    );
    gh.lazySingleton<_i310.LocationRepository>(
      () => _i113.LocationRepositoryImpl(
        gh<_i507.LocationApi>(),
        gh<_i606.ImageApi>(),
        gh<_i993.ApiFailureMapper>(),
      ),
    );
    gh.lazySingleton<_i911.PlaceService>(
      () => _i881.PlaceServiceImpl(gh<_i702.PlaceRepository>()),
    );
    gh.factory<_i267.PlaceSuggestionCubit>(
      () => _i267.PlaceSuggestionCubit(gh<_i911.PlaceService>()),
    );
    gh.factory<_i144.InfoBloc>(() => _i144.InfoBloc(gh<_i1030.InfoService>()));
    gh.factory<_i207.SettingsFormBloc>(
      () => _i207.SettingsFormBloc(
        gh<_i713.AuthCubit>(),
        gh<_i101.AppSettingsCubit>(),
        gh<_i287.SettingsRepository>(),
        gh<_i297.PreferencesRepository>(),
      ),
    );
    gh.factory<_i576.UserSearchBloc>(
      () => _i576.UserSearchBloc(gh<_i78.UserProfileRepository>()),
    );
    gh.lazySingleton<_i283.LocationService>(
      () => _i449.LocationServiceImpl(
        gh<_i310.LocationRepository>(),
        gh<_i493.GeocodingRepository>(),
        gh<_i418.LocationPermissionService>(),
        gh<_i455.LocationFailureMapper>(),
      ),
    );
    gh.factoryParam<_i370.LocationBloc, _i96.Location, dynamic>(
      (initialLocation, _) =>
          _i370.LocationBloc(gh<_i283.LocationService>(), initialLocation),
    );
    gh.lazySingleton<_i714.UserProfileService>(
      () => _i732.UserProfileServiceImpl(gh<_i78.UserProfileRepository>()),
    );
    gh.lazySingleton<_i715.MyProfileCubit>(
      () => _i715.MyProfileCubit(
        gh<_i78.UserProfileRepository>(),
        gh<_i713.AuthCubit>(),
      ),
    );
    gh.factoryParam<_i549.LocationEditBloc, int, dynamic>(
      (locationId, _) => _i549.LocationEditBloc(
        gh<_i310.LocationRepository>(),
        gh<_i1041.ImageLoaderService>(),
        gh<_i796.ImageCompressorService>(),
        gh<_i975.AppBusyCubit>(),
        locationId,
      ),
    );
    gh.lazySingleton<_i582.MyLocationsBloc>(
      () => _i582.MyLocationsBloc(
        gh<_i310.LocationRepository>(),
        gh<_i713.AuthCubit>(),
      ),
    );
    gh.factory<_i221.LocationSearchBloc>(
      () => _i221.LocationSearchBloc(
        gh<_i283.LocationService>(),
        gh<_i794.LocationBoundsCalculator>(),
      ),
    );
    gh.factoryParam<_i182.LocationListCubit, String, _i607.LocationListType>(
      (username, listType) => _i182.LocationListCubit(
        gh<_i714.UserProfileService>(),
        username,
        listType,
      ),
    );
    gh.factory<_i995.UserProfileBloc>(
      () => _i995.UserProfileBloc(gh<_i714.UserProfileService>()),
    );
    gh.factoryParam<_i190.LocationCreateBloc, _i9.LatLng?, String?>(
      (position, initialAddress) => _i190.LocationCreateBloc(
        gh<_i310.LocationRepository>(),
        gh<_i796.ImageCompressorService>(),
        gh<_i713.AuthCubit>(),
        gh<_i975.AppBusyCubit>(),
        gh<_i283.LocationService>(),
        position,
        initialAddress,
      ),
    );
    gh.lazySingleton<_i197.MapBloc>(
      () => _i197.MapBloc(
        gh<_i283.LocationService>(),
        gh<_i418.LocationPermissionService>(),
      ),
    );
    gh.factory<_i560.ProfileEditBloc>(
      () => _i560.ProfileEditBloc(
        gh<_i78.UserProfileRepository>(),
        gh<_i796.ImageCompressorService>(),
        gh<_i715.MyProfileCubit>(),
        gh<_i975.AppBusyCubit>(),
      ),
    );
    gh.factoryParam<_i583.CreatedLocationsCubit, String, dynamic>(
      (username, _) =>
          _i583.CreatedLocationsCubit(gh<_i714.UserProfileService>(), username),
    );
    gh.factoryParam<_i660.JoinedLocationsCubit, String, dynamic>(
      (username, _) =>
          _i660.JoinedLocationsCubit(gh<_i714.UserProfileService>(), username),
    );
    gh.factoryParam<_i288.LikedLocationsCubit, String, dynamic>(
      (username, _) =>
          _i288.LikedLocationsCubit(gh<_i714.UserProfileService>(), username),
    );
    return this;
  }
}

class _$StorageModule extends _i587.StorageModule {}

class _$LoggerModule extends _i186.LoggerModule {}

class _$NetworkModule extends _i585.NetworkModule {}
