import 'package:cycle_works_planner/data_sources/task_dao.dart';
import 'package:cycle_works_planner/local/tables/tables.dart';
import 'package:cycle_works_planner/pages/add_task_page.dart';
import 'package:cycle_works_planner/pages/delivery_page.dart';
import 'package:intl/intl.dart';

import '../injectable/injectable.dart';
import '../widgets/widget.dart';

class PlanningPage extends StatefulWidget {
  PlanningPage({super.key, this.deliveryData});
  DeliveryData? deliveryData;
  @override
  State<PlanningPage> createState() => _PlanningPageState();
}

class _PlanningPageState extends State<PlanningPage> {
  TaskDao taskDao = TaskDao(getIt<AppDatabase>());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(title: "Planning"),
      body: SizedBox(
        width: double.infinity,
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 14.h),
              BtnCreateInfo(
                title: '+Add a task',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder:
                          (BuildContext context) =>
                              AddTaskPage(indexKey: widget.deliveryData?.id),
                    ),
                  );
                },
              ),
              SizedBox(height: 14.h),
              StreamBuilder(
                stream:
                    widget.deliveryData != null
                        ? taskDao.getTaskListByDelivery(widget.deliveryData!.id)
                        : taskDao.getTaskList(),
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
                              .map((toElement) => _widgetPhotoElem(toElement))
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

  Widget _widgetPhotoElem(TaskData data) {
    return Container(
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
        children: [
          Text(
            "Task: delivery ${data.idDelivery}",
            style: TextStyle(fontSize: 19.sp, fontWeight: FontWeight.w600),
          ),
          Text(
            "Date: ${DateFormat("dd/MM/yyyy").format(data.date)}",
            style: TextStyle(
              fontSize: 18.sp,
              color: Color(0xFF555555),
              fontWeight: FontWeight.w400,
            ),
          ),
          Text(
            "Description: ${data.description}",
            style: TextStyle(
              fontSize: 18.sp,
              color: Color(0xFF555555),
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 18.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AddTaskPage(updateTask: data),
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
                  taskDao.deleteTask(data);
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
                      "Delete",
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
    );
  }
}
