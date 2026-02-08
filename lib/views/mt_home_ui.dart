// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, unnecessary_new, prefer_final_fields, unnecessary_import, depend_on_referenced_packages, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:animated_notch_bottom_bar/animated_notch_bottom_bar/animated_notch_bottom_bar.dart';
import 'package:mukrata_project/views/subviews/mt_about_ui.dart';
import 'package:mukrata_project/views/subviews/mt_charges%20_ui.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/cupertino.dart';
import 'package:mukrata_project/views/subviews/mt_home2_ui.dart';

class MtHomeUi extends StatefulWidget {
  const MtHomeUi({super.key});

  @override
  State<MtHomeUi> createState() => _MtHomeUiState();
}

class _MtHomeUiState extends State<MtHomeUi> {
  List<Widget> viewShow = [
    MtChargesUi(),
    MtHome2Ui(),
    MtAboutUi(),
  ];

  int itemSelectedIndex = 1;

  NotchBottomBarController _controller = new NotchBottomBarController(index: 1);
  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Text(
          'Tech SAU BUFFET',
          style: GoogleFonts.sriracha(
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: viewShow[itemSelectedIndex],
      bottomNavigationBar: AnimatedNotchBottomBar(
        onTap: (paramValue) {
          setState(() {
            itemSelectedIndex = paramValue;
          });
        },
        notchBottomBarController: _controller,
        color: Colors.teal[300]!,
        kIconSize: 24.0,
        kBottomRadius: 28.0,
        bottomBarItems: [
          BottomBarItem(
            inActiveItem: Icon(
              FontAwesomeIcons.moneyBill1Wave,
              color: Colors.white,
            ),
            activeItem: Icon(
              FontAwesomeIcons.moneyBill1Wave,
              color: Colors.teal[800]!,
            ),
            itemLabel: 'คิดเงิน',
          ),
          BottomBarItem(
            inActiveItem: Icon(
              FontAwesomeIcons.home,
              color: Colors.white,
            ),
            activeItem: Icon(
              FontAwesomeIcons.home,
              color: Colors.teal[800]!,
            ),
            itemLabel: 'Home',
          ),
          BottomBarItem(
            inActiveItem: Icon(
              FontAwesomeIcons.contactCard,
              color: Colors.white,
            ),
            activeItem: Icon(
              FontAwesomeIcons.contactCard,
              color: Colors.teal[800]!,
            ),
            itemLabel: 'เกี่ยวกับ',
          ),
        ],
      ),
    );
  }
}
