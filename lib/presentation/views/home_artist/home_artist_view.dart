import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:yove/presentation/core/styles/styles.dart';
import 'package:yove/presentation/core/widgets/n_button.dart';
import 'package:yove/presentation/views/home_artist/home_artist_view_controller.dart';
import 'package:yove/presentation/views/home_artist/tab/appointment_artist_tab.dart';
import 'package:yove/presentation/views/home_artist/tab/messages_artist_tab.dart';
import 'package:yove/presentation/views/home_artist/tab/profile_artist_tab.dart';

class HomeArtistView extends GetView<HomeArtistViewController> {
  HomeArtistView() : super();

  @override
  Widget build(BuildContext context) {
    return controller.obx((state) => _buildContent(context),
        onLoading: Container(
          color: kBackgroundColor,
          child: Center(
            child: CircularProgressIndicator(
              color: kPrimary,
            ),
          ),
        ));
  }

  Widget _buildContent(BuildContext context) {
    return controller.obx(
      (state) => Scaffold(
        backgroundColor: kBackgroundColor,
        bottomNavigationBar: BottomNavigationBar(
          showSelectedLabels: false,
          showUnselectedLabels: false,
          backgroundColor: Colors.white,
          currentIndex: controller.selectedIndex.value,
          onTap: controller.changeTab,
          items: [
            BottomNavigationBarItem(
                icon: Icon(FontAwesome.list_solid,
                    size: 30,
                    color: controller.tabController.index == 0
                        ? kPrimary
                        : Colors.grey),
                label: ""),
            BottomNavigationBarItem(
                icon: Icon(FontAwesome.message,
                    size: 30,
                    color: controller.tabController.index == 1
                        ? kPrimary
                        : Colors.grey),
                label: ""),
            BottomNavigationBarItem(
                icon: Icon(FontAwesome.user,
                    size: 30,
                    color: controller.tabController.index == 2
                        ? kPrimary
                        : Colors.grey),
                label: ""),
          ],
        ),
        body: TabBarView(controller: controller.tabController, children: [
          AppointmentArtistTab(),
          MessagesArtistsTab(),
          ProfileArtistTab()
        ]),
      ),
    );
  }
}
