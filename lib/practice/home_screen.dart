import 'dart:async';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:typed_data';
import 'package:google_maps_flutter/google_maps_flutter.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  void initState(){
    super.initState();
    loaddata();
  }
  Uint8List? makerImages;
  List<Marker> _maker=[];
  List<String>images=['assets/car.png','assets/bike.png','assets/gps.png'];
  List<LatLng>_latlng=[LatLng(33.6844,73.0479),LatLng(31.5497,74.3436),LatLng(31.550000,73.833300),];
  Completer<GoogleMapController> _controller=Completer();
  final CameraPosition _key=CameraPosition(target: LatLng(31.550000, 73.833300),
  zoom: 13);
Future<Uint8List> getbatesfromAsset(String path,int width) async{
  ByteData data=await rootBundle.load(path);
  ui.Codec codec=await ui.instantiateImageCodec(data.buffer.asUint8List(),targetHeight: width);
  ui.FrameInfo fi=await codec.getNextFrame();
  return (await fi.image.toByteData(format: ui.ImageByteFormat.png))!.buffer.asUint8List();
}

  loaddata()async{
    for(int i=0; i<images.length;i++)
      {
        print("Marker loaded: ${images[i]}");
        final Uint8List markericon=await getbatesfromAsset(images[i], 100);

        _maker.add(
          Marker(markerId:MarkerId(i.toString()),
          position: _latlng[i],
            icon: BitmapDescriptor.fromBytes(markericon),
            infoWindow: InfoWindow(
              title: 'This is title '+i.toString(),
            )
          )
        );
        setState(() {

        });
      }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: GoogleMap(
            initialCameraPosition: _key,
            myLocationButtonEnabled: true,
            markers:Set<Marker>.of(_maker),
            onMapCreated: (GoogleMapController controller){
              _controller.complete(controller);
            },
        ),
      ),
      // floatingActionButton: FloatingActionButton(
      //     child: Icon(Icons.location_on_rounded),
      //     onPressed: ()async{
      //   GoogleMapController controller=await _controller.future;
      //   controller.animateCamera(CameraUpdate.newCameraPosition(
      //     CameraPosition(target: LatLng(33.6844,73.0479),
      //       zoom: 14
      //     )
      //   ));
      // }),
    );
  }
}
