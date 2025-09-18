import 'package:firebase_dynamic_links/firebase_dynamic_links.dart';
import 'package:flutter/material.dart';
import 'package:im_flutter/models/opportunity_details_response_model.dart';
import 'package:im_flutter/views/opportunity_detail.dart';
import 'package:share_plus/share_plus.dart';
import '../services/api_service.dart';
import '../utils/custom_exception.dart';

class OpportunityTab extends StatefulWidget {
  const OpportunityTab({super.key});


  @override
  State<StatefulWidget> createState() => _OpportunityTabState();
}

class _OpportunityTabState extends State<OpportunityTab> {

  int selectedTab = 0;
  late Future<OpportunityDetailsResponseModel> _oppDetailModel;

  @override
  void initState() {
    super.initState();
    _oppDetailModel = fetchData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.only(
            left: 10, right: 10, top: 50, bottom: 0.0),
        child: Column(
          children: [
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Opportunities', style: TextStyle(color: Colors.black87,
                    fontSize: 20,
                    fontWeight: FontWeight.bold)),
                Icon(Icons.delete_outline_outlined)
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(top: 15.0, bottom: 5.0),
              child: Container(
                decoration: BoxDecoration(
                    border: Border.all(
                        color: const Color(0xFF8D1A0F),
                        width: 1
                    ),
                    borderRadius: const BorderRadius.all(Radius.circular(8.0))
                ),
                child: Row(
                  children: [
                    Expanded(
                        child: optionButton("Saved Opportunities", 0, () {
                          setState(() {
                            selectedTab = 0;
                            _oppDetailModel = fetchData();
                          });
                        })),
                    Expanded(
                        child: optionButton("Viewed Opportunities", 1, () {
                          setState(() {
                            selectedTab = 1;
                            _oppDetailModel = fetchData();
                          });
                        })),
                  ],
                ),
              ),
            ),
            Expanded(
              child: FutureBuilder<OpportunityDetailsResponseModel>(
                future: _oppDetailModel, // Use the Future variable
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
                          Image.asset('assets/images/no_network_connection_image.png',
                              width: double.infinity, height: MediaQuery
                                  .of(context)
                                  .size
                                  .height * 0.25),
                          const Padding(padding: EdgeInsets.only(top: 20.0)),
                          const Text('No internet connection', style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87))
                        ],
                      );
                    }
                    return Center(child: Text('Error: ${snapshot.error}'));
                  } else {
                    var responseList = snapshot.data;
                    if (responseList?.opps == null || responseList?.opps?.isEmpty == true) {
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset('assets/images/no_opp.png',
                              width: double.infinity, height: MediaQuery
                                  .of(context)
                                  .size
                                  .height * 0.25),
                          const Padding(padding: EdgeInsets.only(top: 20.0)),
                          const Text('No opportunities', style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87))
                        ],
                      );
                    } else {
                      var oppDetails = responseList?.opps;
                      return RefreshIndicator(
                        onRefresh: () async{
                          setState(() {
                            _oppDetailModel = fetchData();
                          });
                        },
                        child: ListView.builder(
                            itemCount: oppDetails!.length,
                            padding: const EdgeInsets.only(top: 5.0, bottom: 10.0),
                            itemBuilder: (context, index) {
                              return GestureDetector(
                                onTap: (){
                                  Navigator.push(context, MaterialPageRoute(builder: (context) => OpportunityDetail(oppId: oppDetails[index].docID)));
                                },
                                child: Card(
                                  color: Colors.white,
                                  shape: RoundedRectangleBorder(
                                      side: const BorderSide(
                                          color: Color(0x59000000),
                                          width: 0.5
                                      ),
                                      borderRadius: BorderRadius.circular(12.0)
                                  ),
                                  child: Padding(padding: const EdgeInsets.only(
                                      left: 10.0, right: 10.0, top: 10, bottom: 5),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                                child:
                                                Text(
                                                  oppDetails[index].title ?? 'Title',
                                                  style: const TextStyle(
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.bold
                                                  ),
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                )
                                            ),
                                            GestureDetector(child: Padding(
                                              padding: const EdgeInsets.only(left: 5.0, right: 5.0),
                                              child: oppDetails[index].saved! ?
                                              Image.asset('assets/images/saved_opp_icon.png', width: 25, height: 25):
                                              Image.asset('assets/images/save_opp_icon.png', width: 25, height: 25),
                                            ), onTap: () {
                                              setState(() {
                                                oppDetails[index].saved = !oppDetails[index].saved!;
                                              });
                                            }),
                                            GestureDetector(child: Padding(
                                              padding: const EdgeInsets.only(right: 5.0),
                                              child: Image.asset('assets/images/share_opp_icon.png', width: 25, height: 25),
                                            ), onTap: () {
                                              createAndShareLink(oppDetails[index].oppDetailURL!);
                                            },)
                                          ],
                                        ),
                                        const SizedBox(height: 5.0),
                                        Text(
                                          oppDetails[index].description ?? 'Description',
                                          style: const TextStyle(
                                              fontSize: 12,
                                            color: Color(0xFF757575)
                                          ),
                                          maxLines: 3,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        const SizedBox(height: 10.0),
                                        RichText(
                                            text: TextSpan(
                                              text: 'Due date  ',
                                              style: const TextStyle(
                                                fontSize: 12,
                                                color: Color(0xFF979797),
                                              ),
                                              children: <TextSpan> [
                                                TextSpan(
                                                    text: oppDetails[index].formattedResponsedate ?? 'N/A',
                                                  style: const TextStyle(
                                                    fontSize: 12,
                                                    color: Colors.black87,
                                                    fontWeight: FontWeight.bold
                                                  )
                                                )
                                              ]
                                            )
                                        ),
                                        const SizedBox(height: 10.0),
                                        const Divider(
                                          color: Color(0x33000000),
                                          height: 1.0,
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(vertical: 10.0),
                                          child: RichText(
                                              text: TextSpan(
                                                  text: 'Type  ',
                                                  style: const TextStyle(
                                                    fontSize: 12,
                                                    color: Color(0xFF979797),
                                                  ),
                                                  children: <TextSpan> [
                                                    TextSpan(
                                                        text: oppDetails[index].soltype ?? 'N/A',
                                                        style: const TextStyle(
                                                            fontSize: 12,
                                                            color: Colors.black87,
                                                            fontWeight: FontWeight.bold
                                                        )
                                                    )
                                                  ]
                                              )
                                          ),
                                        )
                                      ],
                                    ),),
                                ),
                              );
                            }),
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
            color: selectedTab == index
                ? const Color(0xFF8D1A0F)
                : Colors.white,
            borderRadius: selectedTab == index ? const BorderRadius.all(
                Radius.circular(6.0)) : selectedTab == 1
                ? const BorderRadius.only(
                topLeft: Radius.circular(6.0), bottomLeft: Radius.circular(6.0))
                : const BorderRadius.only(topRight: Radius.circular(6.0),
                bottomRight: Radius.circular(6.0))
        ),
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


  Future<OpportunityDetailsResponseModel> fetchData() async {
    final ApiService apiService = ApiService();
    try {
      var bodyParam = <String, dynamic>{
        'oType': selectedTab == 0 ? 'SAVED' : 'VIEWED',
        "userEmail": "testing2@mailnesia.com",
        "opportunityCount": 10,
        "pageNum": 1,
        "timezone": DateTime
            .now()
            .timeZoneName,
      };
      final data = await apiService.post('/v3/opp/view/', bodyParam);
      final responseList = data['response'];
      return OpportunityDetailsResponseModel.fromJson(responseList);
    } catch (e) {
      rethrow;
    }
  }


  Future<Uri> createDynamicLink(String link, bool isShort) async {
    final DynamicLinkParameters parameters = DynamicLinkParameters(
      uriPrefix: link,
      link: Uri.parse(link),
      androidParameters: const AndroidParameters(
        packageName: 'com.example.im_flutter',
        minimumVersion: 1,
      ),
      iosParameters: const IOSParameters(
        bundleId: 'com.example.imFlutter',
        minimumVersion: '1.0.0',
      ),
      socialMetaTagParameters: const SocialMetaTagParameters(
        title: 'Your App Name',
        description: 'Description of your app',
      ),
    );

    Uri dynamicUrl;
    if (isShort) {
      final ShortDynamicLink shortLink = await FirebaseDynamicLinks.instance.buildShortLink(parameters, shortLinkType: ShortDynamicLinkType.unguessable);
      dynamicUrl = shortLink.shortUrl;
    } else {
      dynamicUrl = await FirebaseDynamicLinks.instance.buildLink(parameters);
    }


    return dynamicUrl;
  }

  void createAndShareLink(String oppDetailURL) async {
    Uri link = await createDynamicLink(oppDetailURL, false);
    shareDynamicLink(link);
  }

  void shareDynamicLink(Uri dynamicLink) {
    Share.share(dynamicLink.toString());
  }

}
