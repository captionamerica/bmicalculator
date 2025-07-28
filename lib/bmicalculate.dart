import 'package:flutter/foundation.dart';
enum Gender{male,female,transgender}
class BMIModel extends ChangeNotifier {
  int? _age;
  double _height = 5.5;
  double _weight = 30;
  Gender? _gender;
  double?_bmi;
  String?_bmicategory;

//   getters 
  int? get age => _age;

  double? get height => _height;

  double? get weight => _weight;

  double? get bmi => _bmi;

  String? get bmicategory => _bmicategory;

//   setters to set their value;

  void SetAge(int? newage) {
    _age = newage;
  }

  void setGender(Gender? newGender) {
    _gender = newGender;
    notifyListeners();
  }

  void setHeight(double newHeight) {
    _height = newHeight;
    notifyListeners();
  }

  void setWeight(double newWeight) {
    _weight = newWeight;
    notifyListeners();
  }

  void calculatebmi() {
    if (_height <= 0 || _weight <= 0) {
      _bmi = null;
      _bmicategory = null;
      notifyListeners();
      return;
    }
    double heightinmeters = _height * 0.3048;
    if (heightinmeters <= 0) {
      _bmi = null;
      _bmicategory = null;
      notifyListeners();
      return;
    }
    _bmi = _weight / (heightinmeters * heightinmeters);
    _setBMICategory();
    notifyListeners();
  }
  void _setBMICategory(){
    if(_bmi==null){
      _bmicategory = null;
      return;
    }
    if (_bmi! < 18.5) {
      _bmicategory = "Underweight";
    } else if (_bmi! < 24.9) {
      _bmicategory = "Normal weight";
    } else if (_bmi! < 29.9) {
      _bmicategory = "Overweight";
    } else {
      _bmicategory = "Obesity";
    }
// You can add more categories or refine based on age/gender if needed for specific guidelines
  }
  void reset() {
    _age = null;
    _gender = null;
    _height = 5.5; // Default or last known
    _weight = 70;  // Default or last known
    _bmi = null;
    _bmicategory = null;
    notifyListeners();
  }
}