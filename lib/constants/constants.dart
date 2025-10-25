import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class Constants {
  static final LatLng mapCenter = LatLng(30.40401, -9.52831);
  static final LatLngBounds mapBounds = LatLngBounds(
    LatLng(30.5841, -9.1379),
    LatLng(30.2276, -9.8355),
  );
  static const double mapZoom = 10.2;
  // The higher the value is the more you can zoom on the map,
  // but if you give it too much value it might break the map when you over zoom.
  static const double maxMapZoom = 17.0;
}