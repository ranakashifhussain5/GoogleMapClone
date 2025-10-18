import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:googlemap/GoogleMap/servies/Search_Api.dart';

class LocDes extends StatefulWidget {
  const LocDes({super.key});

  @override
  State<LocDes> createState() => _LocDesState();
}

class _LocDesState extends State<LocDes> {
  @override
  void dispose() {
    youLocation.dispose();
    destination.dispose();
    super.dispose();
  }

  // A variable to keep track of the active text field.
  String _selectedAddressField = '';

  TextEditingController youLocation = TextEditingController();
  TextEditingController destination = TextEditingController();
  late SearchApi searchApi;
  List<dynamic> _places = [];

  @override
  void initState() {
    super.initState();
    searchApi = SearchApi();
    youLocation.addListener(() {
      if (_selectedAddressField == 'youLocation') {
        getsuggestion(youLocation.text);
      }
    });
    destination.addListener(() {
      if (_selectedAddressField == 'destination') {
        getsuggestion(destination.text);
      }
    });
  }

  // Future method to get suggestions from the API
  Future<void> getsuggestion(String input) async {
    try {
      if (input.isNotEmpty) {
        final result = await searchApi.Getsuggestion(input);
        setState(() {
          _places = result;
        });
      } else {
        setState(() {
          _places = [];
        });
      }
    } catch (e) {
      debugPrint('Error in Fetching : $e');
    }
  }

  // Method to handle navigation back to the previous screen
  void getDirections() async {
    // Check if both fields have a location selected
    if (youLocation.text.isNotEmpty && destination.text.isNotEmpty) {
      try {
        // Get coordinates for the start location
        List<Location> starting = await locationFromAddress(youLocation.text);
        LatLng start = LatLng(starting.last.latitude, starting.last.longitude);

        // Get coordinates for the end location
        List<Location> ending = await locationFromAddress(destination.text);
        LatLng end = LatLng(ending.last.latitude, ending.last.longitude);

        // Pop the screen with both coordinates
        Navigator.pop(context, {
          "start": start,
          "end": end,
        });
      } catch (e) {
        // Handle case where geocoding fails
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not find one or both locations.')),
        );
      }
    } else {
      // Show an error if either field is empty
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select both locations.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Locations'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Your Location TextField
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: Colors.white,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: TextFormField(
                    controller: youLocation,
                    // Set the active field when tapped
                    onTap: () {
                      setState(() {
                        _selectedAddressField = 'youLocation';
                      });
                      // Trigger suggestion fetch for existing text on tap
                      getsuggestion(youLocation.text);
                    },
                    decoration: const InputDecoration(
                      contentPadding: EdgeInsets.only(top: 10),
                      hintText: 'Your Location',
                      hintStyle: TextStyle(fontSize: 18),
                      border: InputBorder.none,
                      prefixIcon: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        child: Icon(Icons.circle_outlined),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(height: MediaQuery.of(context).size.height * .02),

            // Destination TextField
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: Colors.white,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: TextFormField(
                    controller: destination,
                    // Set the active field when tapped
                    onTap: () {
                      setState(() {
                        _selectedAddressField = 'destination';
                      });
                      // Trigger suggestion fetch for existing text on tap
                      getsuggestion(destination.text);
                    },
                    decoration: const InputDecoration(
                      contentPadding: EdgeInsets.only(top: 10),
                      hintText: 'Destination',
                      hintStyle: TextStyle(fontSize: 18),
                      border: InputBorder.none,
                      prefixIcon: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        child: Icon(
                          Icons.location_on_rounded,
                          color: Colors.redAccent,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // "Get Directions" button
            SizedBox(height: MediaQuery.of(context).size.height * .02),
            ElevatedButton(
              onPressed: getDirections,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text(
                'Get Directions',
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),

            const Divider(),

            // Suggestions List
            Expanded(
              child: ListView.builder(
                itemCount: _places.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      String selectedPlace = _places[index]['description'];
                      // Check which field to update based on the active state
                      if (_selectedAddressField == 'youLocation') {
                        youLocation.text = selectedPlace;
                      } else if (_selectedAddressField == 'destination') {
                        destination.text = selectedPlace;
                      }
                      // Clear suggestions after selection
                      setState(() {
                        _places = [];
                      });
                    },
                    child: ListTile(
                      title: Text(_places[index]['description']),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
