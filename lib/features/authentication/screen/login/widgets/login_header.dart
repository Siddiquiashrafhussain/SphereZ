import 'package:flutter/material.dart';
import 'package:sphere/util/constants/image_strings.dart';
import 'package:google_fonts/google_fonts.dart';

class TLoginHeader extends StatelessWidget {
  final bool dark;
  const TLoginHeader({required this.dark, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: const BoxDecoration(shape: BoxShape.circle),
              clipBehavior: Clip.hardEdge,
              child: Image.asset(
                dark ? TImages.darkAppLogo : TImages.lightAppLogo,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 8),
            Text('Spherez',
              style: GoogleFonts.luxuriousScript(
                fontSize: 64,
                color: dark ? Colors.white : Colors.black,
              ),
            ),
          ],
        ),
        const SizedBox(height: 40),
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'English(us)',
            style: GoogleFonts.inter(
              color: const Color(0xFF929191),
              fontSize: 16,
              fontWeight: FontWeight.w300,
            ),
          ),
        ),
      ],
    );
  }
}
