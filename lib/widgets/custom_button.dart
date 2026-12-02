import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kim_mobprog/widgets/custom_text.dart';
import 'package:material_ui/material_ui.dart';

class CustomButton extends StatefulWidget {
  const CustomButton({super.key,
  this.buttonType = 'outlined',
  required this.buttonName,
  this.fontColor = Colors.black,
  this.outlineColor = Colors.black,
  required this.onPressed,
  });

  final String buttonType, buttonName;
  final Color fontColor, outlineColor;
  final  Function() onPressed;

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  @override
  Widget build(BuildContext context) {
    widget.buttonType == widget.buttonType.toLowerCase();
    if (widget.buttonType == 'outlined') {
      return OutlinedButton(
        onPressed: widget.onPressed,
        style: OutlinedButton.styleFrom(
          padding: EdgeInsets.symmetric(
            vertical: ScreenUtil().setHeight(10),
            horizontal: ScreenUtil().setWidth(30),
          ),
          shape:RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          side: BorderSide(color: widget.outlineColor),
        ),
        child: CustomText(
          text: widget.buttonName,
          fontSize: ScreenUtil().setSp(12),
          color: widget.fontColor,
        ),
      );

      }else {
      return ElevatedButton(
        onPressed: widget.onPressed,
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(
            vertical: ScreenUtil().setHeight(30),
            horizontal: ScreenUtil().setWidth(10),
          ),
          shape:RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: CustomText(
          text: widget.buttonName,
          fontSize: ScreenUtil().setSp(12),
          color: widget.fontColor,
        ),
      );

      }     
  }
}