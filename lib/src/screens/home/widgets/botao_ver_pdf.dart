import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_colors.dart';

class BotaoVerPdf extends StatelessWidget {
  final VoidCallback aoTocar;

  const BotaoVerPdf({super.key, required this.aoTocar});

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: aoTocar,
      style: TextButton.styleFrom(
        backgroundColor: AppColors.verdeClaro,
        foregroundColor: AppColors.verdeEscuro,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      ),
      icon: const Icon(Icons.description_outlined, size: 18),
      label: Text('Ver no PDF',
          style: GoogleFonts.openSans(fontSize: 14, fontWeight: FontWeight.w600)),
    );
  }
}