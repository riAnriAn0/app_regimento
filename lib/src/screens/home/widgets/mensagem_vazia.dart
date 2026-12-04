import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_colors.dart';

class MensagemVazia extends StatelessWidget {
  const MensagemVazia({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32),
      child: Column(
        children: [
          const Icon(Icons.search_off, size: 48, color: AppColors.textoSecundario),
          const SizedBox(height: 12),
          Text(
            'Nada encontrado.\nTente outra palavra ou procure a CAE do campus.',
            textAlign: TextAlign.center,
            style: GoogleFonts.openSans(
                fontSize: 14, color: AppColors.textoSecundario, height: 1.4),
          ),
        ],
      ),
    );
  }
}