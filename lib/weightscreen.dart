import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'finalscreen.dart';

import 'bmicalculate.dart';
class Weightscreen extends StatefulWidget {
  const Weightscreen({super.key});
  @override
  State<Weightscreen> createState() => _WeightscreenState();
}
class _WeightscreenState extends State<Weightscreen> {
  double weight=30;
  @override
  void initState() {
    super.initState();
    // Initialize local weight from provider if needed, or set a default
    weight = Provider.of<BMIModel>(context, listen: false).weight ?? 30;
  }
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Color(0xFF141e28),
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          actions: [
            IconButton(onPressed: (){}, icon: Icon(Icons.more_vert, color: Colors.white,))
          ],
        ),
        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [

                Text("Select Weight", style: TextStyle(color: Color(0xFFebf3d0), fontSize: 45,fontWeight: FontWeight.bold),),
                Text(weight.toStringAsFixed(1), style: TextStyle(color: Color(0xFFebf3d0), fontSize: 100,)),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1f323a),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: DropdownButtonHideUnderline(child:
                  DropdownButton <String>(
                    value: "Kilograms",
                    icon: Icon(Icons.keyboard_arrow_down,color: Colors.white,),
                    dropdownColor: Color(0xFF1f323a),
                    style: const TextStyle(
                        color: Colors.white, fontSize: 16),
                    items: <String>["Kilograms", "In lbs", "In Pound"].map((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    onChanged: (_) {},
                  )
                  ),
                ),
                SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    trackHeight: 60.0,
                    activeTrackColor: Color(0xFFebf3d0),
                    inactiveTrackColor: const Color(0xFF1f323a),
                    trackShape: RoundedRectSliderTrackShape(),
                    // inactiveTrackColor: Color(0xFFebf3d0),
                    thumbColor: Color(0xFFebf3d0),
                    valueIndicatorColor: Color(0xFF141e28),
                    valueIndicatorTextStyle: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                    overlayColor: Color(0xFF2C3545),
                    thumbShape: RoundSliderThumbShape(enabledThumbRadius: 10.0),
                    overlayShape: RoundSliderOverlayShape(overlayRadius: 28.0),
                  ),
                  child: Slider(
                        value: weight,
                        min: 0,
                        max: 100,
                        label: weight.toStringAsFixed(1),
                        onChanged: (double value) {
                          setState(() {
                            weight = value;
                          });
                        },
                      ),

                  ),
                SizedBox(
                  height: 50,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [


                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        "Prev",
                        style: TextStyle(color: Color(0xFFebf3d0), fontSize: 20),
                      ),
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30.0),
                        ),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 40, vertical: 16),
                        backgroundColor: Color(0xFF1f323a),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        // Access the BMIModel provider
                        final bmiModel = Provider.of<BMIModel>(context, listen: false);
                        // Set the weight in the model
                        bmiModel.setWeight(weight);
                        // Calculate BMI
                        bmiModel.calculatebmi();
                        // Navigate to the final screen
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Resultscreen()),
                        );
                      },
                      child: Text(
                        "Calculate",
                        style: TextStyle(color: Color(0xFF1f323a), fontSize: 20),
                      ),
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30.0),
                        ),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 40, vertical: 16),
                        backgroundColor: Color(0xFFebf3d0),
                      ),
                    ),
                  ],
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}
