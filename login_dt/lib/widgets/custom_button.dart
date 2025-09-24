import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton(
      {super.key,
      required this.text,
      this.height,
      this.width,
      this.ontap,
      this.icon,
      this.borderColor,
      this.backgroudColor});
  final String text;
  final double? height;
  final double? width;
  final Function()? ontap;
  final IconData? icon;
  final Color? borderColor;
  final Color? backgroudColor;

  @override
  Widget build(context) {
    return InkWell(
      onTap: ontap,
      child: Container(
        height: height ?? 50,
        width: width ?? double.infinity,
        decoration: BoxDecoration(
          border: borderColor!=null? Border.all(color: borderColor!,width: 1):null,
            borderRadius: BorderRadius.circular((icon != null) ? 14 : 11),
            color: backgroudColor ??
                ((borderColor != null) ? AppColors.white : AppColors.blue)),
        child: Center(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
              Icon(icon),
              Text(
                text,
                style: TextStyle(
                    fontSize: 14,
                    color: (borderColor != null)
                        ? AppColors.black
                        : AppColors.white),
              ),
              const SizedBox(
                width: 5,
              )
                        ],
                      ),
            )),
      ),
    );
  }
}

/////////
class AppColors {
  static const Color white = Colors.white;
  static const Color blue = Colors.blue;
  static const Color black = Colors.black;
}
