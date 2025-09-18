import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:im_flutter/views/inbox_tab.dart';
import 'package:im_flutter/views/more_tab/more_tab.dart';
import 'package:im_flutter/views/opportunity_tab.dart';
import 'package:im_flutter/views/search_tab.dart';

final List<GlobalKey<NavigatorState>> navigatorKeys = [
  GlobalKey<NavigatorState>(),
  GlobalKey<NavigatorState>(),
  GlobalKey<NavigatorState>(),
  GlobalKey<NavigatorState>(),
];

class HomeSearch extends StatefulWidget {
  const HomeSearch({super.key});

  @override
  State<HomeSearch> createState() => _HomeSearchState();
}

class _HomeSearchState extends State<HomeSearch> {
  int currentPage = 0;
  DateTime? lastBackPressTime;

  final List<Widget> pages = [
    const SearchTab(),
    const OpportunityTab(),
    const InboxTab(),
    const MoreTab()
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PopScope(
        canPop: false,
          onPopInvokedWithResult: (didPop, result){
            final currentNavigator = navigatorKeys[currentPage];
            if (currentNavigator.currentState?.canPop() ?? false) {
              // If user is under the hierarchy of screen then pop.
              currentNavigator.currentState?.pop();
              return;
            }else {
              // If user is root index then ask to exit and exit.
              final now = DateTime.now();
              if (lastBackPressTime == null ||
                  now.difference(lastBackPressTime!) > const Duration(seconds: 2)) {
                lastBackPressTime = now;
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Press back again to exit'),
                    duration: Duration(seconds: 2),
                  ),
                );
                return;
              } else {
                // Exit the app.
                SystemNavigator.pop(); // This will close the app.
              }
            }

          },
          child: _buildOffstageNavigator(currentPage)
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentPage,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        onTap: _onTap,
        items: [
          BottomNavigationBarItem(
            icon: Image.asset('assets/images/search.png',
                width: 20, height: 20),
            label: "Search",
            activeIcon: Container(
              decoration: BoxDecoration(
                  color: Colors.pink.shade100,
                  borderRadius: BorderRadius.circular(15)),
              child: Padding(
                padding: const EdgeInsets.only(
                    top: 5, bottom: 5, left: 15, right: 15),
                child: Image.asset('assets/images/search_selected.png',
                    width: 20, height: 20),
              ),
            ),
          ),
          BottomNavigationBarItem(
            icon:
                Image.asset('assets/images/saved.png', width: 20, height: 20),
            label: "Opportunity",
            activeIcon: Container(
              decoration: BoxDecoration(
                  color: Colors.pink.shade100,
                  borderRadius: BorderRadius.circular(15)),
              child: Padding(
                padding: const EdgeInsets.only(
                    top: 5, bottom: 5, left: 15, right: 15),
                child: Image.asset('assets/images/opportunity_selected.png',
                    width: 20, height: 20),
              ),
            ),
          ),
          BottomNavigationBarItem(
              icon: Image.asset('assets/images/inbox.png',
                  width: 20, height: 20),
              label: "Notification",
              activeIcon: Container(
                decoration: BoxDecoration(
                    color: Colors.pink.shade100,
                    borderRadius: BorderRadius.circular(15)),
                child: Padding(
                  padding: const EdgeInsets.only(
                      top: 5, bottom: 5, left: 15, right: 15),
                  child: Image.asset(
                      'assets/images/notification_selected.png',
                      width: 20,
                      height: 20),
                ),
              )),
          BottomNavigationBarItem(
              icon: Image.asset('assets/images/menu.png',
                  width: 20, height: 20),
              label: "More",
              activeIcon: Container(
                decoration: BoxDecoration(
                    color: Colors.pink.shade100,
                    borderRadius: BorderRadius.circular(15)),
                child: Padding(
                  padding: const EdgeInsets.only(
                      top: 5, bottom: 5, left: 15, right: 15),
                  child: Image.asset('assets/images/more_selected.png',
                      width: 20, height: 20),
                ),
              )),
        ],
      ),
    );
  }

  Widget _buildOffstageNavigator(int index) {
    return Offstage(
      offstage: currentPage != index,
      child: Navigator(
        key: navigatorKeys[index],
        onGenerateRoute: (RouteSettings settings) {
          return MaterialPageRoute(builder: (_) => pages[index]);
        },
      ),
    );
  }

  void _onTap(int index) {
    if (index == currentPage) {
      // If already on the tab, pop to the first screen
      navigatorKeys[index].currentState?.popUntil((route) => route.isFirst);
    } else {
      setState(() {
        currentPage = index;
      });
    }
  }
}
