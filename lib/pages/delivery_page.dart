import 'package:cycle_works_planner/data_sources/delivery_dao.dart';
import 'package:cycle_works_planner/injectable/injectable.dart';
import 'package:cycle_works_planner/pages/add_delivery_page.dart';
import 'package:cycle_works_planner/pages/view_delivery_page.dart';
import 'package:intl/intl.dart';

import '../local/tables/tables.dart';
import '../widgets/widget.dart';

class DeliveryPage extends StatefulWidget {
  const DeliveryPage({super.key});

  @override
  State<DeliveryPage> createState() => _DeliveryPageState();
}

class _DeliveryPageState extends State<DeliveryPage> {
  DeliveryDao deliveryDao = DeliveryDao(getIt<AppDatabase>());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(title: "Delivery"),
      body: SizedBox(
        width: double.infinity,
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 14.h),
              BtnCreateInfo(
                title: '+Add Delivery',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (BuildContext context) => AddDeliveryPage(),
                    ),
                  );
                },
              ),
              SizedBox(height: 14.h),
              StreamBuilder(
                stream: deliveryDao.watchDeliveryList(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Center(child: Text("Error"));
                  }
                  if (snapshot.data == null) {
                    return Center(child: Text("Empty Delivery"));
                  } else {
                    return Column(
                      children:
                          snapshot.data!
                              .map(
                                (toElement) => _BodyDelivery(
                                  deliveryData: toElement,
                                  deliveryDao: deliveryDao,
                                ),
                              )
                              .toList(),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ignore: must_be_immutable
class BtnCreateInfo extends StatelessWidget {
  BtnCreateInfo({super.key, required this.title, required this.onTap});
  String title;
  void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 338.w,
        height: 48.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(10.r)),
          color: Color(0xFF28A745),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}

// ignore: must_be_immutable, unused_element
class _BodyDelivery extends StatelessWidget {
  _BodyDelivery({required this.deliveryData, required this.deliveryDao});
  DeliveryData deliveryData;
  DeliveryDao deliveryDao;
  TextStyle subTitleStyle = TextStyle(
    fontSize: 18.sp,
    color: Color(0xFF555555),
    fontWeight: FontWeight.w400,
  );
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute<void>(
            builder:
                (BuildContext context) =>
                    ViewDeliveryPage(deliveryData: deliveryData),
          ),
        );
      },
      child: Container(
        width: 338.w,
        padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 14.w),
        margin: EdgeInsets.only(bottom: 14.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(10.r)),
          border: Border(left: BorderSide(color: Colors.lime, width: 3.w)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              "Delivery No. ${deliveryData.id}",
              style: TextStyle(fontSize: 19.sp, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 10.h),
            _bodyDeliverySubtitle("Type", deliveryData.parcelType),
            _bodyDeliverySubtitle("Urgency", deliveryData.urgency),
            _bodyDeliverySubtitle("Recipient", deliveryData.recipient),
            _bodyDeliverySubtitle(
              "Date",
              DateFormat("dd/MM/yyyy").format(deliveryData.date),
            ),
            SizedBox(height: 10.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder:
                            (BuildContext context) =>
                                AddDeliveryPage(deliveryData: deliveryData),
                      ),
                    );
                  },
                  child: Container(
                    width: 147.51.w,
                    height: 39.h,
                    decoration: BoxDecoration(
                      color: Color(0xFF969696),
                      borderRadius: BorderRadius.all(Radius.circular(6.r)),
                    ),
                    child: Center(
                      child: Text(
                        "Edit",
                        style: TextStyle(
                          fontSize: 18.sp,
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    deliveryDao.deleteDelivery(deliveryData);
                  },
                  child: Container(
                    width: 147.51.w,
                    height: 39.h,
                    decoration: BoxDecoration(
                      color: Color(0xFFDF1A00),
                      borderRadius: BorderRadius.all(Radius.circular(6.r)),
                    ),
                    child: Center(
                      child: Text(
                        "Save",
                        style: TextStyle(
                          fontSize: 18.sp,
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
    );
  }

  Widget _bodyDeliverySubtitle(String subtitle, String body) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(subtitle, style: subTitleStyle),
        Text(body, style: subTitleStyle),
      ],
    );
  }
}
