import 'dart:async';
import 'package:flutter/material.dart';
import 'package:googlemap/GoogleMap/View/HomeScreen.dart';
import 'package:lottie/lottie.dart';
class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> with TickerProviderStateMixin{
  late final AnimationController _controller=AnimationController(
      duration: Duration(seconds: 5 ),
      vsync: this)..repeat();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(Duration(seconds: 4), ()=>Navigator.push(context, MaterialPageRoute(builder: (context)=>Homescreen())));
  }
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _controller.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child:Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: SizedBox(
                  height: MediaQuery.of(context).size.height * .5,
                  width: MediaQuery.of(context).size.width * .9,
                  child: Lottie.asset (
                      'assets/location.json',
                      controller: _controller,
                    onLoaded: (composition)
                      {
                        _controller
                        ..duration=composition.duration
                            ..repeat();
                      }
                  ),
                ),
              ),
              SizedBox(height: MediaQuery.of(context).size.height *.02,),
              Container(
                child: Text('🌍 Explore Beyond Borders\n World Maps',
                  style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),
                  textAlign:TextAlign.center,),
              )
            ],
          ) ),
    );
  }
}
