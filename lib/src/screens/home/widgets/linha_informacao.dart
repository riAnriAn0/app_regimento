import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_colors.dart';

class LinhaInformacao extends StatelessWidget {
  final String rotulo;
  final String valor;

  const LinhaInformacao({super.key, required this.rotulo, required this.valor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.divisoria)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(rotulo,
              style: GoogleFonts.openSans(fontSize: 13, color: AppColors.textoSecundario)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(valor,
                textAlign: TextAlign.right,
                style: GoogleFonts.openSans(
                    fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.texto)),
          ),
        ],
      ),
    );
  }
}