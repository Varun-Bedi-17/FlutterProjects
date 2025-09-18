/// Dart has two kinds of function parameters: positional and named.

void main() {
  print(sumAll(6, 9, 14));
  print("Sum iof optional parameter : ");
  print(sumIfNotNull(6, 9, 8, 7));

  print("Named parameters : ");
  printName('Dash', 'Dartisan');
  printName('John', 'Smith', middleName: 'Who');
  // printName('John', 'Smith', 'Who');            // Error : too many positional argument
  // Named arguments can be placed anywhere in the argument list
  printName('John', middleName: 'Who', 'Smith');
}

// Position parameter
int sumAll(int a, int b, int c) => a + b + c;

// Optional positional parameters
int sumIfNotNull(int a, int b, [int? c, int d = 5, int? e]) {
  int sum = a + b + d;
  if (c != null) sum += c;
  if (e != null) sum += e;
  print(a);
  print(b);
  print(c);
  print(d);
  print(e);
  return sum;
}

// Named parameters. They are optional unless they’re explicitly marked as required.
// A function can’t have both optional positional and named parameters.
void printName(String firstName, String lastName, {String? middleName}) {
  print('$firstName ${middleName ?? ''} $lastName');
}
