import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_colors.dart';

class CardSabiaQue extends StatelessWidget {
  const CardSabiaQue({super.key});

  @override
  Widget build(BuildContext context) {
    final estilo = GoogleFonts.openSans(fontSize: 14, color: AppColors.limaoTexto, height: 1.4);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.limao,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Sabia que?',
              style: GoogleFonts.openSans(
                  fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.limaoTexto)),
          const SizedBox(height: 4),
          Text.rich(
            TextSpan(
              style: estilo,
              children: const [
                TextSpan(text: 'Seu registro some depois de '),
                TextSpan(text: '3 anos', style: TextStyle(fontWeight: FontWeight.w800)),
                TextSpan(text: ' sem nova infração '),
                TextSpan(text: '(Art. 54).', style: TextStyle(fontSize: 11)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}