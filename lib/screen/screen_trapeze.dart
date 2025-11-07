import 'package:flutter/material.dart';
import 'package:flutter_masked_text2/flutter_masked_text2.dart';

import '../utils/color_constant.dart';
import '../widget/card_total.dart';

class ScreenTrapeze extends StatefulWidget {
  const ScreenTrapeze({super.key});

  @override
  State<ScreenTrapeze> createState() => _ScreenTrapezeState();
}

class _ScreenTrapezeState extends State<ScreenTrapeze> {
  final MoneyMaskedTextController controller1 = MoneyMaskedTextController(
    thousandSeparator: '.',
    precision: 0,
    decimalSeparator: '',
  );

  final MoneyMaskedTextController controller2 = MoneyMaskedTextController(
    thousandSeparator: '.',
    precision: 0,
    decimalSeparator: '',
  );

  final MoneyMaskedTextController controller3 = MoneyMaskedTextController(
    thousandSeparator: '.',
    precision: 0,
    decimalSeparator: '',
  );

  final MoneyMaskedTextController controller4 = MoneyMaskedTextController(
    thousandSeparator: '.',
    precision: 0,
    decimalSeparator: '',
  );

  double hitungLuas = 0;
  double hitungKeliling = 0;
  final double minimunAngka = 1;

  String formattedTotalKeliling = '';
  String formattedTotalLuas = '';

  void hitungTotal() {
    String cleanValueA = controller1.text.replaceAll(".", ".");
    double inputValueA = double.tryParse(cleanValueA) ?? 0;

    String cleanValueB = controller2.text.replaceAll(".", ".");
    double inputValueB = double.tryParse(cleanValueB) ?? 0;

    String cleanValueT = controller3.text.replaceAll(".", ".");
    double inputValueT = double.tryParse(cleanValueT) ?? 0;

    String cleanValueM = controller3.text.replaceAll(".", ".");
    double inputValueM = double.tryParse(cleanValueM) ?? 0;


    if (inputValueA >= minimunAngka) {
      setState(() {
        hitungLuas = inputValueA + inputValueB * inputValueT / 2;
        hitungKeliling = inputValueA + inputValueB + 2 * inputValueM;
      });
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colorconstant.colorPrimary,
        title: Text(
          "Trapeze",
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
              "assets/images/ic_trapeze.png",
              width: 150,
              height: 150,
            ),
            cardTrapeze(),
            cardResultTotal(),
          ],
        ),
      ),
    );
  }

  cardTrapeze() {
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
                labelText: "Masukan angka Atas",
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
                labelText: "Masukan angka Bawah",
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
                labelText: "Masukan angka Tinggi",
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
              controller: controller4,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Masukan angka Miring",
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
                onPressed: () {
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
                  "Hitung Trapeze",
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
