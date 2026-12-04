import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_colors.dart';

class BotaoAbrirDocumento extends StatelessWidget {
  final VoidCallback aoTocar;

  const BotaoAbrirDocumento({super.key, required this.aoTocar});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: aoTocar,
      style: OutlinedButton.styleFrom(
        backgroundColor: AppColors.card,
        foregroundColor: AppColors.texto,
        side: const BorderSide(color: AppColors.borda),
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Abrir documento',
              style: GoogleFonts.openSans(fontSize: 15, fontWeight: FontWeight.w600)),
          const SizedBox(width: 8),
          const Icon(Icons.open_in_new, size: 18),
        ],
      ),
    );
  }
}