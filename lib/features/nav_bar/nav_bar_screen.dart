import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../core/utils/constants/app_colors.dart';
import '../contacts/contract_list/controllers/all_my_contact_controller.dart';
import '../contacts/incoming_requst/controllers/incoming_requst_controller.dart';
import '../contacts/presentations/screens/contact_screens.dart';
import '../plans/all/controllers/all_event_controllers.dart';
import '../plans/presentations/screens/plans_screens.dart';
import '../profile/presentations/screens/profile_screens.dart';

class SimpleThreeTabNavBar extends StatefulWidget {
  @override
  _SimpleThreeTabNavBarState createState() => _SimpleThreeTabNavBarState();
}

class _SimpleThreeTabNavBarState extends State<SimpleThreeTabNavBar> {
  int _selectedIndex = 0;

  final List<String> _labels = ['Plans', 'Contacts', 'Profile'];

  final List<_NavItem> _items = [
    _NavItem(
      activeSvgPath: 'assets/icons/plans_active.svg',
      inactiveSvgPath: 'assets/icons/plans.svg',
    ),
    _NavItem(
      activeSvgPath: 'assets/icons/contacts_active.svg',
      inactiveSvgPath: 'assets/icons/Contacts.svg',
    ),
    _NavItem(
      activeSvgPath: 'assets/icons/profile_active.svg',
      inactiveSvgPath: 'assets/icons/Profile1.svg',
    ),
  ];

  final List<Widget> _pages = [
    PlansScreens(),
    ContactScreens(),
    ProfileScreens(),
  ];

  final Color activeTextColor = AppColors.primary;
  final Color inactiveTextColor = Colors.grey;
  final AllMyContactController allMyContactController =
      Get.find<AllMyContactController>();
  final AllEventController allEventController = Get.find<AllEventController>();
  final incoming_requst_Contacts_Controller incomingRequest =
      Get.find<incoming_requst_Contacts_Controller>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: Container(
        height: 84.h,
        padding: EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(_items.length, (index) {
            final bool selected = index == _selectedIndex;

            final textColor = selected ? activeTextColor : inactiveTextColor;
            final svgPath = selected
                ? _items[index].activeSvgPath
                : _items[index].inactiveSvgPath;

            return GestureDetector(
              onTap: () => setState(() => _selectedIndex = index),
              behavior: HitTestBehavior.opaque,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    height: 23.h,
                    width: 23.w,
                    child: SvgPicture.asset(svgPath, fit: BoxFit.contain),
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    _labels[index],
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: textColor,
                      fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}

class _NavItem {
  final String activeSvgPath;
  final String inactiveSvgPath;

  _NavItem({required this.activeSvgPath, required this.inactiveSvgPath});
}
