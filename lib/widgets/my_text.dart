import 'package:flutter/material.dart';

class MyText extends StatelessWidget {
  final String text;
  final double size;
  final Color colorText;
  final Color colorCard;
  final bool isCard;
  final bool useTheme;
  final int maxLine;
  final double evaltion;
  final TextOverflow? overflow;
  final bool isEtc;
  final TextStyle? textStyle;
  final FontWeight fontWeight;
  const MyText({
    super.key,
    required this.text,
    this.maxLine = 1,
    this.size = 20,
    this.colorText = Colors.black,
    this.colorCard = Colors.blueGrey,
    this.isCard = false,
    this.evaltion = 10,
    this.fontWeight = FontWeight.normal,
    this.textStyle,
    this.useTheme = false,
    this.overflow,
    this.isEtc = false,
  });

  Text myText() => Text(
        text,
        maxLines: maxLine,
        style: useTheme
            ? textStyle
            : TextStyle(
                fontSize: size,
                fontWeight: fontWeight,
                color: colorText,
                overflow: isEtc ? TextOverflow.ellipsis : null),
      );

  @override
  Widget build(BuildContext context) {
    return isCard
        ? Card(
            color: colorCard,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: myText(),
              ),
            ))
        : myText();
  }
}
