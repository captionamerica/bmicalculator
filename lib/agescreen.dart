import 'package:flutter/material.dart';
import 'bmicalculate.dart';
import 'heightscreen.dart';import 'package:provider/provider.dart';

class Agescreen extends StatefulWidget {
  const Agescreen({super.key});
  @override
  State<Agescreen> createState() => _AgescreenState();
}
class _AgescreenState extends State<Agescreen> {
  int lowervalue = 0;
  int uppervalue = 100;
  int Age = 1;
  @override
  void initState() {
    super.initState();
    // Initialize local _age from provider if needed, or set a default
    Age = Provider.of<BMIModel>(context, listen: false).age ?? 25;
  }
  Widget build(BuildContext context) {
    return Scaffold(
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
            IconButton(
              icon: const Icon(Icons.more_vert, color: Colors.white),
              onPressed: () {},
            ),
          ],
        ),
        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  child: Text(
                    "Select Your Age",
                    style: TextStyle(color: Color(0xFFebf3d0), fontSize: 45),
                  ),
                ),
                Container(
                  child: Text(
                    Age.toString(),
                    style: TextStyle(color: Color(0xFFebf3d0), fontSize: 60),
                  ),
                ),
                SizedBox(
                  width: 300,
                  child: SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      trackHeight: 30.0,
                      trackShape: const RoundedRectSliderTrackShape(),
                      activeTrackColor: Color(0xFFebf3d0),
                      inactiveTrackColor: const Color(0xFF1f323a),
                      thumbShape: const RoundSliderThumbShape(
                          enabledThumbRadius: 5.0),
                      thumbColor: Color(0xFF141e28),
                      overlayColor: Colors.white.withAlpha(32),
                      overlayShape: const RoundSliderOverlayShape(
                          overlayRadius: 5.0),
                      tickMarkShape: const RoundSliderTickMarkShape(),
                      activeTickMarkColor: Colors.white,
                      inactiveTickMarkColor: Colors.grey,
                      valueIndicatorShape:
                      const PaddleSliderValueIndicatorShape(),
                      valueIndicatorColor: Colors.white,
                      valueIndicatorTextStyle: const TextStyle(
                        color: Colors.black,
                      ),
                    ),
                    child: Slider(
                      value: Age.toDouble(),
                      min: lowervalue.toDouble(),
                      max: uppervalue.toDouble(),
                      label: Age.toStringAsFixed(1),
                      onChanged: (double value) {
                        setState(() {
                          Age = value.round();
                        });
                      },
                    ),
                  ),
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
                          Provider.of<BMIModel>(context, listen: false).SetAge(Age);
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => Heightscreen()),
                          );
                        },
                        child: Text(
                          "Next",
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
      );

  }
}
