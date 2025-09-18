class CategoryResponseModel{
  String? code;
  int? count;
  String? desc;
  String? oppName;

  CategoryResponseModel(this.code, this.count, this.desc, this.oppName);

  // Factory constructor for JSON deserialization
  factory CategoryResponseModel.fromJson(Map<String, dynamic> json) {
    return CategoryResponseModel(
      json['code'] as String?,
      json['count'] as int?,
      json['desc'] as String?,
      json['oppName'] as String?
    );
  }

}