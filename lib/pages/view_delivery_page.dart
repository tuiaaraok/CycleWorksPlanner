import 'package:cycle_works_planner/local/tables/tables.dart';
import 'package:cycle_works_planner/pages/photo_page.dart';
import 'package:cycle_works_planner/pages/planning_page.dart';
import 'package:intl/intl.dart';

import '../widgets/widget.dart';

class ViewDeliveryPage extends StatefulWidget {
  ViewDeliveryPage({super.key, required this.deliveryData});
  DeliveryData deliveryData;
  @override
  State<ViewDeliveryPage> createState() => _ViewDeliveryPageState();
}

class _ViewDeliveryPageState extends State<ViewDeliveryPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget2(title: "View delivery"),
      body: SizedBox(
        width: double.infinity,
        child: Column(
          children: [
            SizedBox(height: 20.h),
            Container(
              width: 342.w,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(6.r)),
              ),
              padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
              child: Column(
                children: [
                  _bodyViewDelivery("ID", widget.deliveryData.id.toString()),
                  Divider(height: 1, color: Color(0xFFD8D8D8)),
                  _bodyViewDelivery(
                    "Parcel type",
                    widget.deliveryData.parcelType.toString(),
                  ),
                  Divider(height: 1, color: Color(0xFFD8D8D8)),
                  _bodyViewDelivery(
                    "Urgency",
                    widget.deliveryData.urgency.toString(),
                  ),
                  Divider(height: 1, color: Color(0xFFD8D8D8)),
                  _bodyViewDelivery(
                    "Recipient",
                    widget.deliveryData.recipient.toString(),
                  ),
                  Divider(height: 1, color: Color(0xFFD8D8D8)),
                  _bodyViewDelivery(
                    "Address",
                    widget.deliveryData.address.toString(),
                  ),
                  Divider(height: 1, color: Color(0xFFD8D8D8)),
                  _bodyViewDelivery(
                    "Date",
                    DateFormat("dd/MM/yyyy").format(widget.deliveryData.date),
                  ),
                  Divider(height: 1, color: Color(0xFFD8D8D8)),
                  _bodyViewDelivery(
                    "Note",
                    widget.deliveryData.notes.toString(),
                  ),
                  SizedBox(height: 41.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute<void>(
                              builder:
                                  (BuildContext context) => PlanningPage(
                                    deliveryData: widget.deliveryData,
                                  ),
                            ),
                          );
                        },
                        child: Container(
                          width: 147.51.w,
                          height: 49.h,
                          decoration: BoxDecoration(
                            color: Color(0xFF4430A1),
                            borderRadius: BorderRadius.all(
                              Radius.circular(6.r),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              "View journal",
                              style: TextStyle(
                                fontSize: 16.sp,
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute<void>(
                              builder:
                                  (BuildContext context) =>
                                      PhotoPage(delivery: widget.deliveryData),
                            ),
                          );
                        },
                        child: Container(
                          width: 147.51.w,
                          height: 49.h,
                          decoration: BoxDecoration(
                            color: Color(0xFF4430A1),
                            borderRadius: BorderRadius.all(
                              Radius.circular(6.r),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              "View photos",
                              style: TextStyle(
                                fontSize: 16.sp,
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Row _bodyViewDelivery(String title, String subtitle) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: Colors.black,
            fontSize: 16.sp,
          ),
        ),
        Text(
          subtitle,
          style: TextStyle(
            fontWeight: FontWeight.w400,
            color: Colors.black,
            fontSize: 16.sp,
          ),
        ),
      ],
    );
  }
}

// ignore: must_be_immutable
class AppBarWidget2 extends StatelessWidget implements PreferredSizeWidget {
  AppBarWidget2({super.key, required this.title, this.onTap});
  final AppTheme appTheme = AppTheme.light();
  String title;
  void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    onTap ??= () {
      Navigator.pop(context);
    };
    return PreferredSize(
      preferredSize: preferredSize,
      child: Align(
        alignment: Alignment.bottomCenter,
        child: Container(
          color: Color(0xFF4430A1),
          height: 69.h,
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: onTap,
                child: Icon(
                  Icons.arrow_back,
                  size: 32.w,
                  color: appTheme.colors.iconColor,
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(right: 32.w),
                  child: Text(
                    title,
                    textAlign: TextAlign.center,
                    style: appTheme.textStyles.appBar,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size(double.infinity, 69.h);
}

class AppBarTitleWidget extends StatelessWidget implements PreferredSizeWidget {
  AppBarTitleWidget({super.key, required this.title});
  final AppTheme appTheme = AppTheme.light();
  String title;

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: preferredSize,
      child: Align(
        alignment: Alignment.bottomCenter,
        child: Container(
          color: Color(0xFF4430A1),
          height: 69.h,
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Center(
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: appTheme.textStyles.appBar,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size(double.infinity, 69.h);
}

class AppBarWidgetIcon extends StatelessWidget implements PreferredSizeWidget {
  AppBarWidgetIcon({super.key, required this.title, this.onTap});
  final AppTheme appTheme = AppTheme.light();
  String title;
  void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    onTap ??= () {
      Navigator.pop(context);
    };
    return PreferredSize(
      preferredSize: preferredSize,
      child: Align(
        alignment: Alignment.bottomCenter,
        child: SizedBox(
          width: 352.w,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Icon(
                  Icons.arrow_back_ios,
                  size: 32.w,
                  color: appTheme.colors.iconColor,
                ),
              ),
              Text(
                title,
                textAlign: TextAlign.center,
                style: appTheme.textStyles.appBar,
              ),
              GestureDetector(
                onTap: onTap,
                child: Icon(
                  Icons.add,
                  size: 32.w,
                  color: appTheme.colors.iconColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size(double.infinity, 44.h);
}
