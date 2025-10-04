import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:second_project/States/map_states.dart';

class Mapcontroller extends Cubit<mapstates> {
  Mapcontroller() : super(inaitialmapstates()) {
    Getuserlocation();
  }
  LatLng _latLng = LatLng(30.033333, 31.233334);
  LatLng get latLng => _latLng;
  Placemark _placemark = Placemark();
  Placemark get placemark => _placemark;
  Set<Marker> _markers = {};
  Set<Marker> get markers => _markers;
  bool locationservice = false;
  String _address = '';
  String get address => _address;
  String _country = '';
  String get country => _country;

  Future<void> Getuserlocation() async {
    emit(getuserlocationloadingstate());
    try {
      bool isDone = await _Mapstatus();

      if (isDone) {
        Position userposition = await Geolocator.getCurrentPosition();
        _latLng = LatLng(userposition.latitude, userposition.longitude);
        List<Placemark> marks =
            await placemarkFromCoordinates(_latLng.latitude, _latLng.longitude);
        _country = marks[0].isoCountryCode!;
        emit(getuserlocationsuccesstate());
      } else {
        emit(getuserlocationErrorstate());
      }
    } catch (e) {
      emit(getuserlocationErrorstate());
    }
  }

  Future<bool> _Mapstatus() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return false;
    }
    bool service = await Geolocator.isLocationServiceEnabled();
    if (!service) return false;

    return true;
  }

  Future<void> Searchlocation(
      String address, GoogleMapController _controller) async {
    _markers.clear();
    try {
      List<Location> locations = await locationFromAddress(address);
      _latLng = LatLng(locations[0].latitude, locations[0].longitude);
      List<Placemark> marks =
          await placemarkFromCoordinates(_latLng.latitude, _latLng.longitude);
      _placemark = marks[0];
      _markers.add(Marker(
          infoWindow: InfoWindow(title: address),
          markerId: MarkerId(locations[0].timestamp.toString()),
          position: LatLng(locations[0].latitude, locations[0].longitude)));
      await _controller.animateCamera(CameraUpdate.newLatLngZoom(
          LatLng(_latLng.latitude, _latLng.longitude), 8));
      _address = marks[0].street!;
      emit(searchlocationsuccessstate());
    } catch (e) {
      emit(searchlocationErrorstate());
    }
  }

  Future<bool> check() async {
    locationservice = await _Mapstatus();
    return locationservice;
  }
}
