import 'package:cycle_works_planner/data_sources/directory_dao.dart';
import 'package:cycle_works_planner/injectable/injectable.dart';
import 'package:cycle_works_planner/local/hive/hive_boxes.dart';
import 'package:cycle_works_planner/local/hive/model/type_directory_model.dart';
import 'package:cycle_works_planner/local/tables/tables.dart';
import 'package:cycle_works_planner/pages/view_delivery_page.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../widgets/widget.dart';

class AddAnEntryPage extends StatefulWidget {
  AddAnEntryPage({super.key, this.directoryData});
  DirectoryData? directoryData;
  @override
  State<AddAnEntryPage> createState() => _AddAnEntryPageState();
}

class _AddAnEntryPageState extends State<AddAnEntryPage> {
  DirectoryDao directoryDao = DirectoryDao(getIt<AppDatabase>());
  FormFieldConfig typeConfig = FormFieldConfig(
    title: "Type*",
    controller: TextEditingController(),
  );
  MenuElem typeElem = MenuElem(listElements: []);
  FormFieldConfig nameConfig = FormFieldConfig(
    title: "Name*",
    controller: TextEditingController(),
  );
  FormFieldConfig descriptionConfig = FormFieldConfig(
    title: "Description",
    controller: TextEditingController(),
  );
  bool get isValid =>
      typeConfig.controller.text.isNotEmpty &&
      nameConfig.controller.text.isNotEmpty;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    typeElem.listElements =
        Hive.box<TypeDirectoryModel>(
          HiveBoxes.typeDirectoryModel,
        ).values.map((toElement) => toElement.typeDirectory).toSet().toList();
    if (widget.directoryData != null) {
      typeConfig.controller.text = widget.directoryData!.type;
      nameConfig.controller.text = widget.directoryData!.name;
      descriptionConfig.controller.text = widget.directoryData!.description;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarTitleWidget(title: "Add an entry"),
      body: CustomScrollView(
        slivers: [
          SliverList(
            delegate: SliverChildListDelegate([
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 20.h),
                  FormWidget.textFieldForm(nameConfig),
                  SizedBox(height: 16.h),
                  DropMenuFormFieldWithCompanentsWidget(
                    config: typeConfig,
                    menu: typeElem,
                  ),
                  SizedBox(height: 16.h),
                  FormWidget.textFieldFormDescription(descriptionConfig),
                ],
              ),
            ]),
          ),

          SliverFillRemaining(
            hasScrollBody: false,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                width: 350.w,
                height: 49.h,
                margin: EdgeInsets.only(
                  bottom: MediaQuery.paddingOf(context).bottom,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 155.6.w,
                        height: 49.h,
                        decoration: BoxDecoration(
                          color: Color(0xFF969696),
                          borderRadius: BorderRadius.all(Radius.circular(6.r)),
                        ),
                        child: Center(
                          child: Text(
                            "Cancel",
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
                      onTap: () async {
                        if (isValid) {
                          try {
                            await Hive.box<TypeDirectoryModel>(
                              HiveBoxes.typeDirectoryModel,
                            ).add(
                              TypeDirectoryModel(
                                typeDirectory: typeConfig.controller.text,
                              ),
                            );
                            if (widget.directoryData != null) {
                              await directoryDao.updateDirectory(
                                DirectoryData(
                                  id: widget.directoryData!.id,
                                  name: nameConfig.controller.text,
                                  type: typeConfig.controller.text,
                                  description:
                                      descriptionConfig.controller.text,
                                ),
                              );
                            } else {
                              await directoryDao.insertDirectory(
                                DirectoryCompanion.insert(
                                  name: nameConfig.controller.text,
                                  type: typeConfig.controller.text,
                                  description:
                                      descriptionConfig.controller.text,
                                ),
                              );
                            }
                            Navigator.pop(context);
                          } catch (e) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Failed to save: ${e.toString()}',
                                ),
                              ),
                            );
                          }
                        }
                      },
                      child: Container(
                        width: 155.6.w,
                        height: 49.h,
                        decoration: BoxDecoration(
                          color: Color(0xFF4430A1),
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
              ),
            ),
          ),
        ],
      ),
    );
  }
}
