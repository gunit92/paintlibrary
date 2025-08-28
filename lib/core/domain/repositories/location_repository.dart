import 'package:flutter/cupertino.dart';
import 'package:paint_lib/core/data/models/location_model.dart';

abstract class LocationRepository {
  Future<void> addLocation(LocationModel location, BuildContext context);
  Future<void> getLocation(BuildContext context);
  Future<void> updateLocation(String id, LocationModel location, BuildContext context);
  Future<List<LocationModel>> getActiveLocation(BuildContext context);
  Future<List<LocationModel>> getAllLocation(BuildContext context);
  Future<void> toggleStatus(String id, bool status, BuildContext context);
  Future<List<LocationModel>> searchLocation(String loc, BuildContext context);
}