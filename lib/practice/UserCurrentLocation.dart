  import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
class Usercurrentlocation extends StatefulWidget {
  const Usercurrentlocation({super.key});

  @override
  State<Usercurrentlocation> createState() => _UsercurrentlocationState();
}

class _UsercurrentlocationState extends State<Usercurrentlocation> {
  Completer<GoogleMapController>_controller=Completer();
  void initState(){
    super.initState();
    _marker.addAll(list);
  }
  List<Marker> _marker=[];
  List<Marker> list=[
    Marker(
        markerId: MarkerId('1'),
    position:LatLng(33.6844,73.0479),
    infoWindow: InfoWindow(
      title: 'My Current Location'
    )
    )
  ];
  CameraPosition _key=CameraPosition(target: LatLng(33.6844,73.0479),
  zoom: 14);
  Future<Position> getlocation() async{
    await Geolocator.requestPermission().then((value){

    }).onError((error,StackTrace){
      print('error'+error.toString());
    });
    return Geolocator.getCurrentPosition();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GoogleMap(
          initialCameraPosition: _key,
          markers: Set<Marker>.of(_marker),
        onMapCreated: (GoogleMapController controller){
            _controller.complete(controller);
        },

      ),
      floatingActionButton: FloatingActionButton(
          child: Icon(Icons.my_location),
          onPressed: ()async{
            getlocation().then((value) async {
              print('My current position');
              print(value.latitude.toString()+' '+value.longitude.toString());
              _marker.add(
                Marker(
                  markerId: MarkerId('2'),
                  position: LatLng(value.latitude, value.longitude),
                  infoWindow: InfoWindow(
                    title: 'position',
                  )
                )
              );
              CameraPosition cp=CameraPosition(
                  target: LatLng(value.latitude, value.longitude),
              zoom: 14
              );
              final GoogleMapController controller= await _controller.future;
              controller.animateCamera(CameraUpdate.newCameraPosition(cp));
              setState(() {

              });
            });

      }),
    );

  }
}
