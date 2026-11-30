import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'login_page.dart';
import 'theme.dart';
import 'widgets/animations.dart';

/// Une action proposée sur la page d'accueil.
class _Action {
  final String titre;
  final String sousTitre;
  final IconData icone;
  final Color couleur;
  const _Action(this.titre, this.sousTitre, this.icone, this.couleur);
}

/// Actions disponibles selon le rôle de la personne connectée.
const Map<String, List<_Action>> _actionsParRole = {
  'admin': [
    _Action('Menu', 'Plats et prix', Icons.restaurant_menu_rounded, vertMboka),
    _Action(
      'Commandes',
      'Suivi en direct',
      Icons.receipt_long_rounded,
      orangeMboka,
    ),
    _Action(
      'Personnel',
      'Comptes et rôles',
      Icons.groups_rounded,
      Color(0xFF3D6CB9),
    ),
    _Action(
      'Statistiques',
      'Ventes du jour',
      Icons.insights_rounded,
      Color(0xFF8E44AD),
    ),
  ],
  'serveur': [
    _Action(
      'Nouvelle commande',
      'Prendre une commande',
      Icons.add_circle_outline_rounded,
      vertMboka,
    ),
    _Action(
      'Tables',
      'Occupées et libres',
      Icons.table_restaurant_rounded,
      orangeMboka,
    ),
    _Action(
      'En cours',
      'Commandes envoyées',
      Icons.timelapse_rounded,
      Color(0xFF3D6CB9),
    ),
    _Action(
      'Menu',
      'Voir les plats',
      Icons.menu_book_rounded,
      Color(0xFF8E44AD),
    ),
  ],
  'cuisinier': [
    _Action(
      'À préparer',
      'Commandes reçues',
      Icons.soup_kitchen_rounded,
      orangeMboka,
    ),
    _Action('Plats prêts', 'À servir', Icons.room_service_rounded, vertMboka),
    _Action(
      'Stock',
      'Ingrédients',
      Icons.inventory_2_rounded,
      Color(0xFF3D6CB9),
    ),
  ],
  'caissier': [
    _Action(
      'Encaisser',
      'Régler une addition',
      Icons.point_of_sale_rounded,
      vertMboka,
    ),
    _Action('Factures', 'Historique', Icons.description_rounded, orangeMboka),
    _Action(
      'Caisse du jour',
      'Total et clôture',
      Icons.account_balance_wallet_rounded,
      Color(0xFF3D6CB9),
    ),
  ],
};

/// Page affichée après la connexion, adaptée au rôle.
class PageAccueil extends StatelessWidget {
  final String nom;
  final String role;

  const PageAccueil({super.key, required this.nom, required this.role});

  String get _salutation {
    final heure = DateTime.now().hour;
    if (heure < 12) return 'Bonjour';
    if (heure < 18) return 'Bon après-midi';
    return 'Bonsoir';
  }

  String _majuscule(String texte) =>
      texte.isEmpty ? texte : texte[0].toUpperCase() + texte.substring(1);

  void _seDeconnecter(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      routeDouce(const PageLogin()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final actions = _actionsParRole[role] ?? const [];

    return Scaffold(
      body: FondMboka(
        child: SafeArea(
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Barre du haut
                      Apparition(
                        child: Row(
                          children: [
                            const LogoMboka(taille: 44),
                            const SizedBox(width: 12),
                            Text(
                              'MBOKA RESTO',
                              style: GoogleFonts.bungee(
                                fontSize: 18,
                                color: vertMboka,
                              ),
                            ),
                            const Spacer(),
                            IconButton.filledTonal(
                              tooltip: 'Se déconnecter',
                              onPressed: () => _seDeconnecter(context),
                              icon: const Icon(Icons.logout_rounded),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Carte de bienvenue
                      Apparition(
                        ordre: 1,
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(22),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24),
                            gradient: const LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [vertMboka, vertClairMboka],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: vertMboka.withValues(alpha: 0.3),
                                blurRadius: 24,
                                offset: const Offset(0, 12),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '$_salutation, ${_majuscule(nom)} 👋',
                                style: GoogleFonts.inter(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: orangeMboka,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  _majuscule(role),
                                  style: GoogleFonts.inter(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 14),
                              Text(
                                'Prêt pour un bon service aujourd\'hui ?',
                                style: GoogleFonts.inter(
                                  fontSize: 14,
                                  color: Colors.white.withValues(alpha: 0.85),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),
                      Apparition(
                        ordre: 2,
                        child: Text(
                          'Que voulez-vous faire ?',
                          style: GoogleFonts.inter(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                    ],
                  ),
                ),
              ),

              // Grille des actions
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
                sliver: SliverGrid.builder(
                  itemCount: actions.length,
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 220,
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 14,
                    childAspectRatio: 1.05,
                  ),
                  itemBuilder: (context, i) => Apparition(
                    ordre: 3 + i,
                    child: _CarteAction(action: actions[i]),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CarteAction extends StatelessWidget {
  final _Action action;
  const _CarteAction({required this.action});

  @override
  Widget build(BuildContext context) {
    return EffetAppui(
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        elevation: 0,
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: () {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(content: Text('« ${action.titre} » arrive bientôt !')),
              );
          },
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: Colors.black.withValues(alpha: 0.05)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: action.couleur.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(action.icone, color: action.couleur, size: 26),
                ),
                const Spacer(),
                Text(
                  action.titre,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.inter(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  action.sousTitre,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.inter(fontSize: 12, color: Colors.black45),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
