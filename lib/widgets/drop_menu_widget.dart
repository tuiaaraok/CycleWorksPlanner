import 'dart:math' as math;
import 'package:dropdown_button2/dropdown_button2.dart';

import '../../them/them.dart';
import 'form_widget.dart';

class MenuElem<T> {
  List<T> listElements;
  T? selectedElem;
  bool isOpen;

  MenuElem({
    required this.listElements,
    this.selectedElem,
    this.isOpen = false,
  });
}

class DropMenuFormFieldWidget<T> extends StatefulWidget {
  final FormFieldConfig config;
  final MenuElem<T> menu;
  final ValueChanged<T>? onChanged;
  final String Function(T)? itemToString;

  const DropMenuFormFieldWidget({
    super.key,
    required this.config,
    required this.menu,
    this.onChanged,
    this.itemToString,
  });

  @override
  State<DropMenuFormFieldWidget<T>> createState() =>
      _DropMenuFormFieldWidgetState<T>();
}

class _DropMenuFormFieldWidgetState<T>
    extends State<DropMenuFormFieldWidget<T>> {
  @override
  Widget build(BuildContext context) {
    return _buildDropdownContent();
  }

  Widget _buildDropdownContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.config.title.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 0), // Отступ под заголовком
            child: Text(
              widget.config.title,
              style: AppTheme.light().textStyles.textFieldTitle,
              textAlign:
                  TextAlign
                      .left, // Выравнивание текста заголовка по левому краю
            ),
          ),
        TextFormField(
          focusNode: widget.config.focusNode,
          controller: widget.config.controller,
          inputFormatters: widget.config.inputFormat,

          decoration: InputDecoration(
            constraints: BoxConstraints(
              maxWidth: widget.config.width ?? 0,
              maxHeight: widget.config.hieght ?? 0,
            ),
            isDense: true,
            filled: true,
            contentPadding: EdgeInsets.zero.copyWith(left: 10.w),
            fillColor: widget.config.appTheme.colors.containerTextField,
            suffixIcon: DropdownButtonHideUnderline(
              child: DropdownButton2<T>(
                value: widget.menu.selectedElem,
                onChanged: _handleItemSelected,
                customButton: _buildDropdownToggleButton(),
                items: _buildMenuItems(),
                dropdownStyleData: _dropdownStyleData(),
                menuItemStyleData: _menuItemStyleData(),
                onMenuStateChange: (isOpen) => _toggleMenu(isOpen),
              ),
            ),
            border: widget.config.appTheme.decorations.textFieldInputBorder,
            focusedBorder:
                widget.config.appTheme.decorations.textFieldInputBorder,
            enabledBorder:
                widget.config.appTheme.decorations.textFieldInputBorder,
            hintText: widget.config.hint,
            hintStyle: widget.config.appTheme.textStyles.textFieldHint,
          ),
          style: widget.config.appTheme.textStyles.textField,
          cursorColor: widget.config.appTheme.colors.textFieldCursorColor,
          onChanged: widget.config.onChanged,
        ),
      ],
    );
  }

  Widget _buildDropdownToggleButton() {
    return Transform.rotate(
      angle: widget.menu.isOpen ? math.pi : 0,
      child: Image.asset("assets/icons/arrow-down.png", width: 20, height: 20),
    );
  }

  void _toggleMenu(bool value) => setState(() => widget.menu.isOpen = value);

  List<DropdownMenuItem<T>> _buildMenuItems() {
    return widget.menu.listElements.map((item) {
      return DropdownMenuItem<T>(
        value: item,
        child: Text(
          _getItemText(item),
          style: widget.config.appTheme.textStyles.textField.copyWith(
            color: Colors.black,
          ),
        ),
      );
    }).toList();
  }

  String _getItemText(T item) {
    if (widget.itemToString != null) {
      return widget.itemToString!(item);
    } else if (item is String) {
      return item;
    }
    return item.toString();
  }

  void _handleItemSelected(T? value) {
    if (value != null) {
      widget.menu.selectedElem = value;
      widget.config.controller.text = _getItemText(value);
      widget.onChanged?.call(value);
      setState(() {});
    }
  }

  DropdownStyleData _dropdownStyleData() {
    return DropdownStyleData(
      width: widget.config.width ?? 350,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        color: Colors.white,
      ),
      offset: const Offset(0, -8),
      elevation: 0,
    );
  }

  MenuItemStyleData _menuItemStyleData() {
    return MenuItemStyleData(padding: EdgeInsets.symmetric(horizontal: 12.w));
  }
}

class DropMenuWidget<T> extends StatefulWidget {
  final FormFieldConfig config;
  final MenuElem<T> menu;
  final ValueChanged<T>? onChanged;
  final String Function(T)? itemToString;
  final VoidCallback? onAddNew;

