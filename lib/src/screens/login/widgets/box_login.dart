import 'package:app_regimento/src/theme/app_colors.dart';
import 'package:flutter/material.dart';

class BoxLogin extends StatelessWidget {
  const BoxLogin({super.key, required this.aoEntrar, this.carregando = false});

  final VoidCallback aoEntrar;
  final bool carregando;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borda),
      ),
      child:
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Fazer Login", style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600)),
            SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: carregando ? null : aoEntrar,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.verde,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: carregando
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: Colors.white),
                      )
                    : const Text(
                        'Entrar com Google acadêmico',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                      ),

              ),
            ),
            SizedBox(height: 30),
            const Text("Só funciona com o e-mail Google do IFMA.", style: TextStyle(fontSize: 14, color: Colors.black45)),
          ],
        ),
    );
  }
}
