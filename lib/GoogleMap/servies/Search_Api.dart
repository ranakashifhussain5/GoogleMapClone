
import 'dart:convert';

import 'package:http/http.dart ' as http;
import 'package:uuid/uuid.dart';

class SearchApi{
  var uuid=Uuid();
  String _seasionToken='112233';
     SearchApi(){
       _seasionToken=uuid.v4();
     }

 Future<List<dynamic>> Getsuggestion(String input) async{
    String kPLACES_API_KEY='AlzaSyT660zf4Z-iXxLeEhSSwNmhUXcBEgYe7Pk';
    String baseURL ='https://maps.gomaps.pro/maps/api/place/autocomplete/json';
    String request = '$baseURL?input=$input&key=$kPLACES_API_KEY&sessiontoken=$_seasionToken';
    var response= await http.get(Uri.parse(request));
    if(response.statusCode==200)
    {
        return jsonDecode(response.body.toString())['predictions'];
    }
    else
    {
      throw Exception('Error in fetching');
    }


  }
}