import 'package:flutter/material.dart';
import 'package:lecle_flutter_carousel_pro/lecle_flutter_carousel_pro.dart';
import 'package:carousel_slider/carousel_slider.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red,
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 50,
              width: double.infinity,
              child: CarouselSlider(
                options: CarouselOptions(autoPlay: true),
                
                items:
                    ["vaishu", "hepzi", "hema"].map((name) {
                      return Builder(
                        builder: (context) {
                          return Card(
                            color:
                                name == "vaishu"
                                    ? Colors.grey
                                    : name == "hepzi"
                                    ? Colors.amberAccent
                                    : name == "hema"
                                    ? Colors.blue
                                    : Colors.green,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text("$name"),
                            ),
                          );
                        },
                      );
                    }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
