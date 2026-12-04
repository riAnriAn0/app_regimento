import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_colors.dart';

class ChipCategoria extends StatelessWidget {
  final String nome;
  final IconData icone;
  final bool selecionado;
  final VoidCallback aoTocar;

  const ChipCategoria({
    super.key,
    required this.nome,
    required this.icone,
    required this.selecionado,
    required this.aoTocar,
  });

  @override
  Widget build(BuildContext context) {
    final corTexto = selecionado ? Colors.white : AppColors.texto;

    return GestureDetector(
      onTap: aoTocar,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: selecionado ? AppColors.verde : AppColors.card,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: selecionado ? AppColors.verde : AppColors.borda),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icone, size: 18, color: corTexto),
            const SizedBox(width: 8),
            Text(nome,
                style: GoogleFonts.openSans(
                    fontSize: 14, fontWeight: FontWeight.w600, color: corTexto)
                  ),
          ],
        ),
      ),
    );
  }
}