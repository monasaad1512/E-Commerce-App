import 'package:bloc/bloc.dart';
import 'package:ecommerce_app/models/location_item_model.dart';
import 'package:meta/meta.dart';

part 'choose_location_state.dart';

class ChooseLocationCubit extends Cubit<ChooseLocationState> {
  ChooseLocationCubit() : super(ChooseLocationInitial());
  String selectedLocationId = dummyLocations.first.id;
  void fetchLocations() {
    emit(FetchingLocations());
    emit(FetchedLocations(dummyLocations));
  }

  void addLocation(String location) {
    emit(AddingLocation());
    final splittedLocations = location.split('-');
    final locationItem = LocationItemModel(
      id: DateTime.now().toIso8601String(),
      city: splittedLocations[0],
      country: splittedLocations[1],
    );
    dummyLocations.add(locationItem);
    emit(LocationAdded());
    emit(FetchedLocations(dummyLocations));
  }

  void selectLocation(String id) {
    selectedLocationId = id;
    final chosenLocation = dummyLocations.firstWhere(
      (location) => location.id == selectedLocationId,
    );
    emit(LocationChosen(chosenLocation));
  }

  void confirmAddress() {
    emit(ConfirmAddressLoading());
    var chosenLocation = dummyLocations.firstWhere(
      (location) => location.id == selectedLocationId,
    );
    var previousLocation = dummyLocations.firstWhere(
      (location) => location.isChosen == true,
      orElse: () => dummyLocations.first,
    );
    previousLocation = previousLocation.copyWith(isChosen: false);
    chosenLocation = chosenLocation.copyWith(isChosen: true);

    final previousIndex = dummyLocations.indexWhere(
      (location) => location.id == previousLocation.id,
    );
    final chosenIndex = dummyLocations.indexWhere(
      (location) => location.id == chosenLocation.id,
    );
    dummyLocations[previousIndex] = previousLocation;
    dummyLocations[chosenIndex] = chosenLocation;

    emit(ConfirmAddressLoaded());
  }
}
