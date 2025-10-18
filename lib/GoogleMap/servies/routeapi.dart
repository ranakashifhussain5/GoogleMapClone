import 'dart:convert';

import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart%20' as http;

Future<List<LatLng>> getRoute(LatLng start, LatLng end) async {
  final url = Uri.parse("https://routes.gomaps.pro/directions/v2:computeRoutes");
  final body = {
    "origin": {
      "location": {"latLng": {"latitude": start.latitude, "longitude": start.longitude}}
    },
    "destination": {
      "location": {"latLng": {"latitude": end.latitude, "longitude": end.longitude}}
    },
    "travelMode": "DRIVE",
    "polylineQuality": "HIGH_QUALITY"
  };

  final response = await http.post(
    url,
    headers: {
      "Content-Type": "application/json",
      "X-Goog-Api-Key": "AlzaSyT660zf4Z-iXxLeEhSSwNmhUXcBEgYe7Pk",
      "X-Goog-FieldMask": "routes.polyline"

    },
    body: jsonEncode(body),
  );

  print("API Response: ${response.body}");  // 👈 Debug here

  final data = jsonDecode(response.body);

  if (data["routes"] == null || data["routes"].isEmpty) {
    print("No routes returned");
    return [];
  }

  final polyline = data["routes"][0]["polyline"]["encodedPolyline"];
  PolylinePoints polylinePoints = PolylinePoints();
  List<PointLatLng> result = polylinePoints.decodePolyline(polyline);

  return result.map((e) => LatLng(e.latitude, e.longitude)).toList();
}
