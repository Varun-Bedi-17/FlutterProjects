class OppDetailModel {
  List<dynamic>? additionalFields;
  Additional? additional;
  String address;
  String agency;
  String city;
  String coordinates;
  String country;
  String customerType;
  String docId;
  String linkUrl;
  String description;
  String oppDetailUrl;
  String name;
  String category;
  String formattedStartDate;
  String? formattedResponsedate;
  String solnum;
  String soltype;
  String siteOppStatus;
  String state;
  String title;
  int siteId;
  List<Contact>? contacts;
  List<dynamic>? events;
  List<dynamic>? suppliers;
  List<Attachments>? attachments;
  List<dynamic>? setAside;
  String formattedDesc;
  int postdate;
  int startDate;
  String oppZipcode;
  List<String>? agencyHierarchy;
  bool sourceViewStatus;
  String sshot;
  List<String>? significantTermTitle;
  String county;
  List<Location>? location;
  dynamic placeOfPerformanceLocation;
  Location? officeLocation;
  int views;
  List<DocCategory>? docCategories;
  String docRating;
  bool saved;

  OppDetailModel({
    required this.additionalFields,
    required this.additional,
    required this.address,
    required this.agency,
    required this.city,
    required this.coordinates,
    required this.country,
    required this.customerType,
    required this.docId,
    required this.linkUrl,
    required this.description,
    required this.oppDetailUrl,
    required this.name,
    required this.category,
    required this.formattedStartDate,
    required this.formattedResponsedate,
    required this.solnum,
    required this.soltype,
    required this.siteOppStatus,
    required this.state,
    required this.title,
    required this.siteId,
    required this.contacts,
    required this.events,
    required this.suppliers,
    required this.attachments,
    required this.setAside,
    required this.formattedDesc,
    required this.postdate,
    required this.startDate,
    required this.oppZipcode,
    required this.agencyHierarchy,
    required this.sourceViewStatus,
    required this.sshot,
    required this.significantTermTitle,
    required this.county,
    required this.location,
    required this.placeOfPerformanceLocation,
    required this.officeLocation,
    required this.views,
    required this.docCategories,
    required this.docRating,
    required this.saved,
  });

  factory OppDetailModel.fromJson(Map<String, dynamic> json) => OppDetailModel(
    additionalFields: List<dynamic>.from(json["additionalFields"].map((x) => x)),
    additional: Additional.fromJson(json["additional"]),
    address: json["address"],
    agency: json["agency"],
    city: json["city"],
    coordinates: json["coordinates"],
    country: json["country"],
    customerType: json["customerType"],
    docId: json["docID"],
    linkUrl: json["linkURL"],
    description: json["description"],
    oppDetailUrl: json["oppDetailURL"],
    name: json["name"],
    category: json["category"],
    formattedStartDate: json["formattedStartDate"],
    formattedResponsedate: json["formattedResponsedate"],
    solnum: json["solnum"],
    soltype: json["soltype"],
    siteOppStatus: json["siteOppStatus"],
    state: json["state"],
    title: json["title"],
    siteId: json["siteId"],
    contacts: json["contacts"] == null ? null : List<Contact>.from(json["contacts"].map((x) => Contact.fromJson(x))),
    events: List<dynamic>.from(json["events"].map((x) => x)),
    suppliers: List<dynamic>.from(json["suppliers"].map((x) => x)),
    attachments: json["attachments"] == null ? [] : List<Attachments>.from(json["attachments"].map((x) => Attachments.fromJson(x))),
    setAside: List<dynamic>.from(json["setAside"].map((x) => x)),
    formattedDesc: json["formattedDesc"],
    postdate: json["postdate"],
    startDate: json["startDate"],
    oppZipcode: json["oppZipcode"],
    agencyHierarchy: json["agencyHierarchy"] == null ? [] : List<String>.from(json["agencyHierarchy"]?.map((x) => x)),
    sourceViewStatus: json["sourceViewStatus"],
    sshot: json["sshot"],
    significantTermTitle: json["significantTermTitle"] == null ? null : List<String>.from(json["significantTermTitle"].map((x) => x)),
    county: json["county"],
    location: json["location"] == null ? null : List<Location>.from(json["location"].map((x) => Location.fromJson(x))),
    placeOfPerformanceLocation: json["placeOfPerformanceLocation"],
    officeLocation: json["officeLocation"] == null ? null : Location.fromJson(json["officeLocation"]),
    views: json["views"],
    docCategories: json["docCategories"] == null ? [] : List<DocCategory>.from(json["docCategories"].map((x) => DocCategory.fromJson(x))),
    docRating: json["docRating"],
    saved: json["saved"],
  );

}

class Additional {
  String isHotOpp;
  String isRecentContractOrAward;
  String isExpired;

  Additional({
    required this.isHotOpp,
    required this.isRecentContractOrAward,
    required this.isExpired,
  });

  factory Additional.fromJson(Map<String, dynamic> json) => Additional(
    isHotOpp: json["isHotOpp"],
    isRecentContractOrAward: json["isRecentContractOrAward"],
    isExpired: json["isExpired"],
  );
}

class Attachments {
  String? filename;
  String? sourceUrl;
  String? storageUrl;

  Attachments({
    this.filename,
    this.sourceUrl,
    this.storageUrl,
  });

  factory Attachments.fromJson(Map<String, dynamic> json) => Attachments(
    filename: json["filename"],
    sourceUrl: json["source_url"],
    storageUrl: json["storage_url"],
  );
}

class Contact {
  String contactId;
  String contactText;
  String contactType;
  dynamic phone;
  dynamic designation;

  Contact({
    required this.contactId,
    required this.contactText,
    required this.contactType,
    required this.phone,
    required this.designation,
  });

  factory Contact.fromJson(Map<String, dynamic> json) => Contact(
    contactId: json["contact_id"],
    contactText: json["contact_text"],
    contactType: json["contact_type"],
    phone: json["phone"],
    designation: json["designation"],
  );

}

class DocCategory {
  String? catType;
  String? catCode;
  String? catLabel;

  DocCategory({
    required this.catType,
    required this.catCode,
    required this.catLabel,
  });

  factory DocCategory.fromJson(Map<String, dynamic> json) => DocCategory(
    catType: json["cat_type"],
    catCode: json["cat_code"],
    catLabel: json["cat_label"],
  );

}

class Location {
  String country;
  String address;
  String city;
  dynamic level;
  dynamic county;
  String geoCoordinates;
  String? locType;
  String state;
  String? postalCode;

  Location({
    required this.country,
    required this.address,
    required this.city,
    required this.level,
    required this.county,
    required this.geoCoordinates,
    required this.locType,
    required this.state,
    required this.postalCode,
  });

  factory Location.fromJson(Map<String, dynamic> json) => Location(
    country: json["country"],
    address: json["address"],
    city: json["city"],
    level: json["level"],
    county: json["county"],
    geoCoordinates: json["geo_coordinates"],
    locType: json["loc_type"],
    state: json["state"],
    postalCode: json["postal_code"],
  );
}

