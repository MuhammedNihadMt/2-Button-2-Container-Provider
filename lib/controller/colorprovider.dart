import 'package:flutter/material.dart';
import 'package:learning30/model/colormodel.dart';


class ColorProvider extends ChangeNotifier {

  ColorModel colorModel = ColorModel(
    firstContainerColor: Colors.grey,
    secondContainerColor: Colors.grey,
  );

  void changeFirstContainerColor() {
    colorModel.firstContainerColor = Colors.red;
    notifyListeners();
  }

  void changeSecondContainerColor() {
    colorModel.secondContainerColor = Colors.blue;
    notifyListeners();
  }
}