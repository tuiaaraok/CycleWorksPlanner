import 'package:cycle_works_planner/pages/add_delivery_page.dart';
import 'package:cycle_works_planner/pages/delivery_page.dart';
import 'package:cycle_works_planner/pages/directory_page.dart';
import 'package:cycle_works_planner/pages/planning_page.dart';
import 'package:cycle_works_planner/pages/setting_page.dart';
import 'package:cycle_works_planner/widgets/btn_widget.dart';

import '../widgets/widget.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Image.asset("assets/home.png", width: 402.w, height: 268.h),
          SizedBox(height: 82.h),
          SizedBox(
            height: 410.h,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MainBtnWiget(
                  title: "Add Delivery",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (BuildContext context) => AddDeliveryPage(),
                      ),
                    );
                  },
                  image: 'assets/icons/add_delivery.png',
                ),
                MainBtnWiget(
                  title: "Delivery",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (BuildContext context) => DeliveryPage(),
                      ),
                    );
                  },
                  image: 'assets/icons/delivery.png',
                ),
                MainBtnWiget(
                  title: "Directory",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (BuildContext context) => DirectoryPage(),
                      ),
                    );
                  },
                  image: 'assets/icons/directory.png',
                ),
                MainBtnWiget(
                  title: "Planning",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (BuildContext context) => PlanningPage(),
                      ),
                    );
                  },
                  image: 'assets/icons/planning.png',
                ),
                MainBtnWiget(
                  title: "Settings",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (BuildContext context) => SettingPage(),
                      ),
                    );
                  },
                  image: 'assets/icons/setting.png',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
