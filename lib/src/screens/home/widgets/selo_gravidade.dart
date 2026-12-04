import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_colors.dart';

class SeloGravidade extends StatelessWidget {
  final Gravidade gravidade;
  final bool comBolinha;

  const SeloGravidade({super.key, required this.gravidade, this.comBolinha = false});

  @override
  Widget build(BuildContext context) {
    final corTexto = AppColors.textoGravidade(gravidade);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.corGravidade(gravidade),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (comBolinha)
            Container(
              width: 5,
              height: 5,
              margin: const EdgeInsets.only(right: 6),
              decoration: BoxDecoration(color: corTexto, shape: BoxShape.circle),
            ),
          Text(gravidade.rotulo,
              style: GoogleFonts.openSans(
                  fontSize: 12, fontWeight: FontWeight.w600, color: corTexto)),
        ],
      ),
    );
  }
}