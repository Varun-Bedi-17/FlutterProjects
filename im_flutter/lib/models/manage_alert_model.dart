class ManageAlertModel {
  List<Alerts>? alerts;

  ManageAlertModel({List<Alerts>? alerts}) {
    alerts = alerts;
  }

  ManageAlertModel.fromJson(dynamic json){
    if (json['response'] != null) {
      alerts = (json['response'] as List<dynamic>)
          .map((item) => Alerts.fromJson(item))
          .toList();
    }
  }

}

class Alerts {

  num? searchId;
  num? userId;
  String? userEmail;
  String? searchUrl;
  String? searchName;
  num? creationTimestamp;
  num? searchLastExecuted;
  bool? searchIsEmailAlert;
  String? searchGUID;
  String? locale;
  num? widgetID;
  String? searchFrequency;
  num? searchFrequencyInMinsDB;
  String? keyword;
  String? location;
  String? filter;
  num? totalAlertCreated;
  String? searchType;


  Alerts({
    num? searchId,
    num? userId,
    String? userEmail,
    String? searchUrl,
    String? searchName,
    num? creationTimestamp,
    num? searchLastExecuted,
    bool? searchIsEmailAlert,
    String? searchGUID,
    String? locale,
    num? widgetID,
    String? searchFrequency,
    num? searchFrequencyInMinsDB,
    String? keyword,
    String? location,
    String? filter,
    num? totalAlertCreated,
    String? searchType,
  }) {
    this.searchId;
    this.userId;
    this.userEmail;
    this.searchUrl;
    this.searchName;
    this.creationTimestamp;
    this.searchLastExecuted;
    this.searchIsEmailAlert;
    this.searchGUID;
    this.locale;
    this.widgetID;
    this.searchFrequency;
    this.searchFrequencyInMinsDB;
    this.keyword;
    this.location;
    this.filter;
    this.totalAlertCreated;
    this.searchType;
  }

  Alerts.fromJson(dynamic json) {
    searchId = json['searchId'];
    userId = json['userId'];
    userEmail = json['userEmail'];
    searchUrl = json['searchUrl'];
    searchName = json['searchName'];
    creationTimestamp = json['creationTimestamp'];
    searchLastExecuted = json['searchLastExecuted'];
    searchIsEmailAlert = json['searchIsEmailAlert'];
    searchGUID = json['searchGUID'];
    locale = json['locale'];
    widgetID = json['widgetID'];
    searchFrequency = json['searchFrequency'];
    searchFrequencyInMinsDB = json['searchFrequencyInMinsDB'];
    keyword = json['keyword'];
    location = json['location'];
    filter = json['filter'];
    totalAlertCreated = json['totalAlertCreated'];
    searchType = json['searchType'];
  }

}
