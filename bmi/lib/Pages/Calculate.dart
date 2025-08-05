import 'package:bmi/Colors/Colors.dart';
import 'package:bmi/Pages/result_screen.dart';
import 'package:flutter/material.dart';

class Calculate extends StatefulWidget {
  const Calculate({super.key});

  @override
  State<Calculate> createState() => _CalculateState();
}

class _CalculateState extends State<Calculate> {
  bool isMale = true;
  int height = 160;
  int weight = 50;
  int age = 15;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsGrid.backgroundColor,
      appBar: AppBar(
        backgroundColor: ColorsGrid.backgroundColor,
        leading: Icon(Icons.local_pizza_rounded),
        title: Text(
          "Bmindex",
          style: TextStyle(
            fontSize: 20,
            color: ColorsGrid.whiteColor,
          ),
        ),
      ),
      body: 
         Padding(
           padding: const EdgeInsets.all(15.0),
           child: Column(
            children: [
              maleAndFemale(),
              SizedBox(
                height: 15,
              ),
              HeightSlider(),
              SizedBox(
                height: 15,
              ),
              Weight_age(),
              SizedBox(
                height: 15,
              ),
              Button(context),
            ],
                   ),
         ),
      
    );
  }

Button(BuildContext context) {
    return 
           SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
              backgroundColor: ColorsGrid.primaryColor,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7))),   onPressed: () {
                double result = weight / (height*height*0.0001);
                Navigator.push(context, MaterialPageRoute(builder: (context) => ResultScreen(result: result),
                ),);
              }, child: Text('Calculate',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: ColorsGrid.whiteColor,
              ),) )
          );
        
  }

  Expanded Weight_age() {
    return Expanded(
          child: Row(
            children: [
              Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                        color: ColorsGrid.cardColor,
                        borderRadius: BorderRadius.circular(10)),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Weight',
                            style: TextStyle(
                              color: ColorsGrid.whiteColor,
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            weight.toString(),
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              color: ColorsGrid.whiteColor,
                            ),
                          ),
                          SizedBox(height: 10,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              IconButton(
                              style: IconButton.styleFrom(
                              backgroundColor: ColorsGrid.greyColor,
                              foregroundColor: ColorsGrid.whiteColor
                            ),
                            onPressed: () {
                              setState(() {
                                weight--;
                              });
                            },
                            icon: Icon(Icons.remove)),
                            IconButton(
                              style: IconButton.styleFrom(
                              backgroundColor: ColorsGrid.greyColor,
                              foregroundColor: ColorsGrid.whiteColor
                            ),
                            onPressed: () {
                              setState(() {
                                weight++;
                              });
                            },
                            icon: Icon(Icons.add)),
                            ]
                          )
                        ],
                      ),
                    ),
                  ),
              ),
    
              SizedBox(
                width: 16,
              ),
              Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                        color: ColorsGrid.cardColor,
                        borderRadius: BorderRadius.circular(10)),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'age',
                            style: TextStyle(
                              color: ColorsGrid.whiteColor,
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            age.toString(),
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              color: ColorsGrid.whiteColor,
                            ),
                          ),
                          SizedBox(height: 10,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              IconButton(
                              style: IconButton.styleFrom(
                              backgroundColor: ColorsGrid.greyColor,
                              foregroundColor: ColorsGrid.whiteColor
                            ),
                            onPressed: () {
                              setState(() {
                                age--;
                              });
                            },
                            icon: Icon(Icons.remove)),
                            IconButton(
                              style: IconButton.styleFrom(
                              backgroundColor: ColorsGrid.greyColor,
                              foregroundColor: ColorsGrid.whiteColor
                            ),
                            onPressed: () {
                              setState(() {
                                age++;
                              });
                            },
                            icon: Icon(Icons.add)),
                            ]
                          )
                        ],
                      ),
                    ),
                  ),
              ),
            ],
          ),
        );
  }

  Expanded HeightSlider() {
    return Expanded(
      child: Row(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                  color: ColorsGrid.cardColor,
                  borderRadius: BorderRadius.circular(10)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Height',
                    style: TextStyle(color: ColorsGrid.whiteColor),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        height.toString(),
                        style: TextStyle(
                          color: ColorsGrid.whiteColor,
                          fontSize: 35,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'cm',
                        style: TextStyle(
                          color: ColorsGrid.whiteColor,
                        ),
                      ),
                    ],
                  ),
                  Slider(
                    value: height.toDouble(),
                    onChanged: (value) {
                      setState(() {
                        height = value.toInt();
                      });
                    },
                    min: 70,
                    max: 220,
                    activeColor: ColorsGrid.primaryColor,
                    inactiveColor: ColorsGrid.greyColor,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Expanded maleAndFemale() {
    return Expanded(
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  isMale = true;
                });
              },
              child: Container(
                decoration: BoxDecoration(
                    color:
                        isMale ? ColorsGrid.primaryColor : ColorsGrid.cardColor,
                    borderRadius: BorderRadius.circular(10)),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.male,
                        size: 100,
                        color: ColorsGrid.whiteColor,
                      ),
                      Text(
                        'Male',
                        style: TextStyle(
                          color: ColorsGrid.whiteColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SizedBox(
            width: 16,
          ),
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  isMale = false;
                });
              },
              child: Container(
                decoration: BoxDecoration(
                    color:
                        isMale ? ColorsGrid.cardColor : ColorsGrid.primaryColor,
                    borderRadius: BorderRadius.circular(10)),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.female,
                        size: 100,
                        color: ColorsGrid.whiteColor,
                      ),
                      Text(
                        'FEMALE',
                        style: TextStyle(
                          color: ColorsGrid.whiteColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
