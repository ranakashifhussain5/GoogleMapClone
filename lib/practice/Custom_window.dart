import 'package:custom_info_window/custom_info_window.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
class CustomWindow extends StatefulWidget {
  const CustomWindow({super.key});

  @override
  State<CustomWindow> createState() => _CustomWindowState();
}

class _CustomWindowState extends State<CustomWindow> {
  CustomInfoWindowController _windowController=CustomInfoWindowController();
  List<Marker> _marker=[];
  List<LatLng> _latlng=[LatLng(33.6844,73.0479),LatLng(31.5497,74.3436),LatLng(31.550000,73.833300)];
  void initState(){
    super.initState();
    loaddata();
  }
  loaddata(){

    for(int i=0;i<_latlng.length;i++)
      {
        _marker.add(
          Marker(
              markerId: MarkerId(i.toString(),),
              icon: BitmapDescriptor.defaultMarker,
              position: _latlng[i],
            onTap: (){
                _windowController.addInfoWindow!(
                  Container(
                    height: 100,
                    width: 300,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      image: DecorationImage(
                          image: AssetImage('assets/gps.png',),
                          fit: BoxFit.cover,
                          filterQuality: FilterQuality.high
                      ),
                        borderRadius: BorderRadius.circular(10)
                    ),
                  ),
                  _latlng[i]
                );
            }


          )
        );
      }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Custom window'),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Stack(
        children: [
          GoogleMap(
              initialCameraPosition:CameraPosition(
                  target: LatLng(33.6844,73.0479),
                   zoom: 12),
            markers: Set<Marker>.of(_marker),
            onTap: (position){
                _windowController.hideInfoWindow!();
            },
            onCameraMove: (position){
                _windowController.onCameraMove!();
            },
            onMapCreated: (GoogleMapController controller){
                _windowController.googleMapController=controller;
            },
            
          ),
          CustomInfoWindow(controller: _windowController,
            height: 200,
            width: 300,
            offset: 35,
          )
        ],
      ),
    );
  }
}