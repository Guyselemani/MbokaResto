import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'login_page.dart';
import 'theme.dart';
import 'widgets/animations.dart';

class PageBienvenue extends StatelessWidget {
  const PageBienvenue({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FondMboka(
        child: SafeArea(
          // Défilable sur les petits écrans, centré sur les grands.
          child: LayoutBuilder(
            builder: (context, contraintes) => SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: contraintes.maxHeight - 48,
                ),
                child: IntrinsicHeight(
                  child: Column(
                    children: [
                      const Spacer(),

                      // Logo M
                      const Apparition(
                        child: LogoMboka(taille: 160, flotte: true),
                      ),
                      const SizedBox(height: 24),

                      // Bienvenue
                      Apparition(
                        ordre: 1,
                        child: Text(
                          'Bienvenue sur',
                          style: GoogleFonts.inter(
                            fontSize: 18,
                            color: Colors.black54,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Apparition(
                        ordre: 2,
                        child: Column(
                          children: [
                            Text(
                              'MBOKA',
                              style: GoogleFonts.bungee(
                                fontSize: 46,
                                color: vertMboka,
                                height: 1,
                              ),
                            ),
                            Text(
                              'RESTO',
                              style: GoogleFonts.bungee(
                                fontSize: 46,
                                height: 1,
                                foreground: Paint()
                                  ..style = PaintingStyle.stroke
                                  ..strokeWidth = 2
                                  ..color = orangeMboka,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 28),

                      // Message de motivation
                      Apparition(
                        ordre: 3,
                        child: Container(
                          padding: const EdgeInsets.all(22),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: orangeMboka.withValues(alpha: 0.25),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.04),
                                blurRadius: 24,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              const Icon(
                                Icons.format_quote_rounded,
                                color: orangeMboka,
                                size: 30,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Chaque plat servi avec le cœur\nfait d\'un client un ami.',
                                textAlign: TextAlign.center,
                                style: GoogleFonts.inter(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w600,
                                  color: vertMboka,
                                  height: 1.4,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                'Aujourd\'hui est une nouvelle chance de bien faire. '
                                'Ensemble, servons vite, servons bien, comme à la maison.',
                                textAlign: TextAlign.center,
                                style: GoogleFonts.inter(
                                  fontSize: 14,
                                  color: Colors.black54,
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const Spacer(),

                      // Bouton Commencer
                      Apparition(
                        ordre: 4,
                        child: EffetAppui(
                          child: ElevatedButton(
                            onPressed: () => Navigator.push(
                              context,
                              routeDouce(const PageLogin()),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text('Commencer'),
                                SizedBox(width: 10),
                                Icon(Icons.arrow_forward_rounded),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Apparition(
                        ordre: 5,
                        child: Text(
                          'Comme à la maison, servi plus vite.',
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            color: Colors.black45,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
