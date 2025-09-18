/// Cascades are like scope functions in kotlin

class BigObject {
  int anInt = 0;
  String aString = '';
  List<double> aList = [];
  bool _done = false;

  void allDone() {
    _done = true;
  }
}

BigObject fillBigObject(BigObject obj) {
  // Create a single statement that will update and return obj:
  return obj
    ..anInt = 1
    ..aString = 'String!'
    ..aList = [3.0]
    ..allDone(); // cascade
}

void main() {
  BigObject obj;
  obj = fillBigObject(BigObject());
  print(obj.anInt);
  print(obj.aString);
  print(obj.aList);
  print(obj._done);
}
