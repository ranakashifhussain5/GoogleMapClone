
import 'package:flutter/material.dart';

class Searchbarr extends StatelessWidget {
  final FocusNode  searchfocus;
  final TextEditingController searchController;
  const Searchbarr({super.key,
    required this.searchController,
    required this.searchfocus,

  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        color: Colors.white,
      ),
      child:Padding(
        padding:EdgeInsets.symmetric(horizontal: 5),
        child:TextFormField(
          focusNode: searchfocus,
          controller: searchController,
          decoration: InputDecoration(
              hint: Text('Search here',style: TextStyle(fontSize: 18),),
              border: InputBorder.none,
              prefixIcon: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Image.asset(
                    height: 24,
                    width: 24,
                    'assets/google-maps.png'),
              )
          ),
        ),
      ),
    );
  }
}


