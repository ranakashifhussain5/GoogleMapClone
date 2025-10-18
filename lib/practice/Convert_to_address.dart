import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
class ConvertToAddress extends StatefulWidget {
  const ConvertToAddress({super.key});

  @override
  State<ConvertToAddress> createState() => _ConvertToAddressState();
}

class _ConvertToAddressState extends State<ConvertToAddress> {
  String st='';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          Text(st),
          GestureDetector(
            onTap: () async {
              try {
                List<Location> locations = await locationFromAddress(
                  "Gronausestraat 710, Enschede",
                );

                if (locations.isNotEmpty) {
                  setState(() {
                    st = locations.last.longitude.toString();
                  });
                } else {
                  setState(() {
                    st = "No location found";
                  });
                }
              } catch (e) {
                setState(() {
                  st = "Error: $e";
                });
              }
            },

            child: Container(
              height: 50,
              color: Colors.green,
              child: Center(child: Text('submit'),),
            ),
          ),
        ],
      ),
    );
  }
}
