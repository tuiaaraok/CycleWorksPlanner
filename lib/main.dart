import 'package:cycle_works_planner/injectable/injectable.dart';
import 'package:cycle_works_planner/local/hive/hive_boxes.dart';
import 'package:cycle_works_planner/local/hive/model/type_delivery_model.dart';
import 'package:cycle_works_planner/local/hive/model/type_directory_model.dart';
import 'package:cycle_works_planner/local/hive/model/type_task_model.dart';
import 'package:cycle_works_planner/pages/add_an_entry_page.dart';
import 'package:cycle_works_planner/pages/delivery_page.dart';
import 'package:cycle_works_planner/pages/directory_page.dart';
import 'package:cycle_works_planner/pages/menu_page.dart';
import 'package:cycle_works_planner/pages/planning_page.dart';
import 'package:cycle_works_planner/pages/setting_page.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'widgets/widget.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  await Hive.initFlutter();
  Hive.registerAdapter(TypeDeliveryModelAdapter());
  Hive.registerAdapter(TypeDirectoryModelAdapter());
  Hive.registerAdapter(TypeTaskModelAdapter());
  await Hive.openBox("privacyLink");
  await Hive.openBox<TypeDeliveryModel>(HiveBoxes.typeDeliveryModel);
  await Hive.openBox<TypeDirectoryModel>(HiveBoxes.typeDirectoryModel);
  await Hive.openBox<TypeTaskModel>(HiveBoxes.typeTaskModel);
  runApp(const MyApp(link: ""));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.link});
  final String link;

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(402, 874),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light().materialTheme,
        home: MenuPage(),
      ),
    );
  }
}
