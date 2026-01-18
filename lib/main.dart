import 'package:flutter/material.dart';
import 'package:testingflutter/Splashscreen.dart';
import 'heightscreen.dart';
import 'agescreen.dart';
import 'package:provider/provider.dart';
import 'package:rflutter_alert/rflutter_alert.dart';
import 'bmicalculate.dart';
void main() {
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  MyApp({super.key});
  @override 
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context)=>BMIModel(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: splashScreen(),
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF141e28),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.white),
          onPressed: () {},
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  child: Text(
                    "Select Gender",
                    style: TextStyle(color: Color(0xFFebf3d0), fontSize: 45),
                  ),
                ),
                SizedBox(
                  height: 150,
                  width: 150,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Agescreen()),
                     );
                      },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF1f323a),
                      shape: CircleBorder(),
                      padding:
                          EdgeInsets
                              .zero, // Important for better centering in a circle
                    ),
                    child: Center(
                      // Center the Column within the ElevatedButton
                      child: Column(
                        mainAxisAlignment:
                            MainAxisAlignment
                                .center, // Centers children vertically within the Column
                        crossAxisAlignment:
                            CrossAxisAlignment
                                .center, // Centers children horizontally if Column is wider
                        children: <Widget>[
                          Icon(Icons.male, size: 40, color: Color(0xFFebf3d0)),
                          SizedBox(
                            height: 8,
                          ), // Optional: Add some space between icon and text
                          Text(
                            "Male",
                            style: TextStyle(
                              color: Color(0xFFebf3d0),
                              fontSize: 20,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 150,
                  width: 150,
                  child: ElevatedButton(
                    onPressed: () {Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Agescreen()),
                    );},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFebf3d0),
                      shape: CircleBorder(),
                      padding:
                          EdgeInsets
                              .zero, // Important for better centering in a circle
                    ),
                    child: Center(
                      // Center the Column within the ElevatedButton
                      child: Column(
                        mainAxisAlignment:
                            MainAxisAlignment
                                .center, // Centers children vertically within the Column
                        crossAxisAlignment:
                            CrossAxisAlignment
                                .center, // Centers children horizontally if Column is wider
                        children: <Widget>[
                          Icon(Icons.male, size: 40, color: Color(0xFF1f323a)),
                          SizedBox(
                            height: 8,
                          ), // Optional: Add some space between icon and text
                          Text(
                            "Female",
                            style: TextStyle(
                              color: Color(0xFF1f323a),
                              fontSize: 20,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 150,
                  width: 150,
                  child: ElevatedButton(
                    onPressed: () {
                      Alert(
                        context: context,
                        title: 'mmmmmmm hmmmmm',
                        desc: "",
                        image: SizedBox(
                          width: 250, // Specify the width you want
                          height: 250, // Specify the height you want
                          child: Image.asset("assets/images/alertimage.png",fit: BoxFit.contain),
                        ),
                      ).show();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF1f323a),
                      shape: CircleBorder(),
                      padding: EdgeInsets.zero, // Important for better centering in a circle
                    ),
                    child: Center(
                      // Center the Column within the ElevatedButton
                      child: Column(
                        mainAxisAlignment:
                            MainAxisAlignment
                                .center, // Centers children vertically within the Column
                        crossAxisAlignment:
                            CrossAxisAlignment
                                .center, // Centers children horizontally if Column is wider
                        children: <Widget>[
                          Icon(
                            Icons.transgender,
                            size: 40,
                            color: Color(0xFFebf3d0),
                          ),
                          SizedBox(
                            height: 8,
                          ), // Optional: Add some space between icon and text
                          Text(
                            "Transgender",
                            style: TextStyle(
                              color: Color(0xFFebf3d0),
                              fontSize: 20,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                //   put next button here
                SizedBox(
                  width: 130,
                  height: 60,
                  child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Agescreen()),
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
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
