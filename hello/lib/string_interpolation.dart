void main() {
  assert(stringify(2, 3) == "2 3",
      "Your stringify method returned '${stringify(2, 3)}' instead of '2 3'");
  print("Success!");

  // Raw String Interpolation
  String path =
      r'C:\Users\JohnDoe\Documents'; // Raw strings (denoted by the r prefix) don't interpret escape characters.
  print('Path: $path');
}

String stringify(int x, int y) {
  return "$x $y";
}
