/// synchronous operation: A synchronous operation blocks other operations from executing until it completes.
/// synchronous function: A synchronous function only performs synchronous operations.
/// asynchronous operation: Once initiated, an asynchronous operation allows other operations to execute before it completes.
/// asynchronous function: An asynchronous function performs at least one asynchronous operation and can also perform synchronous operations.

/// Future : A future represents the result of an asynchronous operation, and can have two states: uncompleted or completed.
// A Future<T> instance produces a value of type T.
// If a future doesn’t produce a usable value, then the future’s type is Future<void>.
// When you call a function that returns a future, the function queues up work to be done and returns an uncompleted future.
// When a future’s operation finishes, the future completes with a value or with an error.

Future<void> fetchUsersOrder() {
  // Imagine that this function is fetching user info from another service or database.
  return Future.delayed(const Duration(seconds: 2), () => print('Large Latte'));
}

/// Synchronous Execution
/*void main() {
  fetchUserOrder();
  print('Fetching user order...');      // Print it first because we are not awaiting for fetUserOrder
}*/

/// Asynchronous Execution
/*Future<void> main() async{
  await fetchUserOrder();
  print('Fetching user order...');
}*/

Future<void> printOrderMessage() async {
  print('Awaiting user order...');
  var order = await fetchUserOrder();
  print('Your order is: $order');
}

Future<String> fetchUserOrder() {
  // Imagine that this function is more complex and slow.
  return Future.delayed(const Duration(seconds: 4), () => 'Large Latte');
}

void main() async {
  countSeconds(4);
  await printOrderMessage();
}

// You can ignore this function - it's here to visualize delay time in this example.
void countSeconds(int s) {
  for (var i = 1; i <= s; i++) {
    Future.delayed(Duration(seconds: i), () => print(i));
  }
}
