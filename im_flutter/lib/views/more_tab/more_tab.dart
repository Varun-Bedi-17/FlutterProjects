import 'package:flutter/material.dart';
import 'package:im_flutter/models/profile_screen_model.dart';
import 'package:im_flutter/views/more_tab/manage_alert_screen.dart';
import 'package:im_flutter/views/more_tab/searches_screen.dart';
import 'package:im_flutter/views/more_tab/webview_screen.dart';

class MoreTab extends StatefulWidget {
  const MoreTab({super.key});

  @override
  State<StatefulWidget> createState() => _MoreTabState();
}

class _MoreTabState extends State<MoreTab> {
  final List<ProfileScreenModel> profileScreenModelList = [
    ProfileScreenModel(
        title: 'APP SETTING',
        imageAsset: null,
        isToggleShown: false,
        isToggleChecked: null),
    ProfileScreenModel(
        title: 'Notification',
        imageAsset: 'assets/images/profile_notification.png',
        isToggleShown: true,
        isToggleChecked: true),
    ProfileScreenModel(
        title: 'Manage Alerts',
        imageAsset: 'assets/images/profile_manage_alerts.png',
        isToggleShown: false,
        isToggleChecked: null),
    ProfileScreenModel(
        title: 'Edit Profile',
        imageAsset: 'assets/images/profile_edit_profile.png',
        isToggleShown: false,
        isToggleChecked: null),
    ProfileScreenModel(
        title: 'Searches',
        imageAsset: 'assets/images/profile_searches.png',
        isToggleShown: false,
        isToggleChecked: null),
    ProfileScreenModel(
        title: 'ABOUT APP',
        imageAsset: null,
        isToggleShown: false,
        isToggleChecked: null),
    ProfileScreenModel(
        title: 'About Us',
        imageAsset: 'assets/images/profile_about_us.png',
        isToggleShown: false,
        isToggleChecked: null),
    ProfileScreenModel(
        title: 'Buyers',
        imageAsset: 'assets/images/profile_buyers.png',
        isToggleShown: false,
        isToggleChecked: null),
    ProfileScreenModel(
        title: 'Sellers',
        imageAsset: 'assets/images/profile_sellers.png',
        isToggleShown: false,
        isToggleChecked: null),
    ProfileScreenModel(
        title: 'Sign Out',
        imageAsset: 'assets/images/profile_signout.png',
        isToggleShown: false,
        isToggleChecked: null),
  ];

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (canPop, d) {
        print('Reached');
      },
      child: Scaffold(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              height: MediaQuery.of(context).size.height * 0.20,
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
              child: const Padding(
                padding:
                    EdgeInsets.only(top: 50, left: 10, right: 10, bottom: 0),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundImage:
                          AssetImage('assets/images/home_user_image.png'),
                      radius: 25,
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 10.0),
                      child: Text(
                        'testing2@mailnesia.com',
                        style: TextStyle(color: Colors.white, fontSize: 18.0),
                      ),
                    )
                  ],
                ),
              ),
            ),
            Expanded(
                child: ListView.builder(
              itemCount: profileScreenModelList.length,
              padding: EdgeInsets.zero,
              itemBuilder: (BuildContext context, int index) {
                return GestureDetector(
                  onTap: () {
                    openNewScreen(index);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 12.0, horizontal: 10.0),
                    child: Row(
                      children: [
                        if (profileScreenModelList[index].imageAsset != null)
                          Padding(
                            padding:
                                const EdgeInsets.only(right: 5.0, left: 8.0),
                            child: Image.asset(
                                profileScreenModelList[index].imageAsset!,
                                width: 22.0,
                                height: 22.0),
                          ),
                        Expanded(
                          child: Text(
                            profileScreenModelList[index].title,
                            style: TextStyle(
                              fontSize: 13.0,
                              color: profileScreenModelList[index].imageAsset !=
                                      null
                                  ? const Color(0xFF1E1E1E)
                                  : const Color(0xFFB2B2B2),
                            ),
                          ),
                        ),
                        (profileScreenModelList[index].imageAsset != null)
                            ? (profileScreenModelList[index].isToggleShown)
                                ? SizedBox(
                                    height: 22,
                                    width: 40,
                                    child: FittedBox(
                                      child: Switch(
                                          value: profileScreenModelList[index]
                                              .isToggleChecked!,
                                          onChanged: (value) => {
                                                setState(() {
                                                  profileScreenModelList[index]
                                                          .isToggleChecked =
                                                      !profileScreenModelList[
                                                              index]
                                                          .isToggleChecked!;
                                                })
                                              },
                                          materialTapTargetSize:
                                              MaterialTapTargetSize.shrinkWrap),
                                    ),
                                  )
                                : Image.asset(
                                    'assets/images/profile_next_button.png',
                                    width: 22.0,
                                    height: 22.0)
                            : const SizedBox()
                      ],
                    ),
                  ),
                );
              },
            ))
          ],
        ),
      ),
    );
  }

  void openNewScreen(int index) {
    switch (index) {
      case 2:
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => const ManageAlertScreen()));
        break;
      case 4:
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => const SearchesScreen()));
        break;
      case 6:
        /*navigatorKeys[3].currentState?.push(
          MaterialPageRoute(builder: (context) => const WebviewScreen(webViewUrl: 'https://beta.instantmarkets.com/about')),
        );*/
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => const WebviewScreen(
                    webViewUrl: 'https://beta.instantmarkets.com/about')));
        break;
      case 7:
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => const WebviewScreen(
                    webViewUrl: 'https://beta.instantmarkets.com/buyers')));
        break;
      case 8:
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => const WebviewScreen(
                    webViewUrl: 'https://beta.instantmarkets.com/sellers')));
        break;
    }
  }
}