  const DropMenuWidget({
    super.key,
    required this.config,
    required this.menu,
    this.onChanged,
    this.itemToString,
    this.onAddNew, // Add this line
  });

  @override
  State<DropMenuWidget<T>> createState() => _DropMenuWidgetState<T>();
}

class _DropMenuWidgetState<T> extends State<DropMenuWidget<T>> {
  @override
  Widget build(BuildContext context) {
    return _dropMenu();
  }

  Widget _dropMenu() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.config.title.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 0), // Отступ под заголовком
            child: Text(
              widget.config.title,
              style: AppTheme.light().textStyles.textFieldTitle,
              textAlign:
                  TextAlign
                      .left, // Выравнивание текста заголовка по левому краю
            ),
          ),
        DropdownButtonHideUnderline(
          child: DropdownButton2<T>(
            value: widget.menu.selectedElem,
            onChanged: _handleItemSelected,
            customButton: _buildDropdownContent(),
            items: _buildMenuItems(),
            dropdownStyleData: _dropdownStyleData(),
            menuItemStyleData: _menuItemStyleData(),
            onMenuStateChange: (isOpen) => _toggleMenu(isOpen),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownContent() {
    return IgnorePointer(
      child: TextFormField(
        focusNode: widget.config.focusNode,
        controller: widget.config.controller,
        inputFormatters: widget.config.inputFormat,
        readOnly: true,
        decoration: InputDecoration(
          constraints: BoxConstraints(
            maxWidth: widget.config.width ?? 0,
            maxHeight: widget.config.hieght ?? 0,
          ),
          isDense: true,
          filled: true,
          contentPadding: EdgeInsets.zero.copyWith(left: 10.w),
          fillColor: widget.config.appTheme.colors.containerTextField,
          suffixIcon: _buildDropdownToggleButton(),
          border: widget.config.appTheme.decorations.textFieldInputBorder,
          focusedBorder:
              widget.config.appTheme.decorations.textFieldInputBorder,
          enabledBorder:
              widget.config.appTheme.decorations.textFieldInputBorder,
          hintText: widget.config.hint,
          hintStyle: widget.config.appTheme.textStyles.textFieldHint,
        ),
        style: widget.config.appTheme.textStyles.textField,
        onChanged: widget.config.onChanged,
        cursorColor: widget.config.appTheme.colors.textFieldCursorColor,
      ),
    );
  }

  Widget _buildDropdownToggleButton() {
    return Transform.rotate(
      angle: widget.menu.isOpen ? math.pi : 0,
      child: Image.asset("assets/icons/arrow-down.png", width: 20, height: 20),
    );
  }

  void _toggleMenu(bool value) => setState(() => widget.menu.isOpen = value);

  List<DropdownMenuItem<T>> _buildMenuItems() {
    final items =
        widget.menu.listElements.map((item) {
          return DropdownMenuItem<T>(
            value: item,
            child: Text(
              _getItemText(item),
              style: widget.config.appTheme.textStyles.textField.copyWith(
                color: Colors.black,
              ),
            ),
          );
        }).toList();
    if (widget.onAddNew != null) {
      items.add(
        DropdownMenuItem<T>(
          // Используем специальное значение для "Add New"
          value: null,
          child: SizedBox(
            width: 355,
            height: 50,
            child: Center(
              child: Text(
                "Add New",
                style: TextStyle(
                  color: Colors.blue,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      );
    }

    return items;
  }

  String _getItemText(T item) {
    if (widget.itemToString != null) {
      return widget.itemToString!(item);
    } else if (item is String) {
      return item;
    }
    return item.toString();
  }

  void _handleItemSelected(T? value) {
    setState(() {
      widget.menu.isOpen = false;

      if (value == null) {
        // Это нажатие на "Add New"
        if (widget.onAddNew != null) {
          widget.onAddNew!();
        }
        return;
      }

      // Это выбор обычного элемента
      widget.menu.selectedElem = value;

      widget.config.controller.text = _getItemText(value);

      widget.onChanged?.call(value);
    });
  }

  DropdownStyleData _dropdownStyleData() {
    return DropdownStyleData(
      width: widget.config.width ?? 350,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        color: Colors.white,
      ),
      offset: const Offset(0, -8),
      elevation: 0,
    );
  }

  MenuItemStyleData _menuItemStyleData() {
    return MenuItemStyleData(padding: EdgeInsets.symmetric(horizontal: 12.w));
  }
}

class DropMenuFormFieldWithCompanentsWidget<T> extends StatefulWidget {
  final FormFieldConfig config;
  final MenuElem<T> menu;
  final ValueChanged<T>? onChanged;
  final String Function(T)? itemToString;
  final String? preItem;

  const DropMenuFormFieldWithCompanentsWidget({
    super.key,
    required this.config,
    required this.menu,
    this.onChanged,
    this.itemToString,
    this.preItem = '',
  });

  @override
  State<DropMenuFormFieldWithCompanentsWidget<T>> createState() =>
      _DropMenuFormFieldWithCompanentsWidgetState<T>();
}

class _DropMenuFormFieldWithCompanentsWidgetState<T>
    extends State<DropMenuFormFieldWithCompanentsWidget<T>> {
  @override
  Widget build(BuildContext context) {
    return _buildDropdownContent();
  }

  Widget _buildDropdownContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.config.title.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 0), // Отступ под заголовком
            child: Text(
              widget.config.title,
              style: AppTheme.light().textStyles.textFieldTitle,
              textAlign:
                  TextAlign
                      .left, // Выравнивание текста заголовка по левому краю
            ),
          ),
        TextFormField(
          focusNode: widget.config.focusNode,
          controller: widget.config.controller,
          inputFormatters: widget.config.inputFormat,

          decoration: InputDecoration(
            contentPadding: EdgeInsets.only(left: 10.w),
            constraints: BoxConstraints(
              maxWidth: widget.config.width ?? 0,
              maxHeight: widget.config.hieght ?? 0,
            ),
            isDense: true,
            filled: true,

            fillColor: widget.config.appTheme.colors.containerTextField,
            suffixIcon: Padding(
              padding: EdgeInsets.only(right: 10.w),
              child: DropdownButtonHideUnderline(
                child: DropdownButton2<T>(
                  value: widget.menu.selectedElem,
                  onChanged: _handleItemSelected,
                  customButton: _buildDropdownToggleButton(),
                  items: _buildMenuItems(),
                  dropdownStyleData: _dropdownStyleData(),
                  menuItemStyleData: _menuItemStyleData(),
                  onMenuStateChange: (isOpen) => _toggleMenu(isOpen),
                ),
              ),
            ),

            border: widget.config.appTheme.decorations.textFieldInputBorder,
            enabledBorder:
                widget.config.appTheme.decorations.textFieldInputBorder,
            focusedBorder:
                widget.config.appTheme.decorations.textFieldInputBorder,

            hintText: widget.config.hint,
            hintStyle: widget.config.appTheme.textStyles.textFieldHint,
          ),
          style: widget.config.appTheme.textStyles.textField,
          onChanged: widget.config.onChanged,
          cursorColor: widget.config.appTheme.colors.textFieldCursorColor,
        ),
      ],
    );
  }

  Widget _buildDropdownToggleButton() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          widget.menu.selectedElem == null
              ? ""
              : "${widget.preItem}${_getItemText(widget.menu.selectedElem as T)}",
          style: widget.config.appTheme.textStyles.textField.copyWith(
            color: Colors.white,
          ),
        ),
        Transform.rotate(
          angle: widget.menu.isOpen ? math.pi : 0,
          child: Image.asset(
            "assets/icons/arrow-down.png",
            width: 20,
            height: 20,
          ),
        ),
      ],
    );
  }

  void _toggleMenu(bool value) => setState(() => widget.menu.isOpen = value);

  List<DropdownMenuItem<T>> _buildMenuItems() {
    return widget.menu.listElements.map((item) {
      return DropdownMenuItem<T>(
        value: item,
        child: Text(
          _getItemText(item),
          style: widget.config.appTheme.textStyles.textField.copyWith(
            color: Colors.black,
          ),
        ),
      );
    }).toList();
  }

  String _getItemText(T item) {
    if (widget.itemToString != null) {
      return widget.itemToString!(item);
    } else if (item is String) {
      return item;
    }
    return item.toString();
  }

  void _handleItemSelected(T? value) {
    if (value != null) {
      widget.menu.selectedElem = value;
      // widget.config.controller.text = _getItemText(value);
      widget.onChanged?.call(value);
      setState(() {});
    }
  }

  DropdownStyleData _dropdownStyleData() {
    return DropdownStyleData(
      width: widget.config.width ?? 350,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        color: Colors.white,
      ),
      offset: const Offset(0, -8),
      elevation: 0,
    );
  }

  MenuItemStyleData _menuItemStyleData() {
    return MenuItemStyleData(padding: EdgeInsets.symmetric(horizontal: 12.w));
  }
}

