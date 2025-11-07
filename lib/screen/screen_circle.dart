import 'package:flutter/material.dart';
import 'package:flutter_masked_text2/flutter_masked_text2.dart';

import '../utils/color_constant.dart';
import '../widget/card_total.dart';

class ScreenCircle extends StatefulWidget {
  const ScreenCircle({super.key});

  @override
  State<ScreenCircle> createState() => _ScreenCircleState();
}

class _ScreenCircleState extends State<ScreenCircle> {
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

  void hitungTotal() {
    String cleanValue = controller.text.replaceAll(".", ".");
    double inputValue = double.tryParse(cleanValue) ?? 0;


    if(inputValue >= minimunAngka){
      setState(() {
        hitungLuas = 3.14159265 * inputValue * inputValue;
        hitungKeliling = 2 * 3.14159265 * inputValue;
      });

    }
  }
    @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colorconstant.colorPrimary,
        title: Text(
          "Circle",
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
              "assets/images/ic_circle.png",
              width: 150,
              height: 150,
            ),
            cardCircle(),
            cardResultTotal(),
          ],
        ),
      ),
    );
  }

  Container cardCircle() {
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
                labelText: "Masukan angka Jari-Jari",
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
                  "Hitung Circle",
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
