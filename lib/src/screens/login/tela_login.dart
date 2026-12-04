import 'package:app_regimento/src/screens/login/widgets/box_login.dart';
import 'package:app_regimento/src/screens/widgets/card_logo_ifma.dart';
import 'package:app_regimento/src/theme/app_colors.dart';
import 'package:flutter/material.dart';

class TelaLogin extends StatelessWidget {
  const TelaLogin({super.key});

  void aoEntrar() {
   
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.fundo,
      body: Column(
        children: [
          CardLogoIfma(
            textoPrincipal: "Regimento sem complicação",
            textoSecundario: "As regras do campus, direto ao ponto. Entre com sua conta acadêmica para começar.",
          ),
          SizedBox(height: 100),
          BoxLogin(aoEntrar: aoEntrar, carregando: false),
        ],
      ),
    );
  }
}