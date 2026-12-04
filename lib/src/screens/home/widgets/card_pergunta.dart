import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../models/artigo.dart';
import '../../../theme/app_colors.dart';
import 'selo_gravidade.dart';

class CardPergunta extends StatelessWidget {
  final Artigo artigo;
  final VoidCallback aoTocar;

  const CardPergunta({super.key, required this.artigo, required this.aoTocar});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: aoTocar,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.borda),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (artigo.gravidade != null)
                    SeloGravidade(gravidade: artigo.gravidade!,)
                  else
                    Text(artigo.artigo,
                        style: GoogleFonts.openSans(
                            fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.verde)),
                  const SizedBox(height: 8),
                  Text(artigo.titulo,
                      style: GoogleFonts.openSans(
                          fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.texto)),
                  const SizedBox(height: 4),
                  Text(
                    artigo.explicacao,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.openSans(
                        fontSize: 13, color: AppColors.textoSecundario, height: 1.4),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.chevron_right, color: AppColors.verde),
          ],
        ),
      ),
    );
  }
}