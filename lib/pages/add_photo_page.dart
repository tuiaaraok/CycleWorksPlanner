import 'package:cycle_works_planner/local/tables/tables.dart';
import 'package:cycle_works_planner/pages/delivery_page.dart';
import 'package:cycle_works_planner/pages/view_delivery_page.dart';
import 'package:cycle_works_planner/widgets/btn_widget.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:drift/drift.dart' as dr;
import '../data_sources/photo_dao.dart';
import '../injectable/injectable.dart';
import '../widgets/widget.dart';

class AddPhotoPage extends StatefulWidget {
  AddPhotoPage({super.key, required this.idDelivery});
  int idDelivery;
  @override
  State<AddPhotoPage> createState() => _AddPhotoPageState();
}

class _AddPhotoPageState extends State<AddPhotoPage> {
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

  Uint8List? _image;
  PhotoDao photoDao = PhotoDao(getIt<AppDatabase>());
  Future getLostData() async {
    XFile? picker = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picker == null) return;
    List<int> imageBytes = await picker.readAsBytes();
    _image = Uint8List.fromList(imageBytes);
    setState(() {});
  }

  bool get isValid =>
      _image != null &&
      validateDate(dateConfig.controller.text) == null &&
      descriptionConfig.controller.text.isNotEmpty;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarTitleWidget(title: "Add photo"),
      body: CustomScrollView(
        slivers: [
          SliverList(
            delegate: SliverChildListDelegate([
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 20.h),
                  FormWidget.textFieldForm(dateConfig),
                  SizedBox(height: 16.h),
                  FormWidget.textFieldForm(descriptionConfig),
                  SizedBox(
                    width: 350.w,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Add photo",
                          style: AppTheme.light().textStyles.textFieldTitle,
                        ),
                        GestureDetector(
                          onTap: () {
                            getLostData();
                          },
                          child: Container(
                            width: 350.w,
                            height: 176.h,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.all(
                                Radius.circular(6.r),
                              ),
                              image:
                                  _image != null
                                      ? DecorationImage(
                                        image: MemoryImage(_image!),
                                      )
                                      : null,
                            ),
                            child:
                                _image == null
                                    ? Center(
                                      child: Image.asset(
                                        "assets/default_photo.png",
                                      ),
                                    )
                                    : SizedBox.shrink(),
                          ),
                        ),
                      ],
                    ),
                  ),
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
                          if (!isValid) return;
                          try {
                            await photoDao.insertPhoto(
                              PhotoCompanion.insert(
                                idDelivery: widget.idDelivery,
                                description: descriptionConfig.controller.text,
                                date: dr.Value(
                                  DateFormat(
                                    "dd/MM/yyyy",
                                  ).parseStrict(dateConfig.controller.text),
                                ),
                                photo: _image!,
                              ),
                            );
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
