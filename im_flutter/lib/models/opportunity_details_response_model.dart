class OpportunityDetailsResponseModel {
  OpportunityDetailsResponseModel({
    List<Opps>? opps,
    dynamic searchCategories,
    num? maxPageCount,
    num? totalHits,
    num? currentPageNum,
    num? oppPerPage,
  }) {
    _opps = opps;
    _searchCategories = searchCategories;
    _maxPageCount = maxPageCount;
    _totalHits = totalHits;
    _currentPageNum = currentPageNum;
    _oppPerPage = oppPerPage;
  }

  OpportunityDetailsResponseModel.fromJson(dynamic json) {
    if (json['opps'] != null) {
      _opps = [];
      json['opps'].forEach((v) {
        _opps!.add(Opps.fromJson(v));
      });
    }
    _searchCategories = json['searchCategories'];
    _maxPageCount = json['maxPageCount'];
    _totalHits = json['totalHits'];
    _currentPageNum = json['currentPageNum'];
    _oppPerPage = json['oppPerPage'];
  }

  List<Opps>? _opps;
  dynamic _searchCategories;
  num? _maxPageCount;
  num? _totalHits;
  num? _currentPageNum;
  num? _oppPerPage;


  List<Opps>? get opps => _opps;

  dynamic get searchCategories => _searchCategories;

  num? get maxPageCount => _maxPageCount;

  num? get totalHits => _totalHits;

  num? get currentPageNum => _currentPageNum;

  num? get oppPerPage => _oppPerPage;
}

/// additionalField : []
/// additional : {"isRecentContractOrAward":"false"}
/// address : "903 West Main Street Blue Springs, MO 64015"
/// agency : null
/// category : "Parks &amp; Recreation Equipment and Services"
/// city : "Blue Springs"
/// coordinates : "39.01861,-94.27608"
/// country : "United States"
/// customerType : "City"
/// description : "This will be the second Parks, Recreation and Open Space Master Plan. The first Master Plan was completed in 2016 and adopted by the Park Commission and City Council. The Master Plan is expected to provide direction on department policies, program of..."
/// docID : "ID166305016093713646045370121867432522074"
/// linkURL : "http://bluespringsgov.com/bids.aspx?bidID=259"
/// linkDetailURL : null
/// oppDetailURL : "https://beta.instantmarkets.com/view/ID166305016093713646045370121867432522074"
/// name : "City of Blue Springs"
/// formattedStartDate : "04 Oct, 2024 (1 month ago)"
/// formattedResponsedate : "08 Nov, 2024 (in 1 day)"
/// formattedPostDate : "1 month ago"
/// solnum : ""
/// soltype : "Bid Notification"
/// sourceType : "Free"
/// siteOppStatus : "ACTIVE"
/// score : 1.0
/// state : "Missouri"
/// title : "Parks, Recreation and Open Space Master Plan - Update"
/// formattedTitle : "Parks, Recreation and Open Space Master Plan - Update"
/// highlightedTitle : null
/// seoTitle : "Parks_Recreation_and_Open_Space_Master_Plan__Update"
/// contacts : []
/// events : []
/// attachments : [{"filename":"RFP-Parks Master Plan.pdf","source_url":"http://bluespringsgov.com/DocumentCenter/View/17743","storage_url":"https://imstage.s3.amazonaws.com/City of Blue Springs/ID166305016093713646045370121867432522074/RFP-Parks Master Plan.pdf"}]
/// setAside : []
/// formattedDesc : "This will be the second Parks, Recreation and Open Space Master Plan. The first Master Plan was completed in 2016 and adopted by the Park Commission and City Council. The Master Plan is expected to provide direction on department policies, program offerings, facility maintenance, facility construction and management, general capital improvements, park amenities, parkland development, strategic land acquisition, personnel and staffing levels and budget and finance matters. The purpose of the Master Plan is to create a clear set of goals, policy recommendations, objectives and implementation strategies that will provide direction to City staff, the Park Commission and the City Council for development and enhancement of the City's park system and programs for the next 5-10 years."
/// highlightedDesc : "This will be the second Parks, Recreation and Open Space Master Plan. The first Master Plan was completed in 2016 and adopted by the Park Commission and City Council. The Master Plan is expected to provide direction on department policies, program offerings, facility maintenance, facility construction and management, general capital improvements, park amenities, parkland development, strategic land acquisition, personnel and staffing levels and budget and finance matters. The purpose of the Master Plan is to create a clear set of goals, policy recommendations, objectives and implementation strategies that will provide direction to City staff, the Park Commission and the City Council for development and enhancement of the City's park system and programs for the next 5-10 years."
/// siteId : 4475
/// oppZipcode : "64015"
/// categories : [{"psc_code":"C1AA","score":0.4629688560962677},{"psc_code":"F999","score":0.28256767988204956},{"psc_code":"C1DA","score":0.0359785370528698}]
/// hotOpp : false
/// docCategories : [{"cat_type":null,"cat_code":null,"cat_label":"Parks &amp; Recreation Equipment and Services"}]
/// docRating : "340.0"
/// saved : false

class Opps {
  Opps({
    List<dynamic>? additionalField,
    Additional? additional,
    String? address,
    dynamic agency,
    String? category,
    String? city,
    String? coordinates,
    String? country,
    String? customerType,
    String? description,
    String? docID,
    String? linkURL,
    dynamic linkDetailURL,
    String? oppDetailURL,
    String? name,
    String? formattedStartDate,
    String? formattedResponsedate,
    String? formattedPostDate,
    String? solnum,
    String? soltype,
    String? sourceType,
    String? siteOppStatus,
    num? score,
    String? state,
    String? title,
    String? formattedTitle,
    dynamic highlightedTitle,
    String? seoTitle,
    List<dynamic>? contacts,
    List<dynamic>? events,
    List<Attachments>? attachments,
    List<dynamic>? setAside,
    String? formattedDesc,
    String? highlightedDesc,
    num? siteId,
    String? oppZipcode,
    List<Categories>? categories,
    bool? hotOpp,
    List<DocCategories>? docCategories,
    String? docRating,
    bool? saved,
  }) {
    _additionalField = additionalField;
    _additional = additional;
    _address = address;
    _agency = agency;
    _category = category;
    _city = city;
    _coordinates = coordinates;
    _country = country;
    _customerType = customerType;
    _description = description;
    _docID = docID;
    _linkURL = linkURL;
    _linkDetailURL = linkDetailURL;
    _oppDetailURL = oppDetailURL;
    _name = name;
    _formattedStartDate = formattedStartDate;
    _formattedResponsedate = formattedResponsedate;
    _formattedPostDate = formattedPostDate;
    _solnum = solnum;
    _soltype = soltype;
    _sourceType = sourceType;
    _siteOppStatus = siteOppStatus;
    _score = score;
    _state = state;
    _title = title;
    _formattedTitle = formattedTitle;
    _highlightedTitle = highlightedTitle;
    _seoTitle = seoTitle;
    _contacts = contacts;
    _events = events;
    _attachments = attachments;
    _setAside = setAside;
    _formattedDesc = formattedDesc;
    _highlightedDesc = highlightedDesc;
    _siteId = siteId;
    _oppZipcode = oppZipcode;
    _categories = categories;
    _hotOpp = hotOpp;
    _docCategories = docCategories;
    _docRating = docRating;
    saved = saved;
  }

  Opps.fromJson(dynamic json) {
    if (json['additionalField'] != null) {
      _additionalField = List<dynamic>.from(json['additionalField']);
    }
    _additional = json['additional'] != null
        ? Additional.fromJson(json['additional'])
        : null;
    _address = json['address'];
    _agency = json['agency'];
    _category = json['category'];
    _city = json['city'];
    _coordinates = json['coordinates'];
    _country = json['country'];
    _customerType = json['customerType'];
    _description = json['description'];
    _docID = json['docID'];
    _linkURL = json['linkURL'];
    _linkDetailURL = json['linkDetailURL'];
    _oppDetailURL = json['oppDetailURL'];
    _name = json['name'];
    _formattedStartDate = json['formattedStartDate'];
    _formattedResponsedate = json['formattedResponsedate'];
    _formattedPostDate = json['formattedPostDate'];
    _solnum = json['solnum'];
    _soltype = json['soltype'];
    _sourceType = json['sourceType'];
    _siteOppStatus = json['siteOppStatus'];
    _score = json['score'];
    _state = json['state'];
    _title = json['title'];
    _formattedTitle = json['formattedTitle'];
    _highlightedTitle = json['highlightedTitle'];
    _seoTitle = json['seoTitle'];
    if (json['contacts'] != null) {
      _contacts = List<dynamic>.from(json['contacts']);
    }
    if (json['events'] != null) {
      _events = List<dynamic>.from(json['events']);
    }
    if (json['attachments'] != null) {
      _attachments = [];
      json['attachments'].forEach((v) {
        _attachments!.add(Attachments.fromJson(v));
      });
    }
    if (json['setAside'] != null) {
      _setAside = List<dynamic>.from(json['setAside']);
    }
    _formattedDesc = json['formattedDesc'];
    _highlightedDesc = json['highlightedDesc'];
    _siteId = json['siteId'];
    _oppZipcode = json['oppZipcode'];
    if (json['categories'] != null) {
      _categories = [];
      json['categories'].forEach((v) {
        _categories!.add(Categories.fromJson(v));
      });
    }
    _hotOpp = json['hotOpp'];
    if (json['docCategories'] != null) {
      _docCategories = [];
      json['docCategories'].forEach((v) {
        _docCategories!.add(DocCategories.fromJson(v));
      });
    }
    _docRating = json['docRating'];
    saved = json['saved'];
  }

