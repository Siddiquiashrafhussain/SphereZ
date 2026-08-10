import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../util/helpers/helper_functions.dart';

class TFormDivider extends StatelessWidget {

  const TFormDivider({super.key, required this.dividerText});

  final String dividerText;

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(dividerText, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w200, color: dark ? Colors.white : Colors.black)),
        ]
    );
  }
}
