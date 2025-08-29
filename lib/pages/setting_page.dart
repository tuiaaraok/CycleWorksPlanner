import 'package:cycle_works_planner/widgets/btn_widget.dart';

import '../widgets/widget.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({super.key});

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(title: "Setting"),
      body: Column(
        children: [
          SizedBox(height: 104.h),
          SizedBox(
            height: 240.h,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MainBtnWiget(
                  title: "Contact us",
                  onTap: () {},
                  image: "assets/icons/contact_us.png",
                ),
                MainBtnWiget(
                  title: "Rate us",
                  onTap: () {},
                  image: "assets/icons/rate_us.png",
                ),
                MainBtnWiget(
                  title: "Privacy policy",
                  onTap: () {},
                  image: "assets/icons/privacy_policy.png",
                ),
              ],
            ),
          ),
          Spacer(),
          Image.asset("assets/home.png", width: 402.w, height: 268.h),
        ],
      ),
    );
  }
}
