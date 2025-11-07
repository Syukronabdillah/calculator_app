import 'package:flutter/material.dart';
import 'package:flutter_masked_text2/flutter_masked_text2.dart';
import 'package:intl/intl.dart';

import '../utils/color_constant.dart';
import '../widget/card_total.dart';

class ScreenTriangle extends StatefulWidget {
  const ScreenTriangle({super.key});

  @override
  State<ScreenTriangle> createState() => _ScreenTriangleState();
}

class _ScreenTriangleState extends State<ScreenTriangle> {
  final MoneyMaskedTextController controller1 = MoneyMaskedTextController(
    thousandSeparator: '.',
    precision: 0,
    decimalSeparator:'',
  );

  final MoneyMaskedTextController controller2 = MoneyMaskedTextController(
    thousandSeparator: '.',
    precision: 0,
    decimalSeparator:'',
  );

  final MoneyMaskedTextController controller3 = MoneyMaskedTextController(
    thousandSeparator: '.',
    precision: 0,
    decimalSeparator:'',
  );

  double hitungLuas = 0;
  double hitungKeliling = 0;
  final double minimunAngka = 1;

  String formattedTotalKeliling = '';
  String formattedTotalLuas = '';

  void hitungTotal(){
    String cleanValueT = controller1.text.replaceAll(".", ".");
    double inputValueT = double.tryParse(cleanValueT) ?? 0;

    String cleanValueA = controller2.text.replaceAll(".", ".");
    double inputValueA = double.tryParse(cleanValueA) ?? 0;

    String cleanValueS = controller2.text.replaceAll(".", ".");
    double inputValueS = double.tryParse(cleanValueA) ?? 0;


    if(inputValueT >= minimunAngka){
      setState(() {
        hitungLuas = 0.5 * inputValueA * inputValueT;
        hitungKeliling = inputValueA + inputValueS + inputValueS;

      });

    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colorconstant.colorPrimary,
        title: Text(
            "Triangle",
          style: TextStyle(
              color: Colors.white,
              fontFamily: 'PoppinsSemiBold',
              fontSize: 24
          ),
        ),
        leading: IconButton(onPressed: () {
          Navigator.pop(context);
        },
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Colors.white,
            size: 24,
          ),
        ),
      ),


      body: Center(
        child: Column(
          children: [
            SizedBox(
              height: 40,
            ),
            Image.asset(
              "assets/images/ic_triangle.png",
              width: 150,
              height: 150,
            ),
            cardTriangle(),
            cardResultTotal(),
          ],
        ),
      ),
    );
  }

  Container cardTriangle() {
    return Container(
      margin: EdgeInsets.all(24),
      padding: EdgeInsets.symmetric(
          horizontal: 26,
          vertical: 16
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
          spacing: 16,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Total yang mau di hitung",
              style: TextStyle(
                fontFamily: 'PoppinsMedium',
                color: Colorconstant.colorPrimary,
                fontSize: 14,
              ),
            ),
            TextField(
              controller: controller1,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Masukan angka tinggi",
                labelStyle: TextStyle(
                  color: Colorconstant.colorText,
                  fontSize: 14,
                ),
                fillColor: Colors.white,
                filled: true,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: Colorconstant.colorPrimary,
                    width: 2,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: Colorconstant.colorPrimary,
                    width: 2,
                  ),
                ),
              ),
            ),
            TextField(
              controller: controller2,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Masukan angka alas",
                labelStyle: TextStyle(
                  color: Colorconstant.colorText,
                  fontSize: 14,
                ),
                fillColor: Colors.white,
                filled: true,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: Colorconstant.colorPrimary,
                    width: 2,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: Colorconstant.colorPrimary,
                    width: 2,
                  ),
                ),
              ),
            ),
            TextField(
              controller: controller3,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Masukan angka sisi",
                labelStyle: TextStyle(
                  color: Colorconstant.colorText,
                  fontSize: 14,
                ),
                fillColor: Colors.white,
                filled: true,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: Colorconstant.colorPrimary,
                    width: 2,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: Colorconstant.colorPrimary,
                    width: 2,
                  ),
                ),
              ),
            ),

            ElevatedButton(
                onPressed: (){
                  hitungTotal();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colorconstant.colorPrimary,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)
                  ),
                  padding: EdgeInsets.all(12),
                  minimumSize: Size(double.infinity, 0),
                ),
                child: Text(
                  "Hitung Triangle",
                  style: TextStyle(
                    fontFamily: "PoppinsMedium",
                    color: Colors.white,
                  ),
                )
            ),
          ]
      ),
    );
  }

  cardResultTotal() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CardTotal(
          title: "Total Luas",
          result: " Cm $hitungLuas",
          color: Colorconstant.colorPrimary,
        ),
        const SizedBox(width: 20,),
        CardTotal(
          title: "Total Keliling",
          result: "Cm $hitungKeliling",
          color: Colorconstant.coloPurple,
        ),
      ],
    );
  }
}