// ignore: must_be_immutable
class DropMenuDefaultWidget<T> extends StatefulWidget {
  DropMenuDefaultWidget({
    super.key,
    required this.menu,
    this.onChanged,
    required this.appTheme,
  });
  MenuElem<T> menu;
  final ValueChanged<T?>? onChanged; // Changed from ValueChanged<T>?
  AppTheme appTheme;
  @override
  State<DropMenuDefaultWidget<T>> createState() =>
      _DropMenuDefaultWidgetState<T>();
}

class _DropMenuDefaultWidgetState<T> extends State<DropMenuDefaultWidget<T>> {
  @override
  Widget build(BuildContext context) {
    return DropdownButtonHideUnderline(
      child: DropdownButton2<T>(
        onChanged: widget.onChanged,
        onMenuStateChange: (isOpen) {
          setState(() {
            widget.menu.isOpen = isOpen;
          });
        },
        customButton: Row(
          children: [
            Text(
              widget.menu.selectedElem.toString(),
              style: widget.appTheme.textStyles.textField.copyWith(
                color: Color(0xFF3B4CFF),
              ),
            ),
            Transform.rotate(
              angle: widget.menu.isOpen ? math.pi : 0,
              child: Image.asset(
                "assets/icons/arrow-down.png",
                width: 20,
                height: 20,
              ),
            ),
          ],
        ),
        items:
            widget.menu.listElements.map((item) {
              return DropdownMenuItem(
                value: item,
                child: SizedBox(
                  width: 355.w,
                  height: 50.h,
                  child: Center(
                    child: Text(
                      item as String,
                      style: TextStyle(color: Colors.black, fontSize: 16.sp),
                    ),
                  ),
                ),
              );
            }).toList(),
        dropdownStyleData: DropdownStyleData(
          width: 300.w,
          maxHeight: 300.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: Colors.white,
          ),
          offset: Offset(-60.w, 0),
        ),
        menuItemStyleData: MenuItemStyleData(
          customHeights: List.filled(widget.menu.listElements.length, 50.h),
          padding: EdgeInsets.only(top: 5.h, left: 10.w, right: 10.w),
        ),
      ),
    );
  }
}

