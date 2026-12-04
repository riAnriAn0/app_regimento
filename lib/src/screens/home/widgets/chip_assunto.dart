import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_colors.dart';

class ChipAssunto extends StatelessWidget {
  final String nome;
  final bool selecionado;
  final VoidCallback aoTocar;

  const ChipAssunto({
    super.key,
    required this.nome,
    required this.selecionado,
    required this.aoTocar,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: aoTocar,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selecionado ? AppColors.verdeClaro : AppColors.card,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: selecionado ? AppColors.verde : AppColors.borda),
        ),
        child: Text(
          nome,
          style: GoogleFonts.openSans(
            fontSize: 13,
            color: selecionado ? AppColors.verde : AppColors.textoSecundario,
            fontWeight: selecionado ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}