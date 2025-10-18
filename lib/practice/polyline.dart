import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class PolylineDemo extends StatefulWidget {
  const PolylineDemo({super.key});

  @override
  State<PolylineDemo> createState() => _PolylineDemoState();
}

class _PolylineDemoState extends State<PolylineDemo> {
  Completer<GoogleMapController> _controller = Completer();
  final Set<Marker> _markers = {};
  final Set<Polyline> _polylines = {};
  String? mapTheme;

  final List<LatLng> _points = [
    LatLng(33.6844, 73.0479), // Islamabad
    LatLng(31.5497, 74.3436), // Lahore
  ];

  @override
  void initState() {
    super.initState();
    _loadMapStyle();

    // Add markers
    for (int i = 0; i < _points.length; i++) {
      _markers.add(
        Marker(
          markerId: MarkerId(i.toString()),
          position: _points[i],
          infoWindow: InfoWindow(
            title: 'Cool Place',
            snippet: '5 Star',
          ),
        ),
      );
    }

    // Add polyline (only once)
    _polylines.add(
      Polyline(
        polylineId: PolylineId('route1'),
        points: _points,
        color: Colors.blue,
        width: 5,
      ),
    );
  }

  void _loadMapStyle() async {
    mapTheme = await rootBundle.loadString('assets/maps_theme/silver.json');

    // agar map already create ho chuka ho to theme apply karo
    if (_controller.isCompleted) {
      final controller = await _controller.future;
      controller.setMapStyle(mapTheme);
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Polyline + Theme Demo'),
        centerTitle: true,
      ),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: LatLng(33.6844, 73.0479),
          zoom: 6,
        ),
        onMapCreated: (GoogleMapController controller) async {
          _controller.complete(controller);

          if (mapTheme != null) {
            controller.setMapStyle(mapTheme);
          }
        },
        markers: _markers,
        polylines: _polylines,
        myLocationButtonEnabled: true,
      ),
    );
  }
}
