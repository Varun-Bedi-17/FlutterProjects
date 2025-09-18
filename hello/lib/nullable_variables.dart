String? name = "Varun";
String? address;

void main() {
  name = null;
  address = "Lucknow";
  print(name);
  print(address);

  // ??= assignment operator, which assigns a value to a variable only if that variable is currently null
  int? a;
  a ??= 3; // Assign n3 if a is null.
  print(a);
  a ??= 6;
  print(a);

  // null-aware operator is ??, which returns the expression on its left unless that expression’s value is null,
  // in which case it evaluates and returns the expression on its right.
  print(1 ?? 6);
  print(null ?? 12);

  // Conditional property access( ?. )
  String? nullStr;
  String? notNullStr = "jnkjn";

  print(nullStr?.toUpperCase());
  print(notNullStr?.toUpperCase());
}
