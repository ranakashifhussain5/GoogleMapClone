import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:uuid/uuid.dart';
import 'package:http/http.dart' as http;
class place_api extends StatefulWidget {
  const place_api({super.key});

  @override
  State<place_api> createState() => _place_apiState();
}

class _place_apiState extends State<place_api> {
  TextEditingController controller=TextEditingController();
  var uuid= Uuid();
  String _sessionToken='112233';
  List<dynamic> _placelist=[];
  void initState(){
    super.initState();
    controller.addListener((){
      onchange();
    });
  }
  void onchange(){
   if(_sessionToken==null)
     {
           setState(() {
             _sessionToken=uuid.v4();
           });
     }
   getsugestion(controller.text);
  }
  getsugestion(String input) async{
    String kPLACES_API_KEY='AlzaSyHVbS6jpEXVDCjFwwF8DCw-zGCd5i_BL3g';
    String baseURL ='https://maps.gomaps.pro/maps/api/place/autocomplete/json';
    String request = '$baseURL?input=$input&key=$kPLACES_API_KEY&sessiontoken=$_sessionToken';
    var response=await http.get(Uri.parse(request));
    var data=response.body.toString();
    print(data);
    if(response.statusCode==200)
      {
        setState(() {
          _placelist=jsonDecode(response.body.toString()) ['predictions'];
        });

      }
    else
      {
        throw Exception('Error in api');
      }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Search.....'),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Column(
        children: [
          TextFormField(
            controller: controller,
            decoration: InputDecoration(
              hint: Text('Search place '),

            ),
          ),
          Expanded(
            child: ListView.builder(
                itemCount: _placelist.length,
                itemBuilder: (context,index){
                  return GestureDetector(
                    onTap: ()async{
                      List<Location> locations = await locationFromAddress(
                        _placelist[index]['description']
                      );
                      print(locations.last.latitude);
                      print(locations.last.longitude);
                    },
                    child: ListTile(
                      title: Text(_placelist[index]['description']),
                    ),
                  );
            }),
          )
        ],
      ),
    );
  }
}
