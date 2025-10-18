  import 'dart:async';
  import 'package:flutter/material.dart';
  import 'package:flutter/services.dart';
  import 'package:geocoding/geocoding.dart';
  import 'package:geolocator/geolocator.dart';
  import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:googlemap/GoogleMap/Components/searchbar.dart';
import 'package:googlemap/GoogleMap/View/loc_des.dart';
import 'package:googlemap/GoogleMap/servies/Search_Api.dart';
  import 'package:uuid/uuid.dart';

import '../servies/routeapi.dart';


  class Homescreen extends StatefulWidget {
    const Homescreen({super.key});
    @override
    State<Homescreen> createState() => _HomescreenState();
  }
  class _HomescreenState extends State<Homescreen> {
    FocusNode searchfocus=FocusNode();
    List<Marker>_marker=[];
    final Set<Polyline> _polyline={};
    CameraPosition _position=CameraPosition(
        target: LatLng(33.6844,73.0479),
      zoom: 13
    );
    Completer<GoogleMapController> _controller=Completer();

    //For current position Future function
    Future<Position> GetCurrentLocation() async
    {
      await Geolocator.requestPermission().then((value){

      }).onError((error,StackTrace){
        print('Error'+error.toString());
      });
      return Geolocator.getCurrentPosition();
    }

    //Search bar logic
    TextEditingController searchController= TextEditingController();

    var uuid=Uuid();
    List<dynamic> _places=[];
    List<LatLng> _points=[];
    late SearchApi searchApi;
    @override
    void initState() {
      // TODO: implement initState
      super.initState();
      searchApi=SearchApi();
      searchfocus.addListener((){
        setState(() {
        });
      });
      searchController.addListener((){
        getsuggestion(searchController.text);
      });

    }

   Future<void> getsuggestion(String input) async{
     try
         {
           final result= await searchApi.Getsuggestion(input);
           setState(() {
             _places=result;
           });
         }
         catch(e)
     {
        debugPrint('Error in Fetching : $e');
     }


    }
    Future<void> _goToPosition(CameraPosition position) async {
      if (!_controller.isCompleted) return;
      final controller = await _controller.future;
      try {
        await controller
            .animateCamera(CameraUpdate.newCameraPosition(position));
        searchController.clear();     // search bar clear
        searchfocus.unfocus();        // keyboard band
        _places.clear();
      } catch (e) {
        debugPrint("Camera animate error: $e");
      }
    }

    void _drawRoute(LatLng start, LatLng end) async {
      List<LatLng> points = await getRoute(start, end);

      setState(() {
        _polyline.clear();
        _polyline.add(
          Polyline(
            polylineId: PolylineId("route"),
            points: points,
            color: Colors.blue,
            width: 5,
          ),
        );
      });
    }

    @override
    Widget build(BuildContext context) {
      return WillPopScope(
          onWillPop: () async {
            if (searchfocus.hasFocus) {
              searchfocus.unfocus(); // keyboard band
              return false;          // page pop mat karo
            } else {
              // 👇 directly app exit karo
              SystemNavigator.pop();
              return false;
            }
          },

        child: Scaffold(
          body: Stack(
            children: [
              GoogleMap(
                  initialCameraPosition: _position,
                  zoomControlsEnabled: false,
                polylines: _polyline,
                onMapCreated: (GoogleMapController controller){
                    _controller.complete(controller);
                },
                markers: Set<Marker>.of(_marker),
              ),
              if(searchfocus.hasFocus)
                Container(color: Colors.white.withOpacity(0.9),),
              Padding(
                padding: EdgeInsets.only(top: 35,right: 10,left: 10),
                child: Column(
                  children: [
                    Searchbarr(searchController: searchController, searchfocus: searchfocus),
                    if(searchfocus.hasFocus)
                    Expanded(child:ListView.builder(
                        itemCount: _places.length,
                        itemBuilder: (context,index){
                        return GestureDetector(
                          onTap: () async{
                            List<Location> location= await locationFromAddress(_places[index]['description']);
                            print(location.last.longitude);
                            _marker.clear();
                            _marker.add(
                              Marker(markerId: MarkerId('2'),
                              position:  LatLng(location.last.latitude, location.last.longitude),
                                icon: BitmapDescriptor.defaultMarker,
                                infoWindow: InfoWindow(
                                  title: 'Search Location'
                                )
                              )
                            );
                            CameraPosition cp= CameraPosition(target: LatLng(location.last.latitude, location.last.longitude),zoom: 13);
                            _goToPosition(cp);
                            setState(() {
                                    searchfocus.unfocus();
                            });
                          },
                          child: ListTile(
                            title: Text(_places[index]['description']),
                          ),
                        );
                    })),

                  ],
                ),
              ),
            ],
          ),
            floatingActionButton: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                FloatingActionButton(
                  backgroundColor: Colors.white,
                    heroTag: '1',
                    elevation: 0,
                    child: Image.asset(
                      height: 40,
                      width: 30,
                      'assets/location.png',),
                    onPressed: () async{
                  GetCurrentLocation().then((value) async{
                    print(value.longitude.toString());
                    _marker.clear();
                    _marker.add(
                      Marker(
                          markerId: MarkerId('1'),
                          position: LatLng(value.latitude, value.longitude),
                           icon: BitmapDescriptor.defaultMarker,
                           infoWindow: InfoWindow(
                             title: 'Current position',
                           )

                      )
                    );
                    CameraPosition cp=CameraPosition(target: LatLng(value.latitude, value.longitude),zoom: 13);
                    _goToPosition(cp);
                    setState(() {});
                  });
                  }),
                SizedBox(height: MediaQuery.of(context).size.height * .02,),
                FloatingActionButton(
                  backgroundColor: Colors.white,
                   child: Icon(Icons.directions),
                    onPressed: () async{
                   final result= await Navigator.push(context, MaterialPageRoute(builder: (context)=> LocDes()));

                   if (result != null) {
                         LatLng start=result['start'];
                         LatLng end=result['end'];
                         _points.add(result['start']);
                         _points.add(result['end']);
                         _marker.clear();
                         _marker.add(
                           Marker(
                             markerId: MarkerId('1'),
                             position:start,
                             infoWindow: InfoWindow(
                               title: 'Your Location'
                             ),
                           ),

                         );
                         _marker.add(
                           Marker(
                             markerId: MarkerId('2'),
                             position:end,
                             infoWindow: InfoWindow(
                                 title: 'Destination'
                             ),
                           ),
                         );
                        _drawRoute(start, end);
                   }
                }),
              ],
            ),
        ),
      );
    }
  }
