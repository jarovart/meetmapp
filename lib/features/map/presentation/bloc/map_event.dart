import 'package:casttime/features/location/domain/model/location.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

sealed class MapEvent {}

class MapStarted extends MapEvent {}

class MapBoundsChanged extends MapEvent {
  final LatLngBounds bounds;
  final double? zoom;

  MapBoundsChanged({required this.bounds, this.zoom});
}

class MapPositionUpdated extends MapEvent {
  final LatLng currentPosition;

  MapPositionUpdated({required this.currentPosition});
}

class MapSearchChanged extends MapEvent {
  final String query;

  MapSearchChanged(this.query);
}

class MapSliderChanged extends MapEvent {
  final LatLngBounds bounds;
  final RangeValues rangeValues;
  final DateTime startDate;
  final DateTime endDate;

  MapSliderChanged({
    required this.bounds,
    required this.rangeValues,
    required this.startDate,
    required this.endDate,
  });
}

class MapSearchQueryDebounced extends MapEvent {
  final String query;

  MapSearchQueryDebounced(this.query);
}

class MapLocationSelected extends MapEvent {
  final Location location;
  final double? zoom;
  final bool newCreatedLocation;

  MapLocationSelected(
    this.location, {
    this.zoom,
    this.newCreatedLocation = false,
  });
}

class MapLocationDeselected extends MapEvent {}

class MapGeoLocationChanged extends MapEvent {}

class MapCreateLocation extends MapEvent {
  final LatLng tapPosition;
  MapCreateLocation(this.tapPosition);
}
