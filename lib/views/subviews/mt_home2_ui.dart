// ignore_for_file: duplicate_import, sort_child_properties_last, avoid_unnecessary_containers, sized_box_for_whitespace
// ignore_for_file: file_names, depend_on_referenced_packages, prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class MtHome2Ui extends StatefulWidget {
  const MtHome2Ui({super.key});

  @override
  State<MtHome2Ui> createState() => _MtHome2UiState();
}

final List<String> imgList = [
  'assets/images/img1.png',
  'assets/images/img2.png',
  'assets/images/img3.png',
  'assets/images/img4.png',
  'assets/images/img5.png',
  'assets/images/img6.png',
  'assets/images/img7.png',
];
final List<String> shopList = [
  'assets/images/shop1.png',
  'assets/images/shop2.png',
  'assets/images/shop3.png',
  'assets/images/shop4.png',
  'assets/images/shop5.png',
];

class _MtHome2UiState extends State<MtHome2Ui> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.025,
              ),
              Image.asset(
                'assets/images/logomt.png',
                width: MediaQuery.of(context).size.width * 0.4,
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.025,
              ),
              Text(
                'เมนูเด็ด',
                style: TextStyle(
                  fontSize: MediaQuery.of(context).size.height * 0.025,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.025,
              ),
              Container(
                width: MediaQuery.of(context).size.width * 0.8,
                child: CarouselSlider(
                  options: CarouselOptions(
                    initialPage: 1,
                    viewportFraction: 0.55,
                    pageSnapping: false,
                    height: MediaQuery.of(context).size.height * 0.13,
                  ),
                  items: imgList
                      .map((item) => Container(
                            child: Center(
                              child: Container(
                                decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Colors.teal,
                                      width: 3.5,
                                    ),
                                    borderRadius: BorderRadius.circular(10)),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(6),
                                  child: Image.asset(
                                    item,
                                  ),
                                ),
                                margin: EdgeInsets.only(
                                  left:
                                      MediaQuery.of(context).size.width * 0.01,
                                  right:
                                      MediaQuery.of(context).size.width * 0.01,
                                ),
                              ),
                            ),
                          ))
                      .toList(),
                ),
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.025,
              ),
              Text(
                'ร้านในเครือ',
                style: TextStyle(
                  fontSize: MediaQuery.of(context).size.height * 0.025,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.025,
              ),
              Container(
                width: MediaQuery.of(context).size.width * 0.65,
                child: CarouselSlider(
                  options: CarouselOptions(
                    viewportFraction: 0.45,
                    scrollDirection: Axis.vertical,
                    initialPage: 1,
                    pageSnapping: false,
                    height: MediaQuery.of(context).size.height * 0.25,
                  ),
                  items: shopList
                      .map((item) => Container(
                            child: Center(
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.teal,
                                    width: 3.5,
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(6),
                                  child: Image.asset(
                                    item,
                                  ),
                                ),
                                margin: EdgeInsets.only(
                                  left:
                                      MediaQuery.of(context).size.width * 0.01,
                                  right:
                                      MediaQuery.of(context).size.width * 0.01,
                                ),
                              ),
                            ),
                          ))
                      .toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
