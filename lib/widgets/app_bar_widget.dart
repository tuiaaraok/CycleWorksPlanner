import 'widget.dart';

// ignore: must_be_immutable
class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  AppBarWidget({super.key, required this.title, this.onTap});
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
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(left: 32.w),
                  child: Text(
                    title,
                    textAlign: TextAlign.center,
                    style: appTheme.textStyles.appBar,
                  ),
                ),
              ),
              GestureDetector(
                onTap: onTap,
                child: Icon(
                  Icons.menu,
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
  Size get preferredSize => Size(double.infinity, 69.h);
}
