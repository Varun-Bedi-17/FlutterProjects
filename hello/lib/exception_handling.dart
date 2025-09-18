void main() {
  // Throwing Exception
  // throw Exception('Something bad happened.');
  // throw 'Waaaaaaah!';

  try {
    // Code that might throw an exception
  } catch (e, stacktrace) {
    print(e);
    print(stacktrace);
    // Code to handle the exception
  } finally {
    // Code that runs regardless of whether an exception occurred or not
  }

  /// Catch Specific exception
  try {
    // Code that might throw an exception
  } on FormatException catch (e) {
    // Handle ExceptionType1
  } on Exception catch (e) {
    // Handle ExceptionType2
  } catch (e) {
    // Catch any other exceptions

    //If you can’t completely handle the exception, use the rethrow keyword to propagate the exception:
    rethrow;
  } finally {
    // Code that runs regardless of whether an exception occurred or not
  }
}
