import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_colors.dart';

class CaixaTextoOficial extends StatelessWidget {
  final String texto;

  const CaixaTextoOficial({super.key, required this.texto});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.caixaTextoOficial,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('NO DOCUMENTO OFICIAL',
              style: GoogleFonts.openSans(
                  fontSize: 11, letterSpacing: 1.2, color: AppColors.textoOficial)),
          const SizedBox(height: 6),
          Text('“$texto”',
              style: GoogleFonts.merriweather(
                  fontSize: 14, color: AppColors.texto, height: 1.5)),
        ],
      ),
    );
  }
}