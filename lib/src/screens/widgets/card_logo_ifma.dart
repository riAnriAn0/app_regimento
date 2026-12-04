// Card verde com logo IFMA e informações
import 'package:app_regimento/src/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CardLogoIfma extends StatelessWidget {
  const CardLogoIfma({
    super.key,
    required this.textoPrincipal,
    required this.textoSecundario,
    this.compactado = false,
  });

  final String textoPrincipal;
  final String textoSecundario;
  final bool compactado;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: compactado ? 250 : 320,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: const BoxDecoration(
        color: AppColors.verdeEscuro,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/ifma_logo.png',
              width: 260,
              height: 55,
              fit: BoxFit.contain,
            ),
            SizedBox(height: compactado ? 16 : 24),
            Text(
              textoPrincipal,
              textAlign: TextAlign.start,
              style: GoogleFonts.openSans(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.cabecalhoTexto,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              textoSecundario,
              textAlign: TextAlign.start,
              style: GoogleFonts.openSans(
                fontSize: 14,
                color: AppColors.cabecalhoTexto,
              ),
            ),
          ],
        ),
      ),
    );
  }
}