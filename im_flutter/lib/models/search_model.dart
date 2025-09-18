
class SearchModel {
  List<Search>? search;

  SearchModel({List<Search>? search}){
    search = search;
}

  SearchModel.fromJson(dynamic json) {
    if (json['response'] != null) {
      search = [];
      json['response'].forEach((v) {
        search?.add(Search.fromJson(v));
      });
    }
  }

}


class Search {
  String? searchName;
  String? searchURL;
  String? searchKeyword;
  dynamic searchLocation;
  String? searchFilter;
  String? searchGUID;
  dynamic searchKeywordAndroid;
  dynamic searchLocationAndroid;
  num? creationTimestamp;
  num? totalSearchesCount;
  Search({
      String? searchName,
      String? searchURL,
      String? searchKeyword,
      dynamic searchLocation, 
      String? searchFilter,
      String? searchGUID,
      dynamic searchKeywordAndroid, 
      dynamic searchLocationAndroid, 
      num? creationTimestamp,
      num? totalSearchesCount,}){
    searchName = searchName;
    searchURL = searchURL;
    searchKeyword = searchKeyword;
    searchLocation = searchLocation;
    searchFilter = searchFilter;
    searchGUID = searchGUID;
    searchKeywordAndroid = searchKeywordAndroid;
    searchLocationAndroid = searchLocationAndroid;
    creationTimestamp = creationTimestamp;
    totalSearchesCount = totalSearchesCount;
}

  Search.fromJson(dynamic json) {
    searchName = json['searchName'];
    searchURL = json['searchURL'];
    searchKeyword = json['searchKeyword'];
    searchLocation = json['searchLocation'];
    searchFilter = json['searchFilter'];
    searchGUID = json['searchGUID'];
    searchKeywordAndroid = json['searchKeywordAndroid'];
    searchLocationAndroid = json['searchLocationAndroid'];
    creationTimestamp = json['creationTimestamp'];
    totalSearchesCount = json['totalSearchesCount'];
  }

}