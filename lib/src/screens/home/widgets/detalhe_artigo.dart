import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../models/artigo.dart';
import '../../../theme/app_colors.dart';
import 'botao_ver_pdf.dart';
import 'caixa_texto_oficial.dart';
import 'linha_informacao.dart';
import 'selo_gravidade.dart';

class DetalheArtigo extends StatelessWidget {
  final Artigo artigo;
  final VoidCallback aoVerPdf;

  const DetalheArtigo({super.key, required this.artigo, required this.aoVerPdf});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              if (artigo.gravidade != null)
                SeloGravidade(gravidade: artigo.gravidade!)
              else
                Text(artigo.artigo,
                    style: GoogleFonts.openSans(
                        fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.verde)),
              const Spacer(),
              IconButton(
                onPressed: () => Navigator.pop(context),
                style: IconButton.styleFrom(backgroundColor: AppColors.caixaTextoOficial),
                icon: const Icon(Icons.close, color: AppColors.texto),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(artigo.titulo,
              style: GoogleFonts.openSans(
                  fontSize: 26, fontWeight: FontWeight.w800, color: AppColors.texto, height: 1.15)),
          const SizedBox(height: 12),
          Text(artigo.explicacao,
              style: GoogleFonts.openSans(
                  fontSize: 15, color: AppColors.textoSecundario, height: 1.5)),
          const SizedBox(height: 8),
          LinhaInformacao(rotulo: 'Pode dar:', valor: artigo.textoSancoes),
          LinhaInformacao(rotulo: 'Onde está:', valor: artigo.artigo),
          const SizedBox(height: 16),
          CaixaTextoOficial(texto: artigo.textoOficial),
          const SizedBox(height: 16),
          Center(child: BotaoVerPdf(aoTocar: aoVerPdf)),
        ],
      ),
    );
  }
}