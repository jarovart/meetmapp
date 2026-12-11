import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:casttime/app/presentation/util/load_status.dart';
import 'package:casttime/core/result/app_result.dart';
import 'package:casttime/features/location/domain/model/location.dart';
import 'package:casttime/features/location/domain/serviceinterface/location_service.dart';
import 'package:casttime/features/map/domain/service/location_permission_service.dart';
import 'package:casttime/features/map/presentation/bloc/map_event.dart';
import 'package:casttime/features/map/presentation/bloc/map_state.dart';
import 'package:material_ui/material_ui.dart';
import 'package:geolocator/geolocator.dart';
import 'package:injectable/injectable.dart';
import 'package:latlong2/latlong.dart';

@lazySingleton
class MapBloc extends Bloc<MapEvent, MapState> {
  final LocationService locationService;
  final LocationPermissionService permissionService;
  StreamSubscription<LatLng>? _positionSubscription;
  Timer? _searchDebounce;

  MapBloc(this.locationService, this.permissionService)
    : super(MapState.initial()) {
    on<MapStarted>(_onMapStarted);
    on<MapPositionUpdated>(_onPositionUpdated);
    on<MapBoundsChanged>(_onBoundsChanged);
    on<MapSliderChanged>(_onSliderChanged);
    on<MapSearchChanged>(_onSearchChanged);
    on<MapSearchQueryDebounced>(_onSearchQueryDebounced);
    on<MapLocationSelected>(_onLocationSelected);
    on<MapLocationDeselected>(_onLocationDeselected);
    on<MapGeoLocationChanged>(_onGeoLocationChanged);
    on<MapCreateLocation>(_onLocationCreatedLongTapped);
  }

  Future<void> _onMapStarted(MapStarted event, Emitter<MapState> emit) async {
    final permissionResult = await permissionService.requestPermission();
    debugPrint('onMapStarted: permission result = $permissionResult');

    _positionSubscription?.cancel();
    _positionSubscription = locationService.watchCurrentPosition().listen(
      (currentPosition) =>
          add(MapPositionUpdated(currentPosition: currentPosition)),
    );

    switch (permissionResult) {
      case Success<LocationPermission>():
        add(MapGeoLocationChanged());
      case Failure<LocationPermission>(:final failure):
        emit(
          state.copyWith(status: LoadStatus.failure, failure: failure),
        ); // abgelehnt, bei Welt-Zoom bleiben
    }
  }

  void _onPositionUpdated(MapPositionUpdated event, Emitter<MapState> emit) {
    emit(state.copyWith(currentPosition: event.currentPosition));
  }

  Future<void> _onGeoLocationChanged(
    MapGeoLocationChanged event,
    Emitter<MapState> emit,
  ) async {
    debugPrint('onGeoLocationChanged: fetching position');
    final positionResult = await locationService.getCurrentPosition();
    debugPrint('onGeoLocationChanged: position result = $positionResult');
    switch (positionResult) {
      case Success<LatLng>(:final data):
        debugPrint('onGeoLocationChanged: emitting currentPosition = $data');
        emit(
          state.copyWith(
            currentPosition: data,
            recenterRequestId: state.recenterRequestId + 1,
            zoom: 13,
          ),
        );
      case Failure<LatLng>(:final failure):
        debugPrint('onGeoLocationChanged: FAILED to get position');
        emit(state.copyWith(status: LoadStatus.failure, failure: failure));
    }
  }

  Future<void> _onBoundsChanged(
    MapBoundsChanged event,
    Emitter<MapState> emit,
  ) async {
    emit(
      state.copyWith(
        bounds: event.bounds,
        zoom: event.zoom,
        clearFailure: true,
      ),
    );

    final result = await locationService.fetchLocationsWithDateRange(
      event.bounds,
      state.startDate,
      state.endDate,
    );

    switch (result) {
      case Success<List<Location>>(:final data):
        emit(
          state.copyWith(
            status: LoadStatus.success,
            locations: data,
            clearFailure: true,
          ),
        );
      case Failure<List<Location>>(:final failure):
        emit(state.copyWith(status: LoadStatus.failure, failure: failure));
    }
  }

  void _onSearchChanged(MapSearchChanged event, Emitter<MapState> emit) {
    emit(state.copyWith(searchQuery: event.query));
    _searchDebounce?.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: 350), () {
      if (!isClosed) add(MapSearchQueryDebounced(event.query));
    });
  }

  Future<void> _onSearchQueryDebounced(
    MapSearchQueryDebounced event,
    Emitter<MapState> emit,
  ) async {
    if (event.query.isEmpty) {
      emit(
        state.copyWith(status: LoadStatus.initial, searchLocations: const []),
      );
      return;
    }
    emit(state.copyWith(status: LoadStatus.loading, clearFailure: true));
    final result = await locationService.searchLocations(event.query);
    switch (result) {
      case Success<List<Location>>(:final data):
        emit(
          state.copyWith(
            status: LoadStatus.success,
            searchLocations: data,
            clearFailure: true,
          ),
        );
      case Failure<List<Location>>(:final failure):
        emit(state.copyWith(status: LoadStatus.failure, failure: failure));
    }
  }

  Future<void> _onSliderChanged(
    MapSliderChanged event,
    Emitter<MapState> emit,
  ) async {
    emit(
      state.copyWith(
        startDate: event.startDate,
        endDate: event.endDate,
        rangeValues: event.rangeValues,
        status: LoadStatus.loading,
        clearFailure: true,
      ),
    );

    final result = await locationService.fetchLocationsWithDateRange(
      event.bounds,
      event.startDate,
      event.endDate,
    );
    switch (result) {
      case Success<List<Location>>(:final data):
        emit(
          state.copyWith(
            status: LoadStatus.success,
            locations: data,
            clearFailure: true,
          ),
        );
      case Failure<List<Location>>(:final failure):
        emit(state.copyWith(status: LoadStatus.failure, failure: failure));
    }
  }

  void _onLocationSelected(MapLocationSelected event, Emitter<MapState> emit) {
    if (event.newCreatedLocation) {
      emit(
        state.copyWith(
          selectedLocation: event.location,
          locations: [...state.locations, event.location],
          zoom: event.zoom,
          selectionRequestId: state.selectionRequestId + 1,
        ),
      );
    } else {
      emit(state.copyWith(selectedLocation: event.location, zoom: event.zoom));
    }
  }

  void _onLocationDeselected(
    MapLocationDeselected event,
    Emitter<MapState> emit,
  ) {
    emit(
      state.copyWith(clearSelectedLocation: true),
    ); //mapViewController.closeSearch();
  }

  @override
  Future<void> close() {
    _searchDebounce?.cancel();
    _positionSubscription?.cancel();
    return super.close();
  }

  void _onLocationCreatedLongTapped(
    MapCreateLocation event,
    Emitter<MapState> emit,
  ) async {
    emit(
      state.copyWith(
        status: LoadStatus.initial,
        tapPosition: null,
        geoAddress: null,
        failure: null,
      ),
    );

    final geoAddress = await locationService.reverseGeocodeOSM(
      event.tapPosition,
    );
    String? geoAddressString;
    if (geoAddress case Failure<Location>(:final failure)) {
      debugPrint(
        'onLocationCreatedLongTapped: reverse geocode failed: $failure',
      );
    } else {
      geoAddressString = (geoAddress as Success<String?>).data;
    }
    emit(
      state.copyWith(
        status: LoadStatus.success,
        tapPosition: event.tapPosition,
        geoAddress: geoAddressString,
        clearFailure: true,
      ),
    );
  }
}
