import 'package:flutter/material.dart';
import 'package:flutter_masked_text2/flutter_masked_text2.dart';
import 'package:gap/gap.dart';

import '../utils/color_constant.dart';
import '../widget/card_total.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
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

  double hasilTotal = 0;
  final double minimumAngka = 0;

  void hitungPlus() {
    String cleanValue1 = controller1.text.replaceAll(".", ".");
    double inputValue1 = double.tryParse(cleanValue1) ?? 0;

    String cleanValue2 = controller2.text.replaceAll(".", ".");
    double inputValue2 = double.tryParse(cleanValue2) ?? 0;


    if(inputValue1 >= minimumAngka){
      setState(() {
        hasilTotal = inputValue1 + inputValue2;
      });

    }
  }

  void hitungMin() {
    String cleanValue1 = controller1.text.replaceAll(".", ".");
    double inputValue1 = double.tryParse(cleanValue1) ?? 0;

    String cleanValue2 = controller2.text.replaceAll(".", ".");
    double inputValue2 = double.tryParse(cleanValue2) ?? 0;


    if(inputValue1 >= minimumAngka){
      setState(() {
        hasilTotal = inputValue1 - inputValue2;
      });

    }
  }

  void hitungBagi() {
    String cleanValue1 = controller1.text.replaceAll(".", ".");
    double inputValue1 = double.tryParse(cleanValue1) ?? 0;

    String cleanValue2 = controller2.text.replaceAll(".", ".");
    double inputValue2 = double.tryParse(cleanValue2) ?? 0;


    if(inputValue1 >= minimumAngka){
      setState(() {
        hasilTotal = inputValue1 / inputValue2;
      });

    }
  }

  void hitungKali() {
    String cleanValue1 = controller1.text.replaceAll(".", "");
    double inputValue1 = double.tryParse(cleanValue1) ?? 0;

    String cleanValue2 = controller2.text.replaceAll(".", "");
    double inputValue2 = double.tryParse(cleanValue2) ?? 0;


    if(inputValue1 >= minimumAngka){
      setState(() {
        hasilTotal = inputValue1 * inputValue2;
      });

    }
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colorconstant.colorPrimary,
        title: Text(
          "Calculator",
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
              "assets/images/ic_calculator.png",
              width: 150,
              height: 150,
            ),
            cardCalculator(),
            cardResultTotal(),
          ],
        ),
      ),
    );
  }

 Container cardCalculator() {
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
               labelText: "Masukan angka untuk di hitung",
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
               labelText: "Masukan angka untuk di hitung",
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

           Row(
             mainAxisAlignment: MainAxisAlignment.center,
             children: [
               ElevatedButton(
                   onPressed: (){
                    hitungPlus ();
                   },
                   style: ElevatedButton.styleFrom(
                     backgroundColor: Colorconstant.colorPrimary,
                     shape: RoundedRectangleBorder(
                         borderRadius: BorderRadius.circular(12)
                     ),
                     padding: EdgeInsets.all(12),
                     minimumSize: const Size(10, 10),
                   ),
                   child: Text(
                     "+",
                     style: TextStyle(
                       fontFamily: "PoppinsMedium",
                       color: Colors.white,
                       fontSize: 25,
                     ),
                   )
               ),
               Gap(10),
               ElevatedButton(
                   onPressed: (){
                    hitungMin ();
                   },
                   style: ElevatedButton.styleFrom(
                     backgroundColor: Colorconstant.colorPrimary,
                     shape: RoundedRectangleBorder(
                         borderRadius: BorderRadius.circular(12)
                     ),
                     padding: EdgeInsets.all(12),
                     minimumSize: const Size(10, 10),
                   ),
                   child: Text(
                     "-",
                     style: TextStyle(
                       fontFamily: "PoppinsMedium",
                       color: Colors.white,
                       fontSize: 25,
                     ),
                   )
               ),
               Gap(10),
               ElevatedButton(
                   onPressed: (){
                    hitungBagi ();
                   },
                   style: ElevatedButton.styleFrom(
                     backgroundColor: Colorconstant.colorPrimary,
                     shape: RoundedRectangleBorder(
                         borderRadius: BorderRadius.circular(12)
                     ),
                     padding: EdgeInsets.all(12),
                     minimumSize: const Size(10, 10),
                   ),
                   child: Text(
                     ":",
                     style: TextStyle(
                       fontFamily: "PoppinsMedium",
                       color: Colors.white,
                       fontSize: 25,
                     ),
                   )
               ),

               Gap(10),
               ElevatedButton(
                   onPressed: (){
                    hitungKali ();
                   },
                   style: ElevatedButton.styleFrom(
                     backgroundColor: Colorconstant.colorPrimary,
                     shape: RoundedRectangleBorder(
                         borderRadius: BorderRadius.circular(12)
                     ),
                     padding: EdgeInsets.all(12),
                     minimumSize: const Size(10, 10),
                   ),
                   child: Text(
                     "Ⅹ",
                     style: TextStyle(
                       fontFamily: "PoppinsMedium",
                       color: Colors.white,
                       fontSize: 25,
                     ),
                   )
               ),

             ],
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
          title: "  Hasil",
          result: " Cm $hasilTotal  ",
          color: Colorconstant.colorPrimary,
        ),

      ],
    );
  }
}
