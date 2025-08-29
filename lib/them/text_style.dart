import 'them.dart'; // или напрямую my_color.dart, если нужны цвета
// color_styles.dart

abstract class TextStyles {
  TextStyle get textField;
  TextStyle get textFieldHint;
  TextStyle get textFieldTitle;
  TextStyle get information;
  TextStyle get appBar;
  TextStyle get mainCard;
  TextStyle get newInformationCard;
  TextStyle get createBtn;
}

class AppTextStyles implements TextStyles {
  final ModeColor colors;

  AppTextStyles(this.colors);

  @override
  TextStyle get textField => GoogleFonts.inter(
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
    color: colors.textFieldColor,
  );
  @override
  TextStyle get textFieldHint => GoogleFonts.inter(
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
    color: colors.hintColor,
  );
  // @override
  // TextStyle get textFieldLabel => GoogleFonts.inter(
  //   fontSize: 16.sp,
  //   fontWeight: FontWeight.w400,
  //   color: colors.labelColor,
  // );
  @override
  TextStyle get textFieldTitle => TextStyle(
    fontSize: 18.sp,
    fontWeight: FontWeight.w500,
    color: colors.textFieldTitleColor,
  );
  @override
  TextStyle get information => GoogleFonts.poppins(
    fontSize: 24.sp,
    fontWeight: FontWeight.w600,
    color: colors.textInformationColor,
  );
  @override
  TextStyle get appBar => TextStyle(
    fontSize: 24.sp,
    fontWeight: FontWeight.w600,
    color: colors.textAppBarColor,
  );
  @override
  TextStyle get mainCard => TextStyle(
    fontSize: 20.sp,
    fontWeight: FontWeight.w600,
    color: colors.textMainCardColor,
  );
  @override
  TextStyle get newInformationCard => GoogleFonts.roboto(
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
    color: colors.textNewInformationColor,
  );
  @override
  TextStyle get createBtn => TextStyle(
    fontSize: 20.sp,
    fontWeight: FontWeight.w500,
    color: colors.textCreateBtnColor,
  );
}

// decorations.dart
