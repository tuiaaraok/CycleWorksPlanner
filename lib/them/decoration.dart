import 'them.dart';

abstract class Decorations {
  BoxDecoration get textFieldDecoration;
  BoxDecoration createBtnDecoration(bool isValid);
  BoxDecoration get mainBtnDecoration;
  BoxDecoration get newInformationColorDecoration;
}

// decorations.dart
class AppDecorations {
  final ModeColor colors;

  AppDecorations(this.colors);

  InputBorder? get textFieldInputBorder => OutlineInputBorder(
    borderRadius: BorderRadius.all(Radius.circular(6.r)),
    borderSide: BorderSide(color: colors.containerBorderColor),
  );
  BoxDecoration createBtnDecoration(bool isValid) => BoxDecoration(
    borderRadius: BorderRadius.all(Radius.circular(6.r)),
    boxShadow: [
      BoxShadow(
        offset: Offset(1.w, 2.h),
        blurRadius: 0.r,
        color: colors.containerBorderColorMain,
      ),
    ],
    border: Border.all(color: colors.containerBorderColorMain, width: 2.w),
    color: isValid ? colors.containerCreateColor : colors.containerCreateColor,
  );

  BoxDecoration get mainBtnDecoration => BoxDecoration(
    borderRadius: BorderRadius.all(Radius.circular(16.r)),
    boxShadow: [
      BoxShadow(
        offset: Offset(0, 4.h),
        blurRadius: 4.r,
        color: Colors.black.withValues(alpha: 0.25),
      ),
    ],
    // border: Border.all(color: colors.containerBorderColor, width: 2.w),
    color: colors.containerMainColor,
  );

  BoxDecoration get newInformationColorDecoration => BoxDecoration(
    borderRadius: BorderRadius.all(Radius.circular(16.r)),
    boxShadow: [
      BoxShadow(
        offset: Offset(0, 0),
        blurRadius: 4.r,
        color: Colors.black.withValues(alpha: 0.25),
      ),
    ],
    // border: Border.all(color: containerBorderColor, width: 2.w),
    color: colors.containerNewInformationColor,
  );
}
