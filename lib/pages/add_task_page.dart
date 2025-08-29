import 'package:cycle_works_planner/data_sources/delivery_dao.dart';
import 'package:cycle_works_planner/data_sources/task_dao.dart';
import 'package:cycle_works_planner/injectable/injectable.dart';
import 'package:cycle_works_planner/local/hive/hive_boxes.dart';
import 'package:cycle_works_planner/local/hive/model/type_task_model.dart';
import 'package:cycle_works_planner/local/tables/tables.dart';
import 'package:cycle_works_planner/pages/view_delivery_page.dart';
import 'package:cycle_works_planner/widgets/btn_widget.dart';
import 'package:drift/drift.dart' as dr;
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

import '../widgets/widget.dart';

class AddTaskPage extends StatefulWidget {
  AddTaskPage({super.key, this.indexKey, this.updateTask});
  int? indexKey;
  TaskData? updateTask;
  @override
  State<AddTaskPage> createState() => _AddTaskPageState();
}

class _AddTaskPageState extends State<AddTaskPage> {
  DeliveryDao deliveryDao = DeliveryDao(getIt<AppDatabase>());
  TaskDao taskDao = TaskDao(getIt<AppDatabase>());
  MenuElem<DeliveryData> deliveryElem = MenuElem(listElements: []);
  FormFieldConfig typeConfig = FormFieldConfig(
    title: "Type*",
    controller: TextEditingController(),
  );
  MenuElem<String> typeElem = MenuElem(listElements: []);
  FormFieldConfig deliveryConfig = FormFieldConfig(
    title: "Delivery*",
    controller: TextEditingController(),
  );
  @override
  void initState() {
    super.initState();

    registration();

    typeElem.listElements =
        Hive.box<TypeTaskModel>(
          HiveBoxes.typeTaskModel,
        ).values.map((toElement) => toElement.typeTask).toSet().toList();
  }

  FormFieldConfig descriptionConfig = FormFieldConfig(
    title: "Description*",
    controller: TextEditingController(),
  );
  FormFieldConfig dateConfig = FormFieldConfig(
    title: "Date*",
    controller: TextEditingController(),
    inputFormat: [
      MaskTextInputFormatter(
        mask: '##/##/####',
        filter: {'#': RegExp(r'[0-9]')},
      ),
    ],
    icon: Icon(
      Icons.date_range,
      size: 24.w,
      color: Colors.black.withValues(alpha: 0.25),
    ),
  );
  String? validateDate(String input) {
    try {
      final date = DateFormat("dd/MM/yyyy").parseStrict(input);
      if (date.isBefore(DateTime.now())) {
        return "Date cannot be in the past";
      }
      return null;
    } catch (e) {
      return "Invalid date format (DD/MM/YYYY)";
    }
  }

  void registration() async {
    if (widget.indexKey == null) {
      deliveryElem.listElements = await deliveryDao.getDeliveryList();
      if (widget.updateTask != null) {
        deliveryConfig.controller.text = widget.updateTask!.id.toString();
        typeConfig.controller.text = widget.updateTask!.type.toString();
        dateConfig.controller.text = DateFormat(
          "dd/MM/yyyy",
        ).format(widget.updateTask!.date);
        descriptionConfig.controller.text = widget.updateTask!.description;
      }
    } else {
      deliveryConfig.controller.text = widget.indexKey.toString();
    }

    setState(() {});
  }

  bool get isValid =>
      (widget.indexKey == null
          ? deliveryConfig.controller.text.isNotEmpty
          : true) &&
      typeConfig.controller.text.isNotEmpty &&
      validateDate(dateConfig.controller.text) == null &&
      descriptionConfig.controller.text.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarTitleWidget(title: "Add a task"),
      body: CustomScrollView(
        slivers: [
          SliverList(
            delegate: SliverChildListDelegate([
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 20.h),
                  if (widget.indexKey == null) ...[
                    if (widget.updateTask == null)
                      DropMenuWidget(
                        menu: deliveryElem,
                        config: deliveryConfig,
                        itemToString: (p0) {
                          return "${p0.id}, ${p0.recipient}, ${p0.address}";
                        },
                      ),
                  ],

                  DropMenuFormFieldWidget(config: typeConfig, menu: typeElem),
                  SizedBox(height: 16.h),
                  FormWidget.textFieldForm(dateConfig),
                  SizedBox(height: 16.h),
                  FormWidget.textFieldForm(descriptionConfig),
                  SizedBox(height: 16.h),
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
                            await Hive.box<TypeTaskModel>(
                              HiveBoxes.typeTaskModel,
                            ).add(
                              TypeTaskModel(
                                typeTask: typeConfig.controller.text,
                              ),
                            );
                            if (widget.updateTask != null) {
                              taskDao.updateTask(
                                TaskData(
                                  id: widget.updateTask!.id,
                                  type: typeConfig.controller.text,
                                  date: DateFormat(
                                    "dd/MM/yyyy",
                                  ).parseStrict(dateConfig.controller.text),
                                  description:
                                      descriptionConfig.controller.text,
                                  idDelivery: widget.updateTask!.idDelivery,
                                ),
                              );
                            } else {
                              await taskDao.insertTask(
                                TaskCompanion.insert(
                                  idDelivery:
                                      widget.indexKey == null
                                          ? deliveryElem.selectedElem!.id
                                          : int.parse(
                                            deliveryConfig.controller.text,
                                          ),
                                  date: dr.Value(
                                    DateFormat(
                                      "dd/MM/yyyy",
                                    ).parseStrict(dateConfig.controller.text),
                                  ),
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
                                  "Failed to save task: ${e.toString()}",
                                ),
                              ),
                            );
                          }
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                "Please fill all required fields correctly",
                              ),
                            ),
                          );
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
