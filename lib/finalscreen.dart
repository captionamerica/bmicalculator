import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'bmicalculate.dart'; // Adjust path

class Resultscreen extends StatefulWidget {
  @override
  _ResultscreenState createState() => _ResultscreenState();
}

class _ResultscreenState extends State<Resultscreen> {
  @override
  void initState() {
    super.initState();
    // Calculate BMI when the screen is first displayed
    // Ensure all necessary data has been collected before navigating here
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<BMIModel>(context, listen: false).calculatebmi();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF141e28),
      appBar: AppBar(backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),),
      body: Center(
        child: Consumer<BMIModel>(
          // Use Consumer to listen to changes
          builder: (context, bmiModel, child) {
            if (bmiModel.bmi == null || bmiModel.bmicategory == null) {
              // This might happen if data is incomplete or calculation is in progress
              // or if calculateBMI() hasn't been called yet or resulted in null
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Calculating BMI...", style: TextStyle(fontSize: 20)),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      // Optionally allow recalculation or provide guidance
                      bmiModel.calculatebmi();
                    },
                    child: Text("Recalculate"),
                  ),
                  SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.popUntil(
                        context,
                        (route) => route.isFirst,
                      ); // Go back to the first screen
                      // Optionally reset the model
                      // bmiModel.reset();
                    },
                    child: Text("Start Over"),
                  ),
                ],
              );
            }

            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Text(
                    "Your BMI Is:",
                    style: TextStyle(color: Color(0xFFebf3d0),fontSize: 45, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Text(
                    bmiModel.bmi!.toStringAsFixed(
                      1,
                    ), // Display BMI with 1 decimal place
                    style: TextStyle(
                      fontSize: 60,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFebf3d0),
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Category: ${bmiModel.bmicategory!}",
                    style: TextStyle(
                      fontSize: 22,
                      color: _getCategoryColor(bmiModel.bmicategory!),
                    ),
                  ),
                  SizedBox(height: 30),
                  // You can add more interpretation or advice here

                  SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.popUntil(
                        context,
                        (route) => route.isFirst,
                      ); // Go back to the first screen
                      // Optionally reset the model if you want fresh inputs next time
                      // bmiModel.reset();
                    },
                    child: Text(
                      "Calculate Again",
                      style: TextStyle(color: Color(0xFF141e28),
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30.0),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 16,
                      ),
                      backgroundColor: Color(0xFFebf3d0),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
  // Helper functions for display
  Color _getCategoryColor(String category) {
    switch (category) {
      case "Underweight":
        return Colors.red;
      case "Normal weight":
        return Colors.green;
      case "Overweight":
        return Colors.orange;
      case "Obesity":
        return Colors.white;
      default:
        return Colors.grey;
    }
  }
}
