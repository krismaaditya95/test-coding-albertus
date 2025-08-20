import 'package:flutter/material.dart';
import 'package:test_coding_albertus/config/themes/app_themes.dart';

class AlbertusButton extends StatelessWidget {
  final String? buttonText;
  final bool boldText;
  final Color buttonColor;
  final Color buttonTextColor;
  final Function() onPressed;

  const AlbertusButton({
    super.key,
    this.buttonText,
    this.boldText = false,
    this.buttonColor = AppThemes.cBlue,
    this.buttonTextColor = AppThemes.whiteFFFCFB,
    required this.onPressed
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(

        style: OutlinedButton.styleFrom(
            foregroundColor: buttonTextColor,
            backgroundColor: buttonColor,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4)
            ),
            alignment: Alignment.center,
            side: BorderSide(color: Colors.transparent)
        ),
        onPressed: onPressed,
        child: Text(
          buttonText.toString(),
          style: TextStyle(
              fontWeight: boldText ? FontWeight.bold : FontWeight.normal
          ),
        )
    );
  }
}
