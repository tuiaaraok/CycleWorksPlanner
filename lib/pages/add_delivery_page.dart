import 'package:cycle_works_planner/data_sources/delivery_dao.dart';
import 'package:cycle_works_planner/injectable/injectable.dart';
import 'package:cycle_works_planner/local/hive/hive_boxes.dart';
import 'package:cycle_works_planner/local/hive/model/type_delivery_model.dart';
import 'package:cycle_works_planner/local/tables/tables.dart';
import 'package:cycle_works_planner/pages/view_delivery_page.dart';
import 'package:drift/drift.dart' as dr;
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

import '../widgets/widget.dart';

class AddDeliveryPage extends StatefulWidget {
  AddDeliveryPage({super.key, this.deliveryData});
  DeliveryData? deliveryData;
  @override
  State<AddDeliveryPage> createState() => _AddDeliveryPageState();
}

class _AddDeliveryPageState extends State<AddDeliveryPage> {
  DeliveryDao deliveryDao = DeliveryDao(getIt<AppDatabase>());
  FormFieldConfig parcelTypeConfig = FormFieldConfig(
    title: "Parcel type*",
    controller: TextEditingController(),
  );
  MenuElem parcelTypeElem = MenuElem(listElements: []);
  MenuElem urgencyElem = MenuElem(listElements: ["High", "Medium", "Low"]);
  FormFieldConfig urgencyConfig = FormFieldConfig(
    title: "Urgency*",
    controller: TextEditingController(),
  );
  FormFieldConfig recipientConfig = FormFieldConfig(
    title: "Recipient*",
    controller: TextEditingController(),
  );
  FormFieldConfig addressConfig = FormFieldConfig(
    title: "Address*",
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
  FormFieldConfig noteConfig = FormFieldConfig(
    title: "Note",
    controller: TextEditingController(),
  );
  @override
  void initState() {
    super.initState();
    parcelTypeElem.listElements =
        Hive.box<TypeDeliveryModel>(
          HiveBoxes.typeDeliveryModel,
        ).values.toSet().toList();
    if (widget.deliveryData != null) {
      parcelTypeConfig.controller.text = widget.deliveryData!.parcelType;
      urgencyConfig.controller.text = widget.deliveryData!.urgency;
      recipientConfig.controller.text = widget.deliveryData!.recipient;
      addressConfig.controller.text = widget.deliveryData!.address;
      dateConfig.controller.text = DateFormat(
        "dd/MM/yyyy",
      ).format(widget.deliveryData!.date);
      noteConfig.controller.text = widget.deliveryData?.notes ?? "";
    }
  }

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

  bool get isValid {
    return parcelTypeConfig.controller.text.isNotEmpty &&
        urgencyConfig.controller.text.isNotEmpty &&
        recipientConfig.controller.text.isNotEmpty &&
        addressConfig.controller.text.isNotEmpty &&
        validateDate(dateConfig.controller.text) == null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarTitleWidget(title: "Add Delivery"),
      body: CustomScrollView(
        slivers: [
          SliverList(
            delegate: SliverChildListDelegate([
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 20.h),
                  DropMenuFormFieldWidget(
                    config: parcelTypeConfig,
                    menu: parcelTypeElem,
                  ),
                  SizedBox(height: 16.h),
                  DropMenuWidget(config: urgencyConfig, menu: urgencyElem),
                  SizedBox(height: 16.h),
                  FormWidget.textFieldForm(recipientConfig),
                  SizedBox(height: 16.h),
                  FormWidget.textFieldForm(addressConfig),
                  SizedBox(height: 16.h),
                  FormWidget.textFieldForm(dateConfig),
                  SizedBox(height: 16.h),
                  FormWidget.textFieldFormDescription(noteConfig),
                ],
              ),
            ]),
          ),
          SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: SizedBox(
                width: 350.w,
                child: Center(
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
                            borderRadius: BorderRadius.all(
                              Radius.circular(6.r),
                            ),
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
                              await Hive.box<TypeDeliveryModel>(
                                HiveBoxes.typeDeliveryModel,
                              ).add(
                                TypeDeliveryModel(
                                  typeDelivery:
                                      parcelTypeConfig.controller.text,
                                ),
                              );
                              if (widget.deliveryData != null) {
                                deliveryDao.updateDelivery(
                                  DeliveryData(
                                    id: widget.deliveryData!.id,
                                    parcelType:
                                        parcelTypeConfig.controller.text,
                                    urgency: urgencyConfig.controller.text,
                                    recipient: recipientConfig.controller.text,
                                    address: addressConfig.controller.text,
                                    date: DateFormat(
                                      "dd/MM/yyyy",
                                    ).parseStrict(dateConfig.controller.text),

                                    notes: noteConfig.controller.text,
                                  ),
                                );
                              } else {
                                await deliveryDao.insertDelivery(
                                  DeliveryCompanion.insert(
                                    parcelType:
                                        parcelTypeConfig.controller.text,
                                    urgency: urgencyConfig.controller.text,
                                    recipient: recipientConfig.controller.text,
                                    address: addressConfig.controller.text,
                                    date: dr.Value(
                                      DateFormat(
                                        "dd/MM/yyyy",
                                      ).parseStrict(dateConfig.controller.text),
                                    ),
                                    notes: noteConfig.controller.text,
                                  ),
                                );
                              }

                              Navigator.pop(context);
                            } catch (e) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    "Failed to save delivery: ${e.toString()}",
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
                            borderRadius: BorderRadius.all(
                              Radius.circular(6.r),
                            ),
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
          ),
        ],
      ),
    );
  }
}
