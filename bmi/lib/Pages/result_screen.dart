import 'package:bmi/Colors/Colors.dart';
import 'package:bmi/Pages/Calculate.dart';
import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.result});
  final double result;
  String getCategory() {
    if (result < 18.5) {
      return 'Underweight';
    } else if (result < 25) {
      return 'Normal';
    } else if (result < 30) {
      return 'Overweight';
    } else {
      return 'Obese';
    }
  }

  String getmessage() {
    if (result < 18.5) {
      return 'Your weight is below the healthy range, \nconsider adding more nutritious meals to your routine ';
    } else if (result < 25) {
      return 'your body weight is absolutely normal,\nGood job! ';
    } else if (result < 30) {
      return 'Your weight is slightly above the normal range, \nkeep up the good work on staying active ';
    } else {
      return 'Your weight is above the healthy range, \nbut with consistent effort, you can improve ';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsGrid.backgroundColor,
      appBar: AppBar(
          backgroundColor: ColorsGrid.backgroundColor,
          leading: IconButton(
              onPressed: () {
                Navigator.pop(context, Calculate());
              },
              icon: Icon(Icons.arrow_back,color: ColorsGrid.whiteColor,),)),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Your result',
              style: TextStyle(fontSize: 30, color: ColorsGrid.whiteColor),
            ),
            SizedBox(
              height: 30,
            ),
            Center(
              child: Container(
                height: 500,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: ColorsGrid.cardColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 90,
                      ),
                      Text(
                        getCategory(),
                        style: TextStyle(
                            color: const Color.fromARGB(255, 10, 231, 117),
                            fontSize: 22,
                            fontWeight: FontWeight.bold),
                      ),
                      SizedBox(
                        height: 70,
                      ),
                      Text(
                        result.toStringAsFixed(1).toString(),
                        style: TextStyle(
                          fontSize: 70,
                          color: ColorsGrid.whiteColor,
                        ),
                      ),
                      SizedBox(
                        height: 90,
                      ),
                      Text(
                        getmessage(),
                        style: TextStyle(
                            fontSize: 18,
                            color: ColorsGrid.whiteColor,
                            ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 16,),
            SizedBox(
            width: double.infinity,
            height: 80,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
              backgroundColor: ColorsGrid.primaryColor,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7))),   onPressed: () {
                Navigator.pop(context, Calculate());
              }, child: Text('Recalculate',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: ColorsGrid.whiteColor,
              ),) )
          ),
          ],
        ),
      ),
    );
  }
}
