import 'package:calculator/screen/calculator_screen.dart';
import 'package:calculator/screen/screen_circle.dart';
import 'package:calculator/screen/screen_parallelogram.dart';
import 'package:calculator/screen/screen_rectangle.dart';
import 'package:calculator/screen/screen_rhombus.dart';
import 'package:calculator/screen/screen_squere.dart';
import 'package:calculator/screen/screen_trapeze.dart';
import 'package:calculator/screen/screen_triangle.dart';
import 'package:calculator/utils/color_constant.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colorconstant.colorPrimary,
        centerTitle: true,
        title: Text(
          "Calculator",
          style: const TextStyle(
            fontFamily: "PoppinsSemiBold",
            fontSize: 25,
            color: Colors.white,
          ),
        ),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/background.png"),
            fit: BoxFit.cover,
          ),
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 50,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: (){
                    Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => CalculatorScreen()),
                    );
                  },
                 child: Container(
                    padding: const EdgeInsets.all(10),
                    margin: const EdgeInsets.only(bottom: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  child: Column(
                    children: [
                      Image.asset("assets/images/ic_calculator.png",
                        width: 120,
                        height: 120,
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Calculator",
                      style:
                        TextStyle(
                          fontFamily: "PoppinsMedium",
                          fontSize: 16,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
                ),

                Gap(40),

                GestureDetector(
                  onTap: (){
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ScreenSquere()),
                    );
                  },
                child: Container(
                  padding: const EdgeInsets.all(10),
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Image.asset("assets/images/ic_square.png",
                        width: 120,
                        height: 120,
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Squere",
                        style:
                        TextStyle(
                          fontFamily: "PoppinsMedium",
                          fontSize: 16,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
                ),
                ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ScreenRectangle()),
                    );
                  },
                child: Container(
                  padding: const EdgeInsets.all(10),
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Image.asset("assets/images/ic_rectangle.png",
                        width: 120,
                        height: 120,
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Rectangle",
                        style:
                        TextStyle(
                          fontFamily: "PoppinsMedium",
                          fontSize: 16,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
                ),

                Gap(40),

                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ScreenTriangle()),
                    );
                  },
                child: Container(
                  padding: const EdgeInsets.all(10),
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Image.asset("assets/images/ic_triangle.png",
                        width: 120,
                        height: 120,
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Triangle",
                        style:
                        TextStyle(
                          fontFamily: "PoppinsMedium",
                          fontSize: 16,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ScreenRhombus()),
                    );
                  },
                child: Container(
                  padding: const EdgeInsets.all(10),
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Image.asset("assets/images/ic_rhombus.png",
                        width: 120,
                        height: 120,
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Rhombus",
                        style:
                        TextStyle(
                          fontFamily: "PoppinsMedium",
                          fontSize: 16,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
                ),

                Gap(40),

                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ScreenParallelogram()),
                    );
                  },
                child: Container(
                  padding: const EdgeInsets.all(10),
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Image.asset("assets/images/ic_parallelogram.png",
                        width: 120,
                        height: 120,
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Parallelogram",
                        style:
                        TextStyle(
                          fontFamily: "PoppinsMedium",
                          fontSize: 16,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ScreenCircle()),
                    );
                  },
                child: Container(
                  padding: const EdgeInsets.all(10),
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Image.asset("assets/images/ic_circle.png",
                        width: 120,
                        height: 120,
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Circle",
                        style:
                        TextStyle(
                          fontFamily: "PoppinsMedium",
                          fontSize: 16,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
                ),

                Gap(40),

                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ScreenTrapeze()),
                    );
                  },
                child: Container(
                  padding: const EdgeInsets.all(10),
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Image.asset("assets/images/ic_trapeze.png",
                        width: 120,
                        height: 120,
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Trapeze",
                        style:
                        TextStyle(
                          fontFamily: "PoppinsMedium",
                          fontSize: 16,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
