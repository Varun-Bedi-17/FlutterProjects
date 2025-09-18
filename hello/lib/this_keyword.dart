import 'dart:isolate';

class MyColor {
  int red;
  int green;
  int blue;

  MyColor(this.red, this.green, this.blue);

  ///Named and optional parameters.
  /*
  MyColor([this.red = 0, this.green = 0, this.blue = 0]);
  // or
  MyColor({this.red = 0, this.green = 0, this.blue = 0});
  */
}

void main() {
  final color = MyColor(80, 80, 128);
  print(color.toString());
}
