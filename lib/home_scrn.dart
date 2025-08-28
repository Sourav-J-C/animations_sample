import 'package:flutter/material.dart';

class HomeScrn extends StatefulWidget {
  const HomeScrn({super.key});

  @override
  State<HomeScrn> createState() => _HomeScrnState();
}

class _HomeScrnState extends State<HomeScrn> {
  bool isMenuopen = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            isMenuopen = !isMenuopen;
          });
        },
      ),
      // body: Center(
      //   child: AnimatedContainer(
      //     duration: Duration(seconds: 3),
      //     curve: Curves.bounceIn,
      //     height: height,
      //     width: width,
      //     color: blue,
      //   ),

      // ),
      body: Center(
        child: AnimatedRotation(
          turns: isMenuopen ? .25 : 0,
          duration: Duration(milliseconds: 300),
          
          child: Icon(isMenuopen ? Icons.close : Icons.menu),
          key: ValueKey(isMenuopen),
        ),
        
      ),
    );
  }
}
