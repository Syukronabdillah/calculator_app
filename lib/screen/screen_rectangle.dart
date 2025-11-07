import 'package:flutter/material.dart';
import 'package:flutter_masked_text2/flutter_masked_text2.dart';
import 'package:intl/intl.dart';
import '../utils/color_constant.dart';
import '../widget/card_total.dart';

class ScreenRectangle extends StatefulWidget {
  const ScreenRectangle({super.key});

  @override
  State<ScreenRectangle> createState() => _ScreenRectangleState();
}

class _ScreenRectangleState extends State<ScreenRectangle> {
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


  double hitungLuas = 0;
  double hitungKeliling = 0;
  final double minimunAngka = 1;

  String formattedTotalKeliling = '';
  String formattedTotalLuas = '';

  void hitungTotal(){
    String cleanValueL = controller1.text.replaceAll(".", ".");
    double inputValueL = double.tryParse(cleanValueL) ?? 0;

    String cleanValueP = controller2.text.replaceAll(".", ".");
    double inputValueP = double.tryParse(cleanValueP) ?? 0;


    if(inputValueL >= minimunAngka){
      setState(() {
        hitungLuas = inputValueL * inputValueL;
        hitungKeliling = 2 * inputValueL * inputValueP;

        formattedTotalLuas = NumberFormat.currency().format(hitungLuas);
        formattedTotalKeliling = NumberFormat.currency().format(hitungKeliling);
      });

    };
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colorconstant.colorPrimary,
        title: Text(
          "Rectangle",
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
              "assets/images/ic_rectangle.png",
              width: 150,
              height: 150,
            ),
            cardRectangle(),
            cardResultTotal(),
          ],
        ),
      ),
    );
  }

 Container cardRectangle() {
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
               labelText: "Masukan angka panjang",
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
                 hitungTotal ();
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
                 "Hitung Rectangle",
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
