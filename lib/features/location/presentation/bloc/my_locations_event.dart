sealed class MyLocationsEvent {}

class MyLocationsRequested extends MyLocationsEvent {}

class MyLocationsLoadMoreRequested extends MyLocationsEvent {}

class MyLocationsLikeToggled extends MyLocationsEvent {
  MyLocationsLikeToggled(this.locationId);
  final int locationId;
}

class MyLocationsJoinToggled extends MyLocationsEvent {
  MyLocationsJoinToggled(this.locationId);
  final int locationId;
}

class MyLocationsLikeSynced extends MyLocationsEvent {
  MyLocationsLikeSynced(this.locationId, this.liked);
  final int locationId;
  final bool liked;
}

class MyLocationsJoinSynced extends MyLocationsEvent {
  MyLocationsJoinSynced(this.locationId, this.joined);
  final int locationId;
  final bool joined;
}

class MyLocationsCleared extends MyLocationsEvent {
  MyLocationsCleared();
}
