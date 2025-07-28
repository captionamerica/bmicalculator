import 'package:flutter/material.dart';
import 'bmicalculate.dart';
import 'main.dart';
import 'package:syncfusion_flutter_sliders/sliders.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:intl/intl.dart';
import 'weightscreen.dart';
import 'package:provider/provider.dart';
class Heightscreen extends StatefulWidget {
  const Heightscreen({super.key});

  @override
  State<Heightscreen> createState() => _HeightscreenState();
}

class _HeightscreenState extends State<Heightscreen> {
  double height = 5.5;

  @override
  void initState() {
    super.initState();
    // Initialize local height from provider if available, or set a default
    // Note: Provider.of needs to be called within a method that has access to context,
    // like didChangeDependencies or build, if not using listen: false in initState.
    height = Provider.of<BMIModel>(context, listen: false).height ?? 5.5;
  }

  @override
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Select Height",
                          style: TextStyle(
                            fontSize: 40,
                            color: Color(0xFFebf3d0),
                          ),
                        ),
                        Text(
                          height.toStringAsFixed(1),
                          style: TextStyle(
                            fontSize: 100,
                            color: Color(0xFFebf3d0),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1f323a),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: "In Feet",
                              icon: Icon(
                                Icons.keyboard_arrow_down,
                                color: Colors.white,
                              ),
                              dropdownColor: Color(0xFF1f323a),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                              items:
                                  <String>[
                                    "In Feet",
                                    "In Meters",
                                    "In Centimeters",
                                  ].map((String value) {
                                    return DropdownMenuItem<String>(
                                      value: value,
                                      child: Text(value),
                                    );
                                  }).toList(),
                              onChanged: (_) {},
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(width: 28),
                    SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        trackHeight: 60.0,
                        activeTrackColor: Color(0xFFebf3d0),
                        inactiveTrackColor: const Color(0xFF1f323a),
                        trackShape: RoundedRectSliderTrackShape(),
                        // inactiveTrackColor: Color(0xFFebf3d0),
                        thumbColor: Color(0xFF141e28),
                        valueIndicatorColor: Color(0xFF141e28),
                        valueIndicatorTextStyle: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                        overlayColor: Colors.white.withAlpha(32),
                        thumbShape: RoundSliderThumbShape(
                          enabledThumbRadius: 10.0,
                        ),
                        overlayShape: RoundSliderOverlayShape(
                          overlayRadius: 28.0,
                        ),
                      ),
                      child: SizedBox(
                        height: 600,
                        child: RotatedBox(
                          quarterTurns: 3,
                          child: Slider(
                            value: height,
                            min: 3,
                            max: 7,
                            divisions: 120,
                            label: height.toStringAsFixed(1),
                            onChanged: (double value) {
                              setState(() {
                                height = value;
                              });
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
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
                        style: TextStyle(
                          color: Color(0xFFebf3d0),
                          fontSize: 20,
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
                        backgroundColor: Color(0xFF1f323a),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        Provider.of<BMIModel>(context, listen: false).setHeight(height);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Weightscreen(),
                          ),
                        );
                      },
                      child: Text(
                        "Next",
                        style: TextStyle(
                          color: Color(0xFF1f323a),
                          fontSize: 20,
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