  List<dynamic>? _additionalField;
  Additional? _additional;
  String? _address;
  dynamic _agency;
  String? _category;
  String? _city;
  String? _coordinates;
  String? _country;
  String? _customerType;
  String? _description;
  String? _docID;
  String? _linkURL;
  dynamic _linkDetailURL;
  String? _oppDetailURL;
  String? _name;
  String? _formattedStartDate;
  String? _formattedResponsedate;
  String? _formattedPostDate;
  String? _solnum;
  String? _soltype;
  String? _sourceType;
  String? _siteOppStatus;
  num? _score;
  String? _state;
  String? _title;
  String? _formattedTitle;
  dynamic _highlightedTitle;
  String? _seoTitle;
  List<dynamic>? _contacts;
  List<dynamic>? _events;
  List<Attachments>? _attachments;
  List<dynamic>? _setAside;
  String? _formattedDesc;
  String? _highlightedDesc;
  num? _siteId;
  String? _oppZipcode;
  List<Categories>? _categories;
  bool? _hotOpp;
  List<DocCategories>? _docCategories;
  String? _docRating;
  bool? saved;

  List<dynamic>? get additionalField => _additionalField;

  Additional? get additional => _additional;

  String? get address => _address;

  dynamic get agency => _agency;

  String? get category => _category;

  String? get city => _city;

  String? get coordinates => _coordinates;

  String? get country => _country;

  String? get customerType => _customerType;

  String? get description => _description;

  String? get docID => _docID;

  String? get linkURL => _linkURL;

  dynamic get linkDetailURL => _linkDetailURL;

  String? get oppDetailURL => _oppDetailURL;

  String? get name => _name;

  String? get formattedStartDate => _formattedStartDate;

  String? get formattedResponsedate => _formattedResponsedate;

  String? get formattedPostDate => _formattedPostDate;

  String? get solnum => _solnum;

  String? get soltype => _soltype;

  String? get sourceType => _sourceType;

  String? get siteOppStatus => _siteOppStatus;

  num? get score => _score;

  String? get state => _state;

  String? get title => _title;

  String? get formattedTitle => _formattedTitle;

  dynamic get highlightedTitle => _highlightedTitle;

  String? get seoTitle => _seoTitle;

  List<dynamic>? get contacts => _contacts;

  List<dynamic>? get events => _events;

  List<Attachments>? get attachments => _attachments;

  List<dynamic>? get setAside => _setAside;

  String? get formattedDesc => _formattedDesc;

  String? get highlightedDesc => _highlightedDesc;

  num? get siteId => _siteId;

  String? get oppZipcode => _oppZipcode;

  List<Categories>? get categories => _categories;

  bool? get hotOpp => _hotOpp;

  List<DocCategories>? get docCategories => _docCategories;

  String? get docRating => _docRating;

}

/// cat_type : null
/// cat_code : null
/// cat_label : "Parks &amp; Recreation Equipment and Services"

class DocCategories {
  DocCategories({
    dynamic catType,
    dynamic catCode,
    String? catLabel,
  }) {
    _catType = catType;
    _catCode = catCode;
    _catLabel = catLabel;
  }

  DocCategories.fromJson(dynamic json) {
    _catType = json['cat_type'];
    _catCode = json['cat_code'];
    _catLabel = json['cat_label'];
  }

  dynamic _catType;
  dynamic _catCode;
  String? _catLabel;


  dynamic get catType => _catType;

  dynamic get catCode => _catCode;

  String? get catLabel => _catLabel;
}

/// psc_code : "C1AA"
/// score : 0.4629688560962677

class Categories {
  Categories({
    String? pscCode,
    num? score,
  }) {
    _pscCode = pscCode;
    _score = score;
  }

  Categories.fromJson(dynamic json) {
    _pscCode = json['psc_code'];
    _score = json['score'];
  }

  String? _pscCode;
  num? _score;

  String? get pscCode => _pscCode;
  num? get score => _score;

}

/// filename : "RFP-Parks Master Plan.pdf"
/// source_url : "http://bluespringsgov.com/DocumentCenter/View/17743"
/// storage_url : "https://imstage.s3.amazonaws.com/City of Blue Springs/ID166305016093713646045370121867432522074/RFP-Parks Master Plan.pdf"

class Attachments {
  Attachments({
    String? filename,
    String? sourceUrl,
    String? storageUrl,
  }) {
    _filename = filename;
    _sourceUrl = sourceUrl;
    _storageUrl = storageUrl;
  }

  Attachments.fromJson(dynamic json) {
    _filename = json['filename'];
    _sourceUrl = json['source_url'];
    _storageUrl = json['storage_url'];
  }

  String? _filename;
  String? _sourceUrl;
  String? _storageUrl;

  String? get filename => _filename;

  String? get sourceUrl => _sourceUrl;

  String? get storageUrl => _storageUrl;
}

/// isRecentContractOrAward : "false"

class Additional {
  Additional({
    String? isRecentContractOrAward,
  }) {
    _isRecentContractOrAward = isRecentContractOrAward;
  }

  Additional.fromJson(dynamic json) {
    _isRecentContractOrAward = json['isRecentContractOrAward'];
  }

  String? _isRecentContractOrAward;

  String? get isRecentContractOrAward => _isRecentContractOrAward;

}
