import 'package:casttime/app/presentation/util/load_status.dart';
import 'package:casttime/core/failure/app_failure.dart';
import 'package:casttime/features/location/domain/model/location.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MapState {
  final List<Location> searchLocations;
  final List<Location> locations;
  final Location? selectedLocation;
  final String searchQuery;
  final DateTime startDate;
  final DateTime endDate;
  final RangeValues rangeValues;
  final LatLng? currentPosition;
  final LatLng? tapPosition;
  final String? geoAddress;
  final int recenterRequestId;
  final LatLngBounds bounds;
  final double zoom;
  final LoadStatus status;
  final AppFailure? failure;
  final int selectionRequestId;

  const MapState({
    required this.searchLocations,
    required this.locations,
    required this.selectedLocation,
    required this.searchQuery,
    required this.startDate,
    required this.endDate,
    required this.rangeValues,
    required this.currentPosition,
    required this.tapPosition,
    required this.geoAddress,
    required this.bounds,
    required this.zoom,
    this.recenterRequestId = 0,
    this.selectionRequestId = 0,
    this.status = LoadStatus.initial,
    this.failure,
  });

  factory MapState.initial() {
    final now = DateTime.now();

    return MapState(
      searchLocations: [],
      locations: [],
      selectedLocation: null,
      searchQuery: '',
      startDate: now,
      endDate: now.add(Duration(days: 1)),
      rangeValues: RangeValues(0, 4),
      currentPosition: null, // Deutschland
      tapPosition: null,
      geoAddress: null,
      bounds: LatLngBounds(LatLng(51.1657, 10.4515), LatLng(51.1657, 10.4515)),
      zoom: 6,
    );
  }

  MapState copyWith({
    List<Location>? searchLocations,
    List<Location>? locations,
    Location? selectedLocation,
    bool clearSelectedLocation = false,
    String? searchQuery,
    DateTime? startDate,
    DateTime? endDate,
    RangeValues? rangeValues,
    LatLng? currentPosition,
    LatLng? tapPosition,
    String? geoAddress,
    int? recenterRequestId,
    LatLngBounds? bounds,
    double? zoom,
    LoadStatus? status,
    AppFailure? failure,
    bool clearFailure = false,
    int? selectionRequestId,
  }) {
    return MapState(
      searchLocations: searchLocations ?? this.searchLocations,
      locations: locations ?? this.locations,
      selectedLocation: clearSelectedLocation
          ? null
          : selectedLocation ?? this.selectedLocation,
      searchQuery: searchQuery ?? this.searchQuery,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      rangeValues: rangeValues ?? this.rangeValues,
      currentPosition: currentPosition ?? this.currentPosition,
      tapPosition: tapPosition ?? this.tapPosition,
      geoAddress: geoAddress ?? this.geoAddress,
      recenterRequestId: recenterRequestId ?? this.recenterRequestId,
      bounds: bounds ?? this.bounds,
      zoom: zoom ?? this.zoom,
      status: status ?? this.status,
      failure: clearFailure ? null : failure ?? this.failure,
      selectionRequestId: selectionRequestId ?? this.selectionRequestId,
    );
  }
}
