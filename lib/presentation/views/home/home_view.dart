import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:yove/presentation/core/styles/styles.dart';
import 'package:yove/presentation/views/home/home_view_controller.dart';
import 'package:yove/presentation/views/home/tab/list_profile_tab.dart';
import 'package:yove/presentation/views/home/tab/messages_tab.dart';
import 'package:yove/presentation/views/home/tab/profile_tab.dart';

class HomeView extends GetView<HomeViewController> {
  HomeView() : super();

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
    return Scaffold(
      backgroundColor: kBackgroundColor,
      bottomNavigationBar: BottomNavigationBar(
        showSelectedLabels: false,
        showUnselectedLabels: false,
        backgroundColor: Colors.white,
        currentIndex: controller.selectedIndex.value,
        onTap: controller.changeTab,
        items: [
          BottomNavigationBarItem(
              backgroundColor: Colors.white,
              icon: Icon(
                LineAwesome.search_solid,
                color: controller.tabController.index == 0
                    ? kPrimary
                    : Colors.grey,
                size: 40,
              ),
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
      body: TabBarView(
          controller: controller.tabController,
          children: [ListProfileTab(), MessagesTab(), ProfileTab()]),
    );
  }
}
