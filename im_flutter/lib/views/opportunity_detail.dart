import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:im_flutter/models/opp_detail_model.dart';
import 'package:im_flutter/models/recommended_opp_model.dart';
import 'package:im_flutter/services/api_service.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../utils/app_assets.dart';
import '../utils/custom_exception.dart';
import '../utils/number_constants.dart';
import '../utils/string_constants.dart';
import 'more_tab/webview_screen.dart';

class OpportunityDetail extends StatefulWidget {
  final String? oppId;

  const OpportunityDetail({super.key, this.oppId});

  @override
  State<OpportunityDetail> createState() => _OpportunityDetailState();
}

class _OpportunityDetailState extends State<OpportunityDetail> {
  final apiService = ApiService();
  late Future<OppDetailModel> _oppDetail;
  late WebViewController _webViewController;
  bool _isDetailsDropDownOpen = false;
  int selectedTab = 0;
  bool _isWebViewLoading = true;
  bool _isLongDescription = false;
  bool _isDescriptionExpanded = false;
  late Future<List<RecommendedOppModel>> _recommendedOppList;


  @override
  void initState() {
    super.initState();
    _oppDetail = fetchData();

    _webViewController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(NavigationDelegate(onPageFinished: (url) {
        if (_isWebViewLoading) {
          setState(() {
            _isWebViewLoading = false;
          });
        }
      }));

    _recommendedOppList = fetchRecommendedOpp();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),
      body: Padding(
        padding: const EdgeInsets.only(
          left: NumberConstants.padding10,
          right: NumberConstants.padding10,
          top: NumberConstants.padding50,
          bottom: 0.0,
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset(
                  AppAssets.backArrowButton,
                  width: NumberConstants.imageSize25,
                  height: NumberConstants.imageSize25,
                ),
                Image.asset(
                  AppAssets.menuVerticalSearch,
                  width: NumberConstants.imageSize16,
                  height: NumberConstants.imageSize16,
                ),
              ],
            ),
            const SizedBox(height: NumberConstants.padding10),
            Expanded(
              child: FutureBuilder(
                future: _oppDetail,
                builder: (parentFutureBuilderContext, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    final customException =
                        ErrorHandler.handleError(snapshot.error);
                    if (customException.type == ExceptionType.networkError) {
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            AppAssets.noNetworkConnection,
                            width: double.infinity,
                            height: MediaQuery.of(context).size.height * 0.25,
                          ),
                          const SizedBox(height: 20.0),
                          const Text(
                            StringConstants.noInternetConnection,
                            style: TextStyle(
                              fontSize: NumberConstants.fontSize16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      );
                    }
                    return Center(child: Text('Error: ${snapshot.error}'));
                  } else {
                    var oppDetails = snapshot.data;
                    if (_isWebViewLoading) {
                      var webViewUrl =
                          "${StringConstants.showPdfbaseUrl}https://d3ot3obhbewajn.cloudfront.net/sshot/stage/${oppDetails?.siteId}/${oppDetails?.docId}.pdf";
                      _webViewController.loadRequest(Uri.parse(webViewUrl));
                    }
                    if (oppDetails != null) {
                      _isLongDescription = oppDetails.description.length > 400;
                    }
                    return SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Card(
                            color: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                  NumberConstants.cardBorderRadius),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(
                                  NumberConstants.padding10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    oppDetails?.title ??
                                        StringConstants.oppTitleNotFound,
                                    style: const TextStyle(
                                      fontSize: NumberConstants.fontSize18,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87,
                                    ),
                                  ),
                                  const SizedBox(
                                      height: NumberConstants.padding10),
                                  RichText(
                                    text: TextSpan(
                                      text: StringConstants.dueDate,
                                      style: const TextStyle(
                                        fontSize: NumberConstants.fontSize14,
                                        color: Colors.black87,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      children: [
                                        TextSpan(
                                          text: oppDetails
                                                  ?.formattedResponsedate ??
                                              'N/A',
                                          style: const TextStyle(
                                            fontSize:
                                                NumberConstants.fontSize14,
                                            color: Colors.black87,
                                            fontWeight: FontWeight.normal,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  GestureDetector(
                                    onTap: (){
                                      if(oppDetails!.attachments != null && oppDetails.attachments?.isNotEmpty == true){
                                        showModalBottomSheet(
                                            context: context,
                                            backgroundColor: Colors.white,
                                            shape: const RoundedRectangleBorder(
                                              borderRadius: BorderRadius.vertical(
                                                top: Radius.circular(15.0),
                                              ),
                                            ),
                                            builder: (bottomSheetContext){
                                              return Column(
                                                mainAxisSize: MainAxisSize.min,
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                    // Center the container
                                                    children: [
                                                      Padding(
                                                        padding: const EdgeInsets.only(top: NumberConstants.padding8),
                                                        child: Container(
                                                          height: 2,
                                                          width: 30,
                                                          color: Colors.grey.shade600,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  ListView.builder(
                                                      itemCount: oppDetails.attachments!.length,
                                                      shrinkWrap: true,
                                                      itemBuilder: (context, index) {
                                                        return ListTile(
                                                          title: Text(
                                                            oppDetails.attachments![index].filename ?? StringConstants.noFilename,
                                                            style: const TextStyle(
                                                                fontSize: 20.0, color: Color(0xFF8D1A0F)),
                                                          ),
                                                          visualDensity: const VisualDensity(horizontal: 0, vertical: -2),
                                                          onTap: () {
                                                            var pdfUrl = 'http://docs.google.com/gview?embedded=true&url=${oppDetails.attachments![index].storageUrl ?? 'nothing'}';
                                                            Navigator.pop(bottomSheetContext);
                                                            Navigator.push(
                                                                context,
                                                                MaterialPageRoute(
                                                                    builder: (context) => WebviewScreen(
                                                                        webViewUrl: pdfUrl)));
                                                          },
                                                        );
                                                      })
                                                ],
                                              );
                                            }
                                        );
                                      }
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.only(top: 4.0, bottom: 2.0, left: 5.0, right: 5.0),
                                      child: Row(
                                        children: [
                                          Image.asset(
                                            AppAssets.attachmentsIcon,
                                            width: NumberConstants.imageSize14,
                                            height: NumberConstants.imageSize14,
                                          ),
                                          const SizedBox(
                                              width: NumberConstants.padding5),
                                          Text(
                                            StringConstants.attachments,
                                            style: TextStyle(
                                              color: const Color(0xFF8D1A0F),
                                              fontSize: NumberConstants.fontSize14,
                                              decoration: oppDetails?.attachments?.isNotEmpty == true ? TextDecoration.underline : TextDecoration.none,
                                              decorationColor: const Color(0xFF8D1A0F)
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _isDetailsDropDownOpen =
                                            !_isDetailsDropDownOpen;
                                      });
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.only(
                                        top: NumberConstants.padding6,
                                        right: NumberConstants.padding5,
                                        bottom: NumberConstants.padding2,
                                      ),
                                      child: Row(
                                        children: [
                                          const Text(
                                            StringConstants.details,
                                            style: TextStyle(
                                              color: Colors.black87,
                                              fontSize:
                                                  NumberConstants.fontSize14,
                                            ),
                                          ),
                                          const SizedBox(
                                              width: NumberConstants.padding5),
                                          Image.asset(
                                            _isDetailsDropDownOpen
                                                ? AppAssets.detailsDropUpIcon
                                                : AppAssets.detailsDropDownIcon,
                                            width: NumberConstants.imageSize12,
                                            height: NumberConstants.imageSize12,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Visibility(
                                    visible: _isDetailsDropDownOpen,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        _buildDetailRow(
                                            StringConstants.startDate,
                                            oppDetails?.formattedStartDate ??
                                                'N/A'),
                                        _buildDetailRow(
                                            StringConstants.opportunityType,
                                            oppDetails?.soltype ?? 'N/A'),
                                        _buildDetailRow(
                                            StringConstants
                                                .opportunityIdentifier,
                                            oppDetails?.solnum ?? 'N/A'),
                                        _buildDetailRow(StringConstants.source,
                                            oppDetails?.name ?? 'N/A'),
                                        _buildDetailRow(
                                            StringConstants.location,
                                            oppDetails?.address ?? 'N/A'),
                                        _buildDetailRow(StringConstants.agency,
                                            oppDetails?.agency ?? 'N/A',
                                            isAgencyDetail: true),
                                        const Text(
                                          StringConstants.viewAgencyDetails,
                                          style: TextStyle(
                                            color: Color(0xFF337AB7),
                                            fontSize:
                                                NumberConstants.fontSize13,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Card(
                            color: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                  NumberConstants.cardBorderRadius),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(
                                  NumberConstants.padding10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                            color: const Color(0xFF8D1A0F),
                                            width: 1),
                                        borderRadius: const BorderRadius.all(
                                            Radius.circular(7.0))),
                                    child: Row(
                                      children: [
                                        Expanded(
                                            child: optionButton(
                                                StringConstants.sourceSnapshot,
                                                0)),
                                        Expanded(
                                            child: optionButton(
                                                StringConstants.description, 1))
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  selectedTab == 0
                                      ? SizedBox(
                                          height: 400,
                                          child: _isWebViewLoading
                                              ? const Center(
                                                  child:
                                                      CircularProgressIndicator())
                                              : WebViewWidget(
                                                  controller: _webViewController,
                                              gestureRecognizers: <Factory<OneSequenceGestureRecognizer>>{
                                                Factory<OneSequenceGestureRecognizer>(
                                                      () => EagerGestureRecognizer(),  // You can replace this with your custom recognizer
                                                ),
                                              }),
                                        )
                                      : _isLongDescription
                                          ? _isDescriptionExpanded
                                              ? RichText(
                                                  text: TextSpan(
                                                      text: oppDetails!
                                                          .description,
                                                      style: const TextStyle(
                                                          fontSize: 14.0,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          color: Color(
                                                              0xA6000000)),
                                                      children: [
                                                      TextSpan(
                                                          text: StringConstants
                                                              .seeLess,
                                                          style: const TextStyle(
                                                              fontSize: 14.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .normal,
                                                              color: Color(
                                                                  0xA629B6F6)),
                                                          recognizer:
                                                              TapGestureRecognizer()
                                                                ..onTap = () {
                                                                  setState(() {
                                                                    _isDescriptionExpanded =
                                                                        false;
                                                                  });
                                                                })
                                                    ]))
                                              : RichText(
                                                  text: TextSpan(
                                                      text: oppDetails!
                                                          .description
                                                          .substring(0, 401),
                                                      style: const TextStyle(
                                                          fontSize: 14.0,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          color: Color(
                                                              0xA6000000)),
                                                      children: [
                                                      TextSpan(
                                                          text: StringConstants
                                                              .seeMore,
                                                          style: const TextStyle(
                                                              fontSize: 14.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .normal,
                                                              color: Color(
                                                                  0xA629B6F6)),
                                                          recognizer:
                                                              TapGestureRecognizer()
                                                                ..onTap = () {
                                                                  setState(() {
                                                                    _isDescriptionExpanded =
                                                                        true;
                                                                  });
                                                                })
                                                    ]))
                                          : Text(
                                              oppDetails?.description ??
                                                  StringConstants
                                                      .noDescriptionAvailable,
                                              style: const TextStyle(
                                                  fontSize: 14.0,
                                                  fontWeight: FontWeight.normal,
                                                  color: Color(0xA6000000)),
                                            ),
                                ],
                              ),
                            ),
                          ),
                          FutureBuilder(
                              future: _recommendedOppList,
                              builder: (futureBuilderContext, snapshot){
                                if(snapshot.hasData){
                                  var recommendedOppsList = snapshot.data;
                                  if(recommendedOppsList?.isNotEmpty == true) {
                                    return Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const SizedBox(height: NumberConstants.padding10),
                                        const Padding(
                                          padding: EdgeInsets.symmetric(horizontal: NumberConstants.padding5),
                                          child: Text(
                                            StringConstants.moreLikeThis,
                                            style: TextStyle(
                                                fontSize: 18.0,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.black87
                                            ),
                                          ),
                                        ),
                                        ListView.builder(
                                            shrinkWrap: true,
                                            physics: const NeverScrollableScrollPhysics(),
                                            padding: const EdgeInsets.symmetric(vertical: 5.0),
                                            itemCount: recommendedOppsList?.length ?? 0,
                                            itemBuilder: (listViewContext, index) {
                                              return _recommendedOppCard(
                                                  recommendedOppsList?[index],
                                                  (){
                                                    Navigator.push(context, MaterialPageRoute(builder: (context) => OpportunityDetail(oppId: recommendedOppsList?[index].oppId)));
                                                  }
                                              );
                                            }
                                        )
                                      ],
                                    );
                                  }
                                }
                                return const SizedBox();
                              }
                          )
                        ],
                      ),
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String title, String value, {bool isAgencyDetail = false}) {
    return Padding(
      padding: isAgencyDetail
          ? const EdgeInsets.only(top: 5.0)
          : const EdgeInsets.symmetric(vertical: 5.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 12.0,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          Text(
            value.isNotEmpty ? value : 'N/A',
            style: const TextStyle(
              fontSize: 14.0,
              fontWeight: FontWeight.normal,
              color: Color(0xFF757575),
            ),
          ),
        ],
      ),
    );
  }

  Widget optionButton(String label, int index) {
    return InkWell(
        onTap: () {
          setState(() {
            selectedTab = index;
          });
        },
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
        ));
  }

  Widget _recommendedOppCard(RecommendedOppModel? oppDetail, void Function()? onTap){
    return GestureDetector(
      onTap: onTap,
      child: Card(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          side: const BorderSide(
            color: Color(0x59000000),
            width: 0.2
          ),
          borderRadius: BorderRadius.circular(6.0)
        ),
        child: Padding(
          padding: const EdgeInsets.all(NumberConstants.padding10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                oppDetail?.title ?? StringConstants.noDescriptionAvailable,
                maxLines: 2,
                style: const TextStyle(
                  color: Colors.black87,
                  fontSize: NumberConstants.fontSize14,
                  fontWeight: FontWeight.bold,
                  overflow: TextOverflow.ellipsis
                ),
              ),
              const SizedBox(height: NumberConstants.padding5),
              Text(
                oppDetail?.description ?? StringConstants.noDescriptionAvailable,
                maxLines: 4,
                style: const TextStyle(
                    color: Color(0xFF1E1E1E),
                    fontSize: NumberConstants.fontSize12,
                    fontWeight: FontWeight.normal,
                    overflow: TextOverflow.ellipsis
                )
              ),
              const SizedBox(height: NumberConstants.padding10),
              const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                      child: Text(
                        StringConstants.dueDate,
                        style: TextStyle(
                            color: Colors.black87,
                            fontSize: NumberConstants.fontSize12,
                            fontWeight: FontWeight.bold,
                            overflow: TextOverflow.ellipsis
                        )
                      ),
                  ),
                  Expanded(
                    child: Text(
                        StringConstants.agency,
                        style: TextStyle(
                            color: Colors.black87,
                            fontSize: NumberConstants.fontSize12,
                            fontWeight: FontWeight.bold,
                            overflow: TextOverflow.ellipsis
                        )
                    ),
                  )
                ],
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                        oppDetail?.formattedResponseDate ?? 'N/A',
                        maxLines: 1,
                        style: const TextStyle(
                            color: Color(0xFF1E1E1E),
                            fontSize: NumberConstants.fontSize12,
                            fontWeight: FontWeight.normal,
                            overflow: TextOverflow.ellipsis
                        )
                    ),
                  ),
                  Expanded(
                    child: Text(
                        oppDetail?.agency ?? 'N/A',
                        maxLines: 1,
                        style: const TextStyle(
                            color: Color(0xFF1E1E1E),
                            fontSize: NumberConstants.fontSize12,
                            fontWeight: FontWeight.normal,
                            overflow: TextOverflow.ellipsis
                        )
                    ),
                  )
                ],
              )

            ],
          ),
        ),
      ),

    );
  }

  Future<OppDetailModel> fetchData() async {
    try {
      var bodyParam = <String, dynamic>{
        "userEmail": "testing+200102@instantmarkets.com",
        "opportunityId": widget.oppId,
        "timezone": DateTime.now().timeZoneName,
      };
      final data = await apiService.post('v2/opp/details/', bodyParam);
      final response = data['response'];
      return OppDetailModel.fromJson(response);
    } catch (e) {
      rethrow;
    }
  }

  Future<List<RecommendedOppModel>> fetchRecommendedOpp() async {
    try {
      var bodyParam = <String, dynamic>{
        "oppId": widget.oppId,
      };
      final data = await apiService.post('v3/opp/recommend/', bodyParam);
      final response = data['response'];
      return  List<RecommendedOppModel>.from(response.map((x) => RecommendedOppModel.fromJson(x)));
    } catch (e) {
      rethrow;
    }
  }
}
