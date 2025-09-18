class RecommendedOppModel {
  String? oppId;
  String? agency;
  String? formattedResponseDate;
  String? seoTitle;
  String? title;
  String? soltype;
  String? description;

  RecommendedOppModel({
    this.oppId,
    this.agency,
    this.formattedResponseDate,
    this.seoTitle,
    this.title,
    this.soltype,
    this.description,
  });

  factory RecommendedOppModel.fromJson(Map<String, dynamic> json) => RecommendedOppModel(
    oppId: json["oppId"],
    agency: json["agency"],
    formattedResponseDate: json["formattedResponseDate"],
    seoTitle: json["seoTitle"],
    title: json["title"],
    soltype: json["soltype"],
    description: json["description"],
  );

}