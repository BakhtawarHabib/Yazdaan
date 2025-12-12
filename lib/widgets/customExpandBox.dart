import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yazdaan/constants/app_colors.dart';
import 'package:yazdaan/constants/text_helper.dart';

class ExpandBox extends StatefulWidget {
  final List<String> list;
  final String selectedValue;
  final String hintText;
  final Function(String) onSelected;

  const ExpandBox({
    super.key,
    required this.list,
    required this.selectedValue,
    required this.hintText,
    required this.onSelected,
  });

  @override
  State<ExpandBox> createState() => _ExpandBoxState();
}

class _ExpandBoxState extends State<ExpandBox> {
  bool _isExpanded = false;

  void _handleTap(String item) {
    widget.onSelected(item);
    setState(() {
      _isExpanded = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          width: 1.5,
          color:
              Theme.of(context).brightness == Brightness.dark
                  ? AppColors.black2A2A2A
                  : AppColors.greyCCCCCC,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: ExpansionTile(
          key: Key(widget.selectedValue), // to force rebuild when value changes
          initiallyExpanded: _isExpanded,
          onExpansionChanged: (expanded) {
            setState(() {
              _isExpanded = expanded;
            });
          },
          shape: InputBorder.none,
          iconColor:
              Theme.of(context).brightness == Brightness.dark
                  ? AppColors.whiteFFFFFF
                  : AppColors.grey707070,
          title: customText(
            text:
                widget.selectedValue.isEmpty
                    ? widget.hintText
                    : widget.selectedValue,
            color:
                widget.selectedValue.isEmpty
                    ? Theme.of(context).brightness == Brightness.dark
                        ? AppColors.grey909090
                        : AppColors.grey707070
                    : Theme.of(context).brightness == Brightness.dark
                    ? AppColors.whiteFFFFFF
                    : AppColors.black18171A,
            fontSize: 15.sp,
          ),
          backgroundColor:
              Theme.of(context).brightness == Brightness.dark
                  ? AppColors.black18171A
                  : AppColors.whiteF1F2EC,
          collapsedBackgroundColor:
              Theme.of(context).brightness == Brightness.dark
                  ? AppColors.black18171A
                  : AppColors.whiteF1F2EC,
          children:
              widget.list.map((item) {
                return ListTile(
                  title: customText(text: item),
                  onTap: () => _handleTap(item),
                );
              }).toList(),
        ),
      ),
    );
  }
}