String getCurrencyName(String currencySymbol) {
  switch (currencySymbol) {
    case "\$":
      return "Dollar";
    case "€":
      return "Euro";
    case "¥":
      return "Yen";
    case "£":
      return "Pound Sterling";
    case "A\$":
      return "Australian Dollar";
    case "C\$":
      return "Canadian Dollar";
    case "CHF":
      return "Swiss Franc";
    case "¥/CNY":
      return "Chinese Yuan Renminbi";
    case "HK\$":
      return "Hong Kong Dollar";
    case "NZ\$":
      return "New Zealand Dollar";
    case "SEK":
      return "Swedish Krona";
    case "₩":
      return "South Korean Won";
    case "S\$":
      return "Singapore Dollar";
    case "NOK":
      return "Norwegian Krone";
    case "Mex\$":
      return "Mexican Peso";
    case "₹":
      return "Indian Rupee";
    case "₽":
      return "Russian Ruble";
    case "R":
      return "South African Rand";
    case "R\$":
      return "Brazilian Real";
    case "DKK":
      return "Danish Krone";
    case "zł":
      return "Polish Zloty";
    case "₺":
      return "Turkish Lira";
    case "฿":
      return "Thai Baht";
    case "Rp":
      return "Indonesian Rupiah";
    case "Kč":
      return "Czech Koruna";
    case "Ft":
      return "Hungarian Forint";
    case "CLP\$":
      return "Chilean Peso";
    case "₪":
      return "Israeli New Shekel";
    case "﷼":
      return "Saudi Riyal";
    case "₱":
      return "Philippine Peso";
    default:
      return "Dollar"; // По умолчанию
  }
}

String getCurrencySymbol(String currencyName) {
  switch (currencyName) {
    case "Dollar":
      return "\$";
    case "Euro":
      return "€";
    case "Yen":
      return "¥";
    case "Pound Sterling":
      return "£";
    case "Australian Dollar":
      return "A\$";
    case "Canadian Dollar":
      return "C\$";
    case "Swiss Franc":
      return "CHF";
    case "Chinese Yuan Renminbi":
      return "¥";
    case "Hong Kong Dollar":
      return "HK\$";
    case "New Zealand Dollar":
      return "NZ\$";
    case "Swedish Krona":
      return "SEK";
    case "South Korean Won":
      return "₩";
    case "Singapore Dollar":
      return "S\$";
    case "Norwegian Krone":
      return "NOK";
    case "Mexican Peso":
      return "Mex\$";
    case "Indian Rupee":
      return "₹";
    case "Russian Ruble":
      return "₽";
    case "South African Rand":
      return "R";
    case "Brazilian Real":
      return "R\$";
    case "Danish Krone":
      return "DKK";
    case "Polish Zloty":
      return "zł";
    case "Turkish Lira":
      return "₺";
    case "Thai Baht":
      return "฿";
    case "Indonesian Rupiah":
      return "Rp";
    case "Czech Koruna":
      return "Kč";
    case "Hungarian Forint":
      return "Ft";
    case "Chilean Peso":
      return "CLP\$";
    case "Israeli New Shekel":
      return "₪";
    case "Saudi Riyal":
      return "﷼";
    case "Philippine Peso":
      return "₱";
    default:
      return "\$"; // По умолчанию возвращаем доллар
  }
}
