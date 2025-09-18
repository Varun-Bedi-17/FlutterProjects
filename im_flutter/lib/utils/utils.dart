import 'package:flutter/material.dart';

class Utils {
  static void showErrorSnackbar(BuildContext context, String message) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  static void showBottomSheet(BuildContext context,String title, String description, String btnText,void Function(String) btnPressed, bool isAlertBottomSheet){
    TextEditingController textEditingController = TextEditingController();
    showModalBottomSheet(
        context: context,
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(15.0),
          ),
        ),
        isScrollControlled: true,
        useRootNavigator: true,
        builder: (bottomSheetContext){
          return Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(bottomSheetContext).viewInsets.bottom, // Handle keyboard overlap
              left: 10.0,
              right: 10.0,
              top: 10.0,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    // Center the container
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Container(
                          height: 2,
                          width: 30,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(title, style: const TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold, color: Color(0xA6000000))),
                  const SizedBox(height: 10.0),
                  Text(description, style: const TextStyle(fontSize: 14.0, fontWeight: FontWeight.bold, color: Color(0xA6000000)), textAlign: TextAlign.center),
                  const SizedBox(height: 10.0),
                  TextField(
                    controller: textEditingController,
                    style: const TextStyle(color: Color(0xA6000000)),
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                          borderSide: const BorderSide(),
                          borderRadius: BorderRadius.circular(12)
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                      onPressed: () {
                        Navigator.pop(bottomSheetContext);
                        // Call the passed function with the TextField value
                        btnPressed(textEditingController.text);
                      },
                      child: Text(btnText)
                  ),
                  const SizedBox(height: 10.0),
                  if(isAlertBottomSheet)
                    const Text('You can unsubscribe anytime. We respect your privacy.', style: TextStyle(fontSize: 12.0, color: Color(0xA6000000)))
                ]
            ),
          );
        }
    );
  }
}