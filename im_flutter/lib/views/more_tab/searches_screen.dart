import 'package:flutter/material.dart';
import 'package:im_flutter/models/search_model.dart';
import 'package:im_flutter/utils/utils.dart';
import '../../services/api_service.dart';
import '../../utils/custom_exception.dart';

class SearchesScreen extends StatefulWidget {
  const SearchesScreen({super.key});

  @override
  State<SearchesScreen> createState() => _SearchesScreenState();
}

class _SearchesScreenState extends State<SearchesScreen> {
  final ApiService apiService = ApiService();
  late Future<SearchModel> _searchModel;

  int selectedTab = 0;
  bool _isShowFullScreenLoader = false;

  @override
  void initState() {
    super.initState();
    _searchModel = fetchData();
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
                const Text('Searches',
                    style: TextStyle(
                        color: Colors.black87,
                        fontSize: 20,
                        fontWeight: FontWeight.bold))
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(top: 15.0, bottom: 5.0),
              child: Container(
                decoration: BoxDecoration(
                    border:
                        Border.all(color: const Color(0xFF8D1A0F), width: 1),
                    borderRadius: const BorderRadius.all(Radius.circular(8.0))),
                child: Row(
                  children: [
                    Expanded(
                        child: optionButton("Saved Searches", 0, () {
                      setState(() {
                        selectedTab = 0;
                        _searchModel = fetchData();
                      });
                    })),
                    Expanded(
                        child: optionButton("Viewed Searches", 1, () {
                      setState(() {
                        selectedTab = 1;
                        _searchModel = fetchData();
                      });
                    })),
                  ],
                ),
              ),
            ),
            Expanded(
              child: FutureBuilder<SearchModel>(
                future: _searchModel, // Use the Future variable
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    final customException =
                        ErrorHandler.handleError(snapshot.error);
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
                        responseList.search?.isEmpty == true) {
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset('assets/images/no_searches.png',
                              width: double.infinity,
                              height:
                                  MediaQuery.of(context).size.height * 0.25),
                          const Padding(padding: EdgeInsets.only(top: 20.0)),
                          Text(
                              selectedTab == 0
                                  ? 'No Saved Searches'
                                  : 'No Recent Searches',
                              style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87))
                        ],
                      );
                    } else {
                      var searchList = responseList.search;
                      return RefreshIndicator(
                        onRefresh: () async {
                          setState(() {
                            _searchModel = fetchData();
                          });
                        },
                        child: Stack(children: [
                          ListView.builder(
                              itemCount: searchList!.length,
                              padding:
                                  const EdgeInsets.only(top: 5.0, bottom: 10.0),
                              itemBuilder: (context, index) {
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
                                              'assets/images/saved_search_card_icon.png',
                                              width: 34,
                                              height: 34),
                                        ),
                                        Expanded(
                                            child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              searchList[index].searchName!,
                                              style: const TextStyle(
                                                  color: Colors.black87,
                                                  fontSize: 14.0,
                                                  fontWeight: FontWeight.bold),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            Text(
                                              '${searchList[index].searchKeyword!} opportunities',
                                              style: const TextStyle(
                                                color: Colors.black38,
                                                fontSize: 12.0,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                            )
                                          ],
                                        )),
                                        GestureDetector(
                                          onTap: () {
                                            openBottomSheet(searchList[index]);
                                          },
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 5),
                                            child: Image.asset(
                                              'assets/images/menu_vertical_search.png',
                                              width: 16,
                                              height: 16,
                                            ),
                                          ),
                                        )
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

  Widget optionButton(String label, int index, void Function() onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
        decoration: BoxDecoration(
            color:
                selectedTab == index ? const Color(0xFF8D1A0F) : Colors.white,
            borderRadius: selectedTab == index
                ? const BorderRadius.all(Radius.circular(6.0))
                : selectedTab == 1
                    ? const BorderRadius.only(
                        topLeft: Radius.circular(6.0),
                        bottomLeft: Radius.circular(6.0))
                    : const BorderRadius.only(
                        topRight: Radius.circular(6.0),
                        bottomRight: Radius.circular(6.0))),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: selectedTab == index ? Colors.white : Colors.black87,
            fontSize: 13,
          ),
        ),
      ),
    );
  }

  void openBottomSheet(Search searchItem) {
    List<String> bottomSheetItems = [
      'Create Alert',
      'Delete',
    ];
    if (selectedTab == 0) {
      bottomSheetItems.add('Rename');
    }
    showModalBottomSheet(
        context: context,
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(15.0),
          ),
        ),
        useRootNavigator: true,
        isScrollControlled: true,
        builder: (context) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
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
              ListView.separated(
                  separatorBuilder: (BuildContext context, int index) {
                    return const Divider(
                      thickness: 0.5,
                      color: Color.fromRGBO(192, 192, 192, 100),
                    );
                  },
                  itemCount: bottomSheetItems.length,
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Center(
                        child: Text(
                          bottomSheetItems[index],
                          style: const TextStyle(
                              fontSize: 20.0, color: Color(0xFF0A84FF)),
                        ),
                      ),
                      titleAlignment: ListTileTitleAlignment.center,
                      visualDensity:
                          const VisualDensity(horizontal: 0, vertical: -2),
                      onTap: () {
                        Navigator.pop(context);
                        _onBottomSheetClick(
                            searchItem, bottomSheetItems[index]);
                      },
                    );
                  })
            ],
          );
        });
  }

  void _onBottomSheetClick(Search searchItem, String bottomSheetItem) {
    switch (bottomSheetItem) {
      case 'Create Alert':
        {
          Utils.showBottomSheet(
              context,
              'Alert me for New Opportunity',
              'Create an alert from this search to be notified when there is anything new found. Please enter or confirm the email address.',
              'Create Alert', (alertName) async {
            _createAlert(searchItem.searchKeyword!);
          }, true);
        }
        break;

      case 'Delete':
        {
          showDialog(
              context: context,
              useRootNavigator: true,
              builder: (BuildContext builderContext) {
                return AlertDialog(
                  title: Row(
                    children: [
                      Image.asset('assets/images/error_alert.png',
                          width: 24, height: 24),
                      const SizedBox(width: 8),
                      const Text('Alert'),
                    ],
                  ),
                  content:
                      const Text('Are you sure want to delete your search'),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.pop(builderContext);
                        _deleteSearch(searchItem.searchGUID!);
                        setState(() {
                          _searchModel = fetchData();
                        });
                      },
                      child: const Text("Yes"),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(builderContext);
                      },
                      child: const Text("No"),
                    ),
                  ],
                );
              });
        }
        break;

      case 'Rename':
        {
          Utils.showBottomSheet(
              context,
              'Rename Search',
              'Rename the search you want to be appeared as in your search list.',
              'Rename', (newSearchName) async {
            if (await _renameSearch(newSearchName, searchItem.searchGUID!)) {
              setState(() {
                searchItem.searchName = newSearchName;
              });
            }
          }, false);
        }
        break;
    }
  }

  Future<SearchModel> fetchData() async {
    try {
      var bodyParam = <String, dynamic>{
        "sType": selectedTab == 0 ? 'SAVED' : 'RECENT',
        "searchEmail": "testing+200102@instantmarkets.com",
        "searchCount": 10,
        "pagenum": 1,
      };
      final data = await apiService.post('v3/search/view/', bodyParam);
      return SearchModel.fromJson(data);
    } catch (e) {
      rethrow;
    }
  }

  Future<bool> _deleteSearch(String searchGUID) async {
    setState(() {
      _isShowFullScreenLoader = true;
    });

    try {
      var bodyParam = <String, dynamic>{
        "sType": selectedTab == 0 ? 'SAVED' : 'RECENT',
        "searchEmail": "testing+200102@instantmarkets.com",
        "searchGUID": searchGUID,
        "pagenum": 0,
      };
      final data = await apiService.post('v3/search/delete/', bodyParam);
      String response = data['message'];
      if (response == "Search successfully deleted.") {
        setState(() {
          _isShowFullScreenLoader = false;
        });
        return true;
      } else {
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

  Future<bool> _renameSearch(String newSearchName, String searchGUID) async {
    setState(() {
      _isShowFullScreenLoader = true;
    });

    try {
      var bodyParam = <String, dynamic>{
        "newSearchName": newSearchName,
        "searchEmail": "testing+200102@instantmarkets.com",
        "searchGUID": searchGUID,
        "sType": selectedTab == 0 ? 'SAVED' : 'RECENT',
      };
      final data = await apiService.post('v3/search/rename/', bodyParam);
      String response = data['message'];
      if (response == "Keyword successfully updated.") {
        setState(() {
          _isShowFullScreenLoader = false;
        });
        return true;
      } else {
        Utils.showErrorSnackbar(context, response);
      }
    } catch (e) {
      Utils.showErrorSnackbar(context, 'Something went wrong $e');
    }
    setState(() {
      _isShowFullScreenLoader = false;
    });
    return false;
  }

  Future<bool> _createAlert(String newAlertName) async {
    setState(() {
      _isShowFullScreenLoader = true;
    });

    try {
      var bodyParam = <String, dynamic>{
        "alertName": newAlertName,
        "alertUrl": "q/river?ot=Bid Notification,Pre-Bid Notification",
        "createUser": false,
        "userEmail": "testing+200102@instantmarkets.com",
        "alertfilter": "Bid Notification,Pre-Bid Notification",
        "alertFrequency": 1440,
        "timezone": "Asia/Calcutta"
      };
      final data = await apiService.post('v3/alert/create/', bodyParam);
      String response = data['message'];
      if (response == "Alert created successfully.") {
        setState(() {
          _isShowFullScreenLoader = false;
        });
        Utils.showErrorSnackbar(context, response);
        return true;
      } else {
        Utils.showErrorSnackbar(context, response);
      }
    } catch (e) {
      Utils.showErrorSnackbar(context, 'Something went wrong $e');
    }
    setState(() {
      _isShowFullScreenLoader = false;
    });
    return false;
  }
}
