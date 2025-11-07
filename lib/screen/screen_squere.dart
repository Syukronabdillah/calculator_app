import 'package:calculator/utils/color_constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_masked_text2/flutter_masked_text2.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';

import '../widget/card_total.dart';

class ScreenSquere extends StatefulWidget {
  const ScreenSquere({super.key});

  @override
  State<ScreenSquere> createState() => _ScreenSquereState();
}

class _ScreenSquereState extends State<ScreenSquere> {
  final MoneyMaskedTextController controller = MoneyMaskedTextController(
    thousandSeparator: '.',
    precision: 0,
    decimalSeparator:'',
  );

  double hitungLuas = 0;
  double hitungKeliling = 0;
  final double minimunAngka = 0;

  String formattedTotalKeliling = '';
  String formattedTotalLuas = '';

  void hitungTotal(){
    String cleanValue = controller.text.replaceAll(".", ".");
    double inputValue = double.tryParse(cleanValue) ?? 0;

  if(inputValue >= minimunAngka){
    setState(() {
      hitungLuas = inputValue * inputValue;
      hitungKeliling = inputValue * 4;

      formattedTotalLuas = NumberFormat.currency().format(hitungLuas);
      formattedTotalKeliling = NumberFormat.currency().format(hitungKeliling);
    });

  }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colorconstant.colorPrimary,
        title: Text(
          "Squere",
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
              "assets/images/ic_square.png",
              width: 150,
              height: 150,
            ),
            cardSquare(),
            cardResultTotal(),
          ],
        ),
      ),
    );
  }

  Container cardSquare() {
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
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Masukan angka yang ingin di hitung (Cm)",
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
                  "Hitung Squere",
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

  Widget cardResultTotal() {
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
