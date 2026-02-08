// ignore_for_file: must_be_immutable, prefer_const_constructors, sized_box_for_whitespace

import 'package:flutter/material.dart';

class MtShowmoneyUi extends StatefulWidget {
  int? adultCountShow;
  int? childCountShow;
  int? cokeCountShow;
  int? waterCountShow;
  String? memberTypeShow;
  double? totalAfterDiscountShow;
  String? reciveBuffetDrinkShow;
  // const BillingUi({super.key});
  MtShowmoneyUi({
    super.key,
    this.adultCountShow,
    this.childCountShow,
    this.cokeCountShow,
    this.memberTypeShow,
    this.totalAfterDiscountShow,
    this.waterCountShow,
    this.reciveBuffetDrinkShow,
  });

  @override
  State<MtShowmoneyUi> createState() => _MtShowmoneyUiState();
}

class _MtShowmoneyUiState extends State<MtShowmoneyUi> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Text(
          'ชำระเงิน',
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Colors.white,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            width: MediaQuery.of(context).size.width * 0.8,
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
                  'จำนวนคน',
                  style: TextStyle(
                    fontSize: MediaQuery.of(context).size.height * 0.03,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.005,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'ผู้ใหญ่  ',
                      style: TextStyle(
                        fontSize: MediaQuery.of(context).size.height * 0.022,
                      ),
                    ),
                    Text(
                      widget.adultCountShow.toString(),
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: MediaQuery.of(context).size.height * 0.022,
                        color: Colors.teal,
                      ),
                    ),
                    Text(
                      '  คน',
                      style: TextStyle(
                        fontSize: MediaQuery.of(context).size.height * 0.022,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.005,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'เด็ก  ',
                      style: TextStyle(
                        fontSize: MediaQuery.of(context).size.height * 0.022,
                      ),
                    ),
                    Text(
                      widget.childCountShow.toString(),
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: MediaQuery.of(context).size.height * 0.022,
                        color: Colors.teal,
                      ),
                    ),
                    Text(
                      '  คน',
                      style: TextStyle(
                        fontSize: MediaQuery.of(context).size.height * 0.022,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.025,
                ),
                Text(
                  'บุฟเฟต์น้ำดื่ม',
                  style: TextStyle(
                    fontSize: MediaQuery.of(context).size.height * 0.03,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.005,
                ),
                Text(
                  widget.reciveBuffetDrinkShow.toString(),
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: MediaQuery.of(context).size.height * 0.022,
                    color: Colors.teal[900],
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'โค๊ก จำนวน  ',
                      style: TextStyle(
                        fontSize: MediaQuery.of(context).size.height * 0.022,
                      ),
                    ),
                    Text(
                      widget.cokeCountShow.toString(),
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: MediaQuery.of(context).size.height * 0.022,
                        color: Colors.teal,
                      ),
                    ),
                    Text(
                      '  ขวด',
                      style: TextStyle(
                        fontSize: MediaQuery.of(context).size.height * 0.022,
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'น้ำเปล่า จำนวน  ',
                      style: TextStyle(
                        fontSize: MediaQuery.of(context).size.height * 0.022,
                      ),
                    ),
                    Text(
                      widget.waterCountShow.toString(),
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: MediaQuery.of(context).size.height * 0.022,
                        color: Colors.teal,
                      ),
                    ),
                    Text(
                      '  ขวด',
                      style: TextStyle(
                        fontSize: MediaQuery.of(context).size.height * 0.022,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.02,
                ),
                Text(
                  'ประเภทสมาชิก',
                  style: TextStyle(
                    fontSize: MediaQuery.of(context).size.height * 0.03,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.005,
                ),
                Text(
                  widget.memberTypeShow.toString(),
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: MediaQuery.of(context).size.height * 0.022,
                    color: Colors.teal[900],
                  ),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.02,
                ),
                Text(
                  'รวมเป็นเงินทั้งสิ้น (บาท)',
                  style: TextStyle(
                    fontSize: MediaQuery.of(context).size.height * 0.03,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Container(
                  width: MediaQuery.of(context).size.width * 0.8,
                  height: MediaQuery.of(context).size.height * 0.1,
                  color: Colors.teal[50],
                  child: Center(
                    child: Text(
                      widget.totalAfterDiscountShow != null
                          ? widget.totalAfterDiscountShow!
                              .ceil()
                              .toStringAsFixed(2)
                          : '0',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: MediaQuery.of(context).size.height * 0.05,
                        color: Colors.teal[900],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
