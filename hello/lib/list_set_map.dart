void main() {
  final aList = ['one', 'two', 'three', 2];
  final aSetOfStrings = {'one', 'two', 'three'};
  final aMapOfStringsToInts = {
    'one': 1,
    'two': 2,
    'three': 3,
  };
  print(aList);
  print(aSetOfStrings);
  print(aMapOfStringsToInts);

  // We can also specify the type.
  final aListOfInts = <int>[];
  final aSetOfInts = <int>{};
  final aMapOfIntToDouble = <int, double>{};
}
