import 'package:flutter/services.dart';

import '../../them/them.dart';

class FormWidget {
  static final double _standardHeight = 39;
  static final double _descriptionHeight = 156;

  static Widget textFieldForm(FormFieldConfig config) =>
      _buildTextFieldWrapper(config: config, child: _buildTextField(config));
  static Widget textFieldFormDescription(FormFieldConfig config) =>
      _buildTextFieldWrapper(
        config: config,
        child: _buildDescriptionTextField(config),
      );

  // static Widget textFieldIcon(FormFieldConfig config) => _buildTextFieldWrapper(
  //   config: config,
  //   child: Row(
  //     children: [
  //       Expanded(child: _buildTextField(config)),
  //       SizedBox(width: 10.31.w),
  //       config.icon,
  //     ],
  //   ),
  // );
  static Widget textFieldSearchIcon(FormFieldConfig config) =>
      _buildTextSearchFieldWrapper(config: config);

  static Widget _buildDescriptionTextField(FormFieldConfig config) => Column(
    crossAxisAlignment:
        CrossAxisAlignment.start, // Выравнивание всей колонки по левому краю
    children: [
      SizedBox(
        height: _descriptionHeight,
        width: config.width ?? 350,

        child: TextFormField(
          textAlign: TextAlign.left, // Выравнивание текста по левому краю
          textAlignVertical:
              TextAlignVertical.top, // Выравнивание по верхнему краю
          focusNode: config.focusNode,
          keyboardType: config.keyboardType,
          controller: config.controller,
          inputFormatters: config.inputFormat,
          maxLines: null,
          minLines: null,
          expands: true,
          decoration: InputDecoration(
            contentPadding: EdgeInsets.all(12),
            isDense: true,
            filled: true,
            fillColor: config.appTheme.colors.containerTextField,
            suffixIcon: config.icon,

            suffixStyle: config.appTheme.textStyles.textFieldHint,
            border: config.appTheme.decorations.textFieldInputBorder,
            enabledBorder: config.appTheme.decorations.textFieldInputBorder,
            focusedBorder: config.appTheme.decorations.textFieldInputBorder,
            hintText: config.hint,
            hintStyle: config.appTheme.textStyles.textFieldHint,
            alignLabelWithHint: true,
          ),
          style: config.appTheme.textStyles.textField,
          onChanged: config.onChanged,
          cursorColor: config.appTheme.colors.textFieldCursorColor,
        ),
      ),
    ],
  );

  static Widget _buildTextFieldWrapper({
    required FormFieldConfig config,
    required Widget child,
  }) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      if (config.title.isNotEmpty)
        Padding(
          padding: const EdgeInsets.only(bottom: 0), // Отступ под заголовком
          child: Text(
            config.title,
            style: AppTheme.light().textStyles.textFieldTitle,
            textAlign:
                TextAlign.left, // Выравнивание текста заголовка по левому краю
          ),
        ),
      child,
    ],
  );
  static Widget _buildTextSearchFieldWrapper({
    required FormFieldConfig config,
  }) => TextFormField(
    focusNode: config.focusNode,
    controller: config.controller,
    inputFormatters: config.inputFormat,
    keyboardType: config.keyboardType,
    decoration: InputDecoration(
      contentPadding: EdgeInsets.symmetric(vertical: 10.h).copyWith(left: 10.w),
      suffixIconConstraints: BoxConstraints(
        maxWidth: config.width ?? 0,
        maxHeight: config.hieght ?? 0,
      ),
      constraints: BoxConstraints(
        maxWidth: config.width ?? 0,
        maxHeight: config.hieght ?? 0,
      ),
      isDense: true,
      filled: true,
      fillColor: config.appTheme.colors.containerTextFieldSearch,

      suffixIcon: Padding(
        padding: const EdgeInsets.only(right: 10),
        child: config.icon,
      ),
      border: config.appTheme.decorations.textFieldInputBorder,
      enabledBorder: InputBorder.none,
      focusedBorder: InputBorder.none,

      hintText: config.hint,
      hintStyle: config.appTheme.textStyles.textFieldHint,
    ),
    style: config.appTheme.textStyles.textField,
    onChanged: config.onChanged,
    cursorColor: config.appTheme.colors.textFieldCursorColor,
  );

  static Widget _buildTextField(FormFieldConfig config) => TextFormField(
    focusNode: config.focusNode,
    controller: config.controller,
    inputFormatters: config.inputFormat,
    keyboardType: config.keyboardType,
    decoration: InputDecoration(
      contentPadding: EdgeInsets.symmetric(vertical: 15.h).copyWith(left: 10.w),
      suffixIconConstraints: BoxConstraints(
        maxWidth: config.width ?? 0,
        maxHeight: config.hieght ?? 0,
      ),
      constraints: BoxConstraints(
        maxWidth: config.width ?? 0,
        maxHeight: config.hieght ?? 0,
      ),
      isDense: true,
      filled: true,
      fillColor: config.appTheme.colors.containerTextField,

      suffixIcon: Padding(
        padding: const EdgeInsets.only(right: 10),
        child: config.icon,
      ),
      border: config.appTheme.decorations.textFieldInputBorder,
      enabledBorder: config.appTheme.decorations.textFieldInputBorder,
      focusedBorder: config.appTheme.decorations.textFieldInputBorder,

      hintText: config.hint,
      hintStyle: config.appTheme.textStyles.textFieldHint,
    ),
    style: config.appTheme.textStyles.textField,
    onChanged: config.onChanged,
    cursorColor: config.appTheme.colors.textFieldCursorColor,
  );
}

class FormFieldConfig {
  final String title;
  final TextEditingController controller;
  Widget? icon;
  final String? hint;

  final double? width;
  final double? hieght;
  final FocusNode? focusNode;
  final TextInputType keyboardType;
  final void Function(String)? onChanged;
  final List<TextInputFormatter>? inputFormat;
  final AppTheme appTheme = AppTheme.light();
  FormFieldConfig({
    required this.title,
    required this.controller,
    this.width = 350,
    this.hieght = 49,
    this.icon,
    this.hint,

    this.focusNode,
    this.keyboardType = TextInputType.text,
    this.onChanged,
    this.inputFormat,
  });

  FormFieldConfig copyWith({
    String? title,
    TextEditingController? controller,
    Widget? icon,
    double? width,
    String? hint,
    String? suffixText,
    FocusNode? focusNode,
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormat,
    void Function(String)? onChanged,
    AppTheme? appTheme,
  }) {
    return FormFieldConfig(
      title: title ?? this.title,
      controller: controller ?? this.controller,
      width: width ?? this.width,
      icon: icon ?? this.icon,
      hint: hint ?? this.hint,
      focusNode: focusNode ?? this.focusNode,
      keyboardType: keyboardType ?? this.keyboardType,
      onChanged: onChanged ?? this.onChanged,
      inputFormat: inputFormat ?? this.inputFormat,

      // appTheme: appTheme ?? this.appTheme,
    );
  }
}
