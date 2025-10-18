import 'dart:async';
import 'dart:collection';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
class polygon extends StatefulWidget {
  const polygon({super.key});

  @override
  State<polygon> createState() => _polygonState();
}

class _polygonState extends State<polygon> {
  Completer<GoogleMapController> _controller=Completer();
  Set<Polygon> _polygon=HashSet<Polygon>();
  List<LatLng> _point=[
    LatLng(33.6844,73.0479),
    LatLng(31.5497,74.3436),
    LatLng(31.550000,73.833300),
    LatLng(33.6844,73.0479),
  ];
  void initState(){
    
    super.initState();
    _polygon.add(
      Polygon(polygonId: PolygonId('1'),
      points: _point,
        geodesic: true,
        fillColor: Colors.red,
        strokeColor: Colors.redAccent,
        strokeWidth: 4
      )
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:Text('Polygon'),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: GoogleMap(
          initialCameraPosition: CameraPosition(
              target: LatLng(33.6844,73.0479),
      zoom: 13),
      polygons: _polygon,
      onMapCreated: (GoogleMapController controller){
            _controller.complete(controller);
    },
      ),

    ) ;
  }
}
