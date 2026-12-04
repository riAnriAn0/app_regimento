import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_colors.dart';

class BarraBusca extends StatelessWidget {
  final ValueChanged<String> aoDigitar;

  const BarraBusca({super.key, required this.aoDigitar});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borda),
        boxShadow: const [
          BoxShadow(color: Color(0x14000000), blurRadius: 12, offset: Offset(0, 4)),
        ],
      ),
      child: TextField(
        onChanged: aoDigitar,
        style: GoogleFonts.openSans(fontSize: 15, color: AppColors.texto),
        decoration: InputDecoration(
          hintText: 'Busque: cola, celular, uniforme...',
          hintStyle: GoogleFonts.openSans(fontSize: 15, color: AppColors.textoSecundario),
          prefixIcon: const Icon(Icons.search, color: AppColors.verde),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
        ),
      ),
    );
  }
}