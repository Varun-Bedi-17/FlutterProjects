class ProfileScreenModel {
  String title;
  String? imageAsset;
  bool isToggleShown;
  bool? isToggleChecked;

  ProfileScreenModel({
    required this.title,
    this.imageAsset,
    required this.isToggleShown,
    this.isToggleChecked,
  });
}
