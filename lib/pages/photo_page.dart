import 'package:cycle_works_planner/data_sources/photo_dao.dart';
import 'package:cycle_works_planner/injectable/injectable.dart';
import 'package:cycle_works_planner/local/tables/tables.dart';
import 'package:cycle_works_planner/pages/add_photo_page.dart';
import 'package:cycle_works_planner/pages/delivery_page.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:photo_view/photo_view.dart';

import '../widgets/widget.dart';

class PhotoPage extends StatefulWidget {
  PhotoPage({super.key, required this.delivery});
  DeliveryData delivery;
  @override
  State<PhotoPage> createState() => _PhotoPageState();
}

class _PhotoPageState extends State<PhotoPage> {
  PhotoDao photoDao = PhotoDao(getIt<AppDatabase>());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(title: "Photo"),
      body: SizedBox(
        width: double.infinity,
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 14.h),
              BtnCreateInfo(
                title: '+Add Photo',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder:
                          (BuildContext context) =>
                              AddPhotoPage(idDelivery: widget.delivery.id),
                    ),
                  );
                },
              ),
              SizedBox(height: 14.h),
              StreamBuilder(
                stream: photoDao.getPhotoDeliverylList(widget.delivery.id),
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
                                (toElement) => _widgetPhotoElem(
                                  toElement,
                                  widget.delivery.parcelType,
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

  Widget _widgetPhotoElem(PhotoData data, String type) {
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
            "Photo: $type ${DateFormat("dd/MM/yyyy").format(data.date)}",
            style: TextStyle(fontSize: 19.sp, fontWeight: FontWeight.w600),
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
                      builder:
                          (context) => PhotoViewScreen(imageData: data.photo),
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
                      "View",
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
                  photoDao.deletePhoto(data);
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

class ImageViewerScreen extends StatelessWidget {
  final Uint8List imageData;

  const ImageViewerScreen({super.key, required this.imageData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(title: 'View Photo'),
      body: Center(child: InteractiveViewer(child: Image.memory(imageData))),
    );
  }
}

class PhotoViewScreen extends StatelessWidget {
  final Uint8List imageData;

  const PhotoViewScreen({super.key, required this.imageData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(title: 'View Photo'),
      body: PhotoView(
        imageProvider: MemoryImage(imageData),
        minScale: PhotoViewComputedScale.contained,
        maxScale: PhotoViewComputedScale.covered * 2,
        initialScale: PhotoViewComputedScale.contained,
        heroAttributes: const PhotoViewHeroAttributes(tag: "photo"),
      ),
    );
  }
}
