import 'package:flutter/material.dart';
import 'package:im_flutter/models/manage_alert_model.dart';
import 'package:im_flutter/utils/utils.dart';
import '../../services/api_service.dart';
import '../../utils/custom_exception.dart';

class ManageAlertScreen extends StatefulWidget {
  const ManageAlertScreen({super.key});

  @override
  State<ManageAlertScreen> createState() => _ManageAlertScreenState();
}

class _ManageAlertScreenState extends State<ManageAlertScreen> {
  final ApiService apiService = ApiService();

  int selectedTab = 0;
  late Future<ManageAlertModel> _manageAlertModel;

  List<String> items = const ['Daily', 'Weekly'];
  String selectedValue = 'Daily';
  bool isSelected = false;
  bool _isShowFullScreenLoader = false;

  @override
  void initState() {
    super.initState();
    _manageAlertModel = fetchData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding:
            const EdgeInsets.only(left: 10, right: 10, top: 50, bottom: 0.0),
        child: Column(
          children: [
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: Image.asset(
                    'assets/images/back_arrow_button.png',
                    width: 25,
                    height: 25,
                  ),
                ),
                const Text('Manage Alerts',
                    style: TextStyle(
                        color: Colors.black87,
                        fontSize: 20,
                        fontWeight: FontWeight.bold))
              ],
            ),
            Expanded(
              child: FutureBuilder<ManageAlertModel>(
                future: _manageAlertModel, // Use the Future variable
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    final customException = ErrorHandler.handleError(snapshot.error);
                    if (customException.type == ExceptionType.networkError) {
                      // Show a network error alert dialog or Snackbar
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                              'assets/images/no_network_connection_image.png',
                              width: double.infinity,
                              height:
                                  MediaQuery.of(context).size.height * 0.25),
                          const Padding(padding: EdgeInsets.only(top: 20.0)),
                          const Text('No internet connection',
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87))
                        ],
                      );
                    }
                    return Center(child: Text('Error: ${snapshot.error}'));
                  } else {
                    var responseList = snapshot.data;
                    if (responseList == null ||
                        responseList.alerts?.isEmpty == true) {
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset('assets/images/no_manage_alert.png',
                              width: double.infinity,
                              height:
                                  MediaQuery.of(context).size.height * 0.25),
                          const Padding(padding: EdgeInsets.only(top: 20.0)),
                          const Text('No Alerts!',
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87))
                        ],
                      );
                    } else {
                      var alertList = responseList.alerts;
                      return RefreshIndicator(
                        onRefresh: () async {
                          setState(() {
                            _manageAlertModel = fetchData();
                          });
                        },
                        child: Stack(children: [
                          ListView.builder(
                              itemCount: alertList!.length,
                              padding: const EdgeInsets.only(top: 5.0, bottom: 10.0),
                              itemBuilder: (context, index) {
                                selectedValue = alertList[index].searchFrequency ?? 'Daily';
                                return Card(
                                    color: Colors.white,
                                    shape: RoundedRectangleBorder(
                                        side: const BorderSide(
                                            color: Color(0x59000000),
                                            width: 0.2),
                                        borderRadius:
                                            BorderRadius.circular(8.0)),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 5.0, vertical: 10),
                                      child: Row(children: [
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(right: 5.0),
                                          child: Image.asset(
                                              'assets/images/alert_card_icon.png',
                                              width: 34,
                                              height: 34),
                                        ),
                                        Expanded(
                                            child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              alertList[index].searchName!,
                                              style: TextStyle(
                                                  color: alertList[index].searchIsEmailAlert!  ? Colors.black87 : const Color(0xFFE0E0E0),
                                                  fontSize: 14.0,
                                                  fontWeight: FontWeight.bold),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            Text(
                                              '${alertList[index].searchName!} opportunities',
                                              style: TextStyle(
                                                color: alertList[index].searchIsEmailAlert!  ? Colors.black87 : const Color(0xFFE0E0E0),
                                                fontSize: 12.0,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                            )
                                          ],
                                        )),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 5.0),
                                          child: SizedBox(
                                            width: 80.0,
                                            height: 30.0,
                                            child: DropdownButtonFormField(
                                              value: selectedValue,
                                              items: items.map((item) {
                                                return DropdownMenuItem(
                                                  value: item,
                                                  child: Text(
                                                    item,
                                                    style: TextStyle(
                                                        color: alertList[index].searchIsEmailAlert!  ? Colors.black87 : const Color(0xFFE0E0E0),
                                                        fontSize: 12.0),
                                                  ),
                                                );
                                              }).toList(),
                                              onChanged: (dynamic newValue) {
                                                 _changeFrequencyOfAlert(
                                                    alertList[index].searchFrequency ?? 'Daily',
                                                    newValue,
                                                    alertList[index].searchGUID);
                                                setState(() {
                                                  _manageAlertModel = fetchData();
                                                });
                                              },
                                              decoration: InputDecoration(
                                                  enabledBorder: OutlineInputBorder(
                                                      borderSide: const BorderSide(
                                                          color:
                                                              Color(0xFF8D1A0F),
                                                          width: 0.0),
                                                      borderRadius: BorderRadius.circular(
                                                          5),
                                                      gapPadding: 0),
                                                  disabledBorder: OutlineInputBorder(
                                                      borderSide: const BorderSide(
                                                          color:
                                                              Color(0xFF8D1A0F),
                                                          width: 0.0),
                                                      borderRadius: BorderRadius.circular(
                                                          5),
                                                      gapPadding: 0),
                                                  focusedBorder: OutlineInputBorder(
                                                      borderSide: const BorderSide(
                                                          color:
                                                              Color(0xFF8D1A0F),
                                                          width: 0.0),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              5),
                                                      gapPadding: 0),
                                                  border: OutlineInputBorder(
                                                      borderSide: const BorderSide(color: Color(0xFF8D1A0F), width: 0.0),
                                                      borderRadius: BorderRadius.circular(5),
                                                      gapPadding: 0),
                                                  filled: true,
                                                  fillColor: alertList[index].searchIsEmailAlert!  ? const Color(0xFF8D1A0F) : const Color(0xFFE0E0E0),
                                                  contentPadding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 8.0)),
                                              style: const TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 12.0),
                                              alignment: Alignment.center,
                                              iconEnabledColor: Colors.white,
                                              dropdownColor: Colors.white,
                                              padding: EdgeInsets.zero,
                                            ),
                                          ),
                                        ),
                                        GestureDetector(
                                          onTap: () async {
                                            if(alertList[index].searchIsEmailAlert == true){
                                              if(await _stopAlert(alertList[index].searchGUID)){
                                                setState(() {
                                                  alertList[index].searchIsEmailAlert = false;
                                                });
                                              }
                                            }else{
                                              if(await _startAlert(alertList[index].searchGUID)){
                                                setState(() {
                                                  alertList[index].searchIsEmailAlert = true;
                                                });
                                              }
                                            }
                                          },
                                          child: Container(
                                            height: 20,
                                            width: 34,
                                            decoration: BoxDecoration(
                                                color: alertList[index].searchIsEmailAlert!  ? const Color(0xFFD43838) : const Color(0xFFE0E0E0),
                                                shape: BoxShape.circle),
                                          ),
                                        ),
                                      ]),
                                    ));
                              }),
                          if (_isShowFullScreenLoader)
                            const Stack(
                              children: [
                                ModalBarrier(
                                  dismissible: false,
                                  color: Colors.white60,
                                ),
                                Center(
                                  child: CircularProgressIndicator(),
                                ),
                              ],
                            ),
                        ]),
                      );
                    }
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<ManageAlertModel> fetchData() async {
    try {
      var bodyParam = <String, dynamic>{
        "userEmail": "testing+200102@instantmarkets.com",
        "userID": 134048,
        "pagenum": 1,
      };
      final data = await apiService.post('v3/alert/view/', bodyParam);
      return ManageAlertModel.fromJson(data);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> _changeFrequencyOfAlert(oldValue, newValue, alertId) async {
    setState(() {
      _isShowFullScreenLoader = true;
    });

    try {
      var bodyParam = <String, dynamic>{
        "userEmail": "testing+200102@instantmarkets.com",
        "userID": 134048,
        "alertFrequency":newValue == 'Daily' ? 1440 : 10080,
        "alertId": alertId
      };
      final data = await apiService.post('v2/alert/edit/', bodyParam);
      String response = data['message'];
      if (response == "Alert successfully updated.") {

      }else{
        Utils.showErrorSnackbar(context, response);
      }
      setState(() {
        _isShowFullScreenLoader = false;
      });
    } catch (e) {
      Utils.showErrorSnackbar(context, 'Something went wrong');
      setState(() {
        _isShowFullScreenLoader = false;
      });
    }
  }

  Future<bool> _stopAlert(alertId) async {
    setState(() {
      _isShowFullScreenLoader = true;
    });

    try {
      var bodyParam = <String, dynamic>{
        "userEmail": "testing+200102@instantmarkets.com",
        "alertId": alertId
      };
      final data = await apiService.put('v2/alert/delete/', bodyParam);
      String response = data['message'];
      if (response == "Turned off alert successfully.") {
        setState(() {
          _isShowFullScreenLoader = false;
        });
        return true;
      }else{
        Utils.showErrorSnackbar(context, response);
      }
      setState(() {
        _isShowFullScreenLoader = false;
      });
    } catch (e) {
      Utils.showErrorSnackbar(context, 'Something went wrong $e');
      setState(() {
        _isShowFullScreenLoader = false;
      });
    }
    return false;
  }

  Future<bool> _startAlert(alertId) async {
    setState(() {
      _isShowFullScreenLoader = true;
    });

    try {
      var bodyParam = <String, dynamic>{
        "userEmail": "testing+200102@instantmarkets.com",
        "alertId": alertId
      };
      final data = await apiService.put('v2/alert/enable/', bodyParam);
      String response = data['message'];
      if (response == "Turned on alert successfully.") {
        setState(() {
          _isShowFullScreenLoader = false;
        });
        return true;
      }else{
        Utils.showErrorSnackbar(context, response);
      }
      setState(() {
        _isShowFullScreenLoader = false;
      });
    } catch (e) {
      Utils.showErrorSnackbar(context, 'Something went wrong $e');
      setState(() {
        _isShowFullScreenLoader = false;
      });
    }
    return false;
  }
}
