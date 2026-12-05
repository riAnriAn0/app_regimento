import 'package:app_regimento/src/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'botao_abrir_documento.dart';

class RodapeFonte extends StatelessWidget {
  final VoidCallback aoAbrirDocumento;
  final VoidCallback aoSair;

  const RodapeFonte({super.key, required this.aoAbrirDocumento, required this.aoSair});
  static const Color fundo = Color(0xFF14231A);
  static const Color limao = Color(0xFFD9F99D);
  static const Color textoClaro = Color(0xFFB8C4BC);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 32, 20, 24),
      decoration: const BoxDecoration(
        color: AppColors.rodape,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Icon(Icons.info_outline, color: limao, size: 22),
          ),
          const SizedBox(height: 16),
          Text(
            'Na dúvida, consulte a fonte.',
            style: GoogleFonts.openSans(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Esta é uma versão resumida. Para informações completas, consulte o documento oficial.',
            style: GoogleFonts.openSans(fontSize: 13, color: textoClaro, height: 1.4),
          ),
          const SizedBox(height: 20),
          BotaoAbrirDocumento(aoTocar: aoAbrirDocumento),
          const SizedBox(height: 12),

          OutlinedButton.icon(
            onPressed: aoSair,
            icon: const Icon(Icons.logout_rounded, size: 18),
            label: Text(
              'Sair da conta',
              style: GoogleFonts.openSans(fontSize: 14, fontWeight: FontWeight.w700),
            ),
            style: OutlinedButton.styleFrom(
              foregroundColor: limao,
              side: const BorderSide(color: Color(0x66D9F99D)),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
          ),

          const SizedBox(height: 24),
          const Divider(color: Color(0x22FFFFFF), height: 1),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('IFMA - Campus Caxias',
                  style: GoogleFonts.openSans(fontSize: 11, color: textoClaro)),
              Text('teste@ifma.edu.br',
                  style: GoogleFonts.openSans(fontSize: 11, color: limao)),
            ],
          ),
        ],
      ),
    );
  }
}
