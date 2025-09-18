import 'package:flutter/material.dart';
import 'package:im_flutter/models/category_response_model.dart';
import 'package:im_flutter/models/search_by_model.dart';
import '../services/api_service.dart';
import '../utils/custom_exception.dart';

class SearchTab extends StatelessWidget {
  const SearchTab({super.key});

  @override
  Widget build(BuildContext context) {
    List<SearchByModel> searchByModel = const [
      SearchByModel(
          title: "Category", icon: "assets/images/category_icon.png", index: 0),
      SearchByModel(
          title: "PSC Code",
          icon: 'assets/images/psc_codes_icon.png',
          index: 1),
      SearchByModel(
          title: "NAICS Code",
          icon: "assets/images/psc_codes_icon.png",
          index: 2),
    ];

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: MediaQuery.of(context).size.height * 0.40,
            width: double.infinity,
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(20.0),
                bottomRight: Radius.circular(20.0),
              ),
              image: DecorationImage(
                fit: BoxFit.cover,
                image: AssetImage('assets/images/bg_search_screen.png'),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.only(
                  top: 80, left: 10, right: 10, bottom: 0),
              child: Column(
                children: [
                  RichText(
                    textAlign: TextAlign.center,
                    text: const TextSpan(
                        style: TextStyle(color: Colors.white, fontSize: 22),
                        children: <TextSpan>[
                          TextSpan(text: "Search "),
                          TextSpan(
                              text: "5,34,202 ",
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          TextSpan(text: "Opportunities"),
                        ]),
                  )
                ],
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(10.0),
            child: Text("Search By",
                style: TextStyle(
                    fontSize: 18,
                    color: Colors.black87,
                    fontWeight: FontWeight.bold),
                textAlign: TextAlign.start),
          ),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              mainAxisSpacing: 5,
              crossAxisSpacing: 5,
              padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 10),
              children: List.generate(searchByModel.length, (index) {
                return SelectCard(searchByModel: searchByModel[index]);
              }),
            ),
          )
        ],
      ),
    );
  }
}

class SelectCard extends StatefulWidget {
  const SelectCard({super.key, required this.searchByModel});

  final SearchByModel searchByModel;

  @override
  State<SelectCard> createState() => _SelectCardState();
}

class _SelectCardState extends State<SelectCard> {
  int selectedIndex = 0;
  List<CategoryResponseModel>? pscList;
  List<CategoryResponseModel>? naicsList;
  List<CategoryResponseModel>? categoryList;
  bool isLoading = true;
  bool _isSearching = false;
  bool _isNetworkAvailable = true;
  String _searchQuery = "";
  List<CategoryResponseModel>? currentList;

  @override
  Widget build(BuildContext context) {
    return Card(
        color: Colors.white,
        child: InkWell(
          onTap: () async {
            pscList = null;
            categoryList = null;
            naicsList = null;
            isLoading = true;
            selectedIndex = widget.searchByModel.index;
            await showModalBottomSheet(
                context: context,
                backgroundColor: Colors.white,
                isScrollControlled: true,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(15.0),
                  ),
                ),
                builder: (context) {
                  return StatefulBuilder(builder:
                      (BuildContext context, StateSetter setModalState) {
                    // Fetch data based on selectedIndex
                    Future<void> getData() async {
                      print('reach in get data $isLoading');
                      switch (selectedIndex) {
                        case 0:
                          categoryList ??= await fetchData('/v2/opp/categoryList/');
                          currentList = categoryList;
                          break;
                        case 1:
                          pscList ??= await fetchData('/v3/opp/pscList/');
                          currentList = pscList;
                          break;
                        case 2:
                          naicsList ??= await fetchData('/v3/opp/naicsList/');
                          currentList = naicsList;
                          break;
                      }
                      setModalState(() {
                        print("Reach false");
                        isLoading = false;
                      });
                    }

                    if (!_isSearching && isLoading) {
                      print('reach in get data call $isLoading');
                      getData();
                    }
                    return SizedBox(
                      height: MediaQuery.of(context).size.height - 70,
                      width: double.infinity,
                      child: Column(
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
                          const Padding(
                            padding: EdgeInsets.all(10.0),
                            child: Text("Search By",
                                style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.black87,
                                    fontWeight: FontWeight.bold),
                                textAlign: TextAlign.start),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            child: Row(
                              children: [
                                Visibility(
                                  visible: !_isSearching,
                                  child: Expanded(
                                    child: Row(
                                      children: [
                                        Expanded(
                                            child: optionButton(
                                                "Category", 0, setModalState)),
                                        Expanded(
                                            child: optionButton(
                                                "PSC Code", 1, setModalState)),
                                        Expanded(
                                            child: optionButton("NAICS Code", 2,
                                                setModalState)),
                                      ],
                                    ),
                                  ),
                                ),
                                _isSearching
                                    ? Expanded(
                                        child: TextField(
                                          onChanged: (query) {
                                            List<CategoryResponseModel>?
                                                filteredList = [];

                                            _searchQuery = query;
                                            if (_searchQuery.isEmpty) {
                                              filteredList = selectedIndex == 0
                                                  ? categoryList
                                                  : selectedIndex == 1
                                                      ? pscList
                                                      : naicsList;
                                            } else {
                                              switch (selectedIndex) {
                                                case 0:
                                                  filteredList = categoryList!
                                                      .where((categoryItem) {
                                                    return categoryItem.oppName!
                                                        .toLowerCase()
                                                        .contains(_searchQuery
                                                            .toLowerCase());
                                                  }).toList();
                                                  break;
                                                case 1:
                                                  filteredList = pscList!
                                                      .where((categoryItem) {
                                                    return categoryItem.code!
                                                            .toLowerCase()
                                                            .contains(_searchQuery
                                                                .toLowerCase()) ||
                                                        categoryItem.desc!
                                                            .toLowerCase()
                                                            .contains(_searchQuery
                                                                .toLowerCase());
                                                  }).toList();
                                                  break;
                                                case 2:
                                                  filteredList = naicsList!
                                                      .where((categoryItem) {
                                                    return categoryItem.code!
                                                            .toLowerCase()
                                                            .contains(_searchQuery
                                                                .toLowerCase()) ||
                                                        categoryItem.desc!
                                                            .toLowerCase()
                                                            .contains(_searchQuery
                                                                .toLowerCase());
                                                  }).toList();
                                                  break;
                                              }
                                            }
                                            setModalState(() {
                                              currentList = filteredList;
                                            });
                                          },
                                          style: const TextStyle(fontSize: 13),
                                          decoration: InputDecoration(
                                            hintText: "Search...",
                                            isDense: true,
                                            contentPadding:
                                                const EdgeInsets.fromLTRB(
                                                    10, 0, 10, 0),
                                            border: const OutlineInputBorder(
                                                borderSide: BorderSide(
                                                    color: Color(0xFF8D1A0F),
                                                    width: 1),
                                                borderRadius: BorderRadius.all(
                                                    Radius.circular(10))),
                                            focusedBorder:
                                                const OutlineInputBorder(
                                                    borderSide:
                                                        BorderSide(
                                                            color: Color(
                                                                0xFF8D1A0F),
                                                            width: 1),
                                                    borderRadius:
                                                        BorderRadius.all(
                                                            Radius.circular(
                                                                10))),
                                            enabledBorder:
                                                const OutlineInputBorder(
                                                    borderSide:
                                                        BorderSide(
                                                            color: Color(
                                                                0xFF8D1A0F),
                                                            width: 1),
                                                    borderRadius:
                                                        BorderRadius.all(
                                                            Radius.circular(
                                                                10))),
                                            suffixIcon: IconButton(
                                              icon: const Icon(Icons.close),
                                              onPressed: () {
                                                setModalState(() {
                                                  _isSearching = !_isSearching;
                                                  if (!_isSearching) {
                                                    _searchQuery =
                                                        ""; // Clear search when search is closed
                                                  }
                                                });
                                              },
                                            ),
                                          ),
                                        ),
                                      )
                                    : IconButton(
                                        icon: Image.asset(
                                            'assets/images/search.png',
                                            width: 24,
                                            height: 32),
                                        onPressed: () {
                                          setModalState(() {
                                            _isSearching = !_isSearching;
                                            if (!_isSearching) {
                                              _searchQuery =
                                                  ""; // Clear search when search is closed
                                            }
                                          });
                                        },
                                      ),
                              ],
                            ),
                          ),
                          Expanded(
                              child: isLoading
                                  ? const Center(
                                      child: CircularProgressIndicator())
                                  : (currentList!.isEmpty && _isNetworkAvailable)
                                      ? const Center(
                                          child: Text('No data found'))
                                      : currentList!.isEmpty
                                          ? Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Image.asset('assets/images/no_network_connection_image.png'),
                                                const Text('No network found')
                                              ],
                                            )
                                          : _categoryListView(
                                              currentList!, selectedIndex))
                        ],
                      ),
                    );
                  });
                });
          },
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                Image.asset(widget.searchByModel.icon, width: 60, height: 60),
                Text(widget.searchByModel.title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16)),
              ]),
        ));
  }

  Widget optionButton(String label, int index, StateSetter setModalState) {
    return InkWell(
      onTap: () {
        setModalState(() {
          isLoading = true;
          selectedIndex = index; // Update the selected option index
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 10),
        decoration: BoxDecoration(
            color: selectedIndex == index
                ? Colors.redAccent.shade700
                : Colors.grey.shade200,
            borderRadius: index == 0
                ? const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    bottomLeft: Radius.circular(20))
                : (index == 1
                    ? BorderRadius.zero
                    : const BorderRadius.only(
                        topRight: Radius.circular(20),
                        bottomRight: Radius.circular(20)))),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: selectedIndex == index ? Colors.white : Colors.black87,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  ListView _categoryListView(
      List<CategoryResponseModel> pscList, int selectedIndex) {
    return ListView.separated(
      itemCount: pscList.length,
      itemBuilder: (BuildContext context, int index) {
        return ListTile(
          title: Text(
              selectedIndex == 0
                  ? '${pscList[index].oppName}'
                  : '${pscList[index].code} - ${pscList[index].desc}',
              style: const TextStyle(
                  color: Color.fromRGBO(141, 26, 15, 100), fontSize: 14),
              overflow: TextOverflow.ellipsis),
          trailing: Image.asset('assets/images/right_arrow.png',
              width: 14, height: 14),
          visualDensity: const VisualDensity(horizontal: 0, vertical: -4),
          contentPadding: const EdgeInsets.symmetric(horizontal: 10),
        );
      },
      separatorBuilder: (BuildContext context, int index) {
        return const Divider(
          thickness: 0.5,
          color: Color.fromRGBO(192, 192, 192, 100),
        );
      },
    );
  }

  Future<List<CategoryResponseModel>> fetchData(String endPoint) async {
    final ApiService apiService = ApiService();
    try {
      final data = await apiService.get(endPoint);
      final responseList = data['response'];
      return List<CategoryResponseModel>.from(
          responseList.map((json) => CategoryResponseModel.fromJson(json)));
    } catch (e) {
      final customException = ErrorHandler.handleError(e);

      if (customException.type == ExceptionType.networkError) {
        // Show a network error alert dialog or Snackbar
        _isNetworkAvailable = false;
      }
      return [];
    }
  }
}
