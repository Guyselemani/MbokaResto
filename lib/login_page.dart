import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'page_accueil.dart';
import 'theme.dart';
import 'widgets/animations.dart';

// Comptes de test (à remplacer plus tard par une vraie base de données)
const Map<String, Map<String, String>> comptes = {
  'admin': {'mot_de_passe': 'admin123', 'role': 'admin'},
  'serveur': {'mot_de_passe': 'serveur123', 'role': 'serveur'},
  'cuisinier': {'mot_de_passe': 'cuisinier123', 'role': 'cuisinier'},
  'caissier': {'mot_de_passe': 'caissier123', 'role': 'caissier'},
};

class PageLogin extends StatefulWidget {
  const PageLogin({super.key});

  @override
  State<PageLogin> createState() => _PageLoginState();
}

class _PageLoginState extends State<PageLogin> {
  final _formKey = GlobalKey<FormState>();
  final _nomController = TextEditingController();
  final _motDePasseController = TextEditingController();
  bool _cacherMotDePasse = true;
  bool _chargement = false;
  String? _erreur;

  @override
  void dispose() {
    _nomController.dispose();
    _motDePasseController.dispose();
    super.dispose();
  }

  Future<void> _seConnecter() async {
    if (_chargement) return;
    FocusScope.of(context).unfocus();
    setState(() => _erreur = null);
    if (!_formKey.currentState!.validate()) return;

    setState(() => _chargement = true);
    // Petite pause pour que l'utilisateur voie que la connexion se fait
    await Future.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;

    final nom = _nomController.text.trim().toLowerCase();
    final motDePasse = _motDePasseController.text;
    final compte = comptes[nom];

    if (compte == null || compte['mot_de_passe'] != motDePasse) {
      setState(() {
        _chargement = false;
        _erreur = 'Nom d\'utilisateur ou mot de passe incorrect.';
      });
      return;
    }

    Navigator.pushAndRemoveUntil(
      context,
      routeDouce(PageAccueil(nom: nom, role: compte['role']!)),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      extendBodyBehindAppBar: true,
      body: FondMboka(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(28),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    const LogoMboka(taille: 110),
                    const SizedBox(height: 20),
                    Apparition(
                      child: Text(
                        'Connexion',
                        style: GoogleFonts.bungee(
                          fontSize: 34,
                          color: vertMboka,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Apparition(
                      ordre: 1,
                      child: Text(
                        'Content de vous revoir !\nConnectez-vous pour continuer.',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                          fontSize: 15,
                          color: Colors.black54,
                          height: 1.4,
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Nom d'utilisateur
                    Apparition(
                      ordre: 2,
                      child: TextFormField(
                        controller: _nomController,
                        textInputAction: TextInputAction.next,
                        autocorrect: false,
                        decoration: const InputDecoration(
                          labelText: 'Nom d\'utilisateur',
                          prefixIcon: Icon(Icons.person_outline_rounded),
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Entre ton nom d\'utilisateur'
                            : null,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Mot de passe
                    Apparition(
                      ordre: 3,
                      child: TextFormField(
                        controller: _motDePasseController,
                        obscureText: _cacherMotDePasse,
                        textInputAction: TextInputAction.done,
                        decoration: InputDecoration(
                          labelText: 'Mot de passe',
                          prefixIcon: const Icon(Icons.lock_outline_rounded),
                          suffixIcon: IconButton(
                            icon: AnimatedSwitcher(
                              duration: const Duration(milliseconds: 200),
                              child: Icon(
                                _cacherMotDePasse
                                    ? Icons.visibility_off_rounded
                                    : Icons.visibility_rounded,
                                key: ValueKey(_cacherMotDePasse),
                              ),
                            ),
                            onPressed: () => setState(
                              () => _cacherMotDePasse = !_cacherMotDePasse,
                            ),
                          ),
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Entre ton mot de passe'
                            : null,
                        onFieldSubmitted: (_) => _seConnecter(),
                      ),
                    ),

                    // Message d'erreur animé
                    AnimatedSize(
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeOutCubic,
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 250),
                        child: _erreur == null
                            ? const SizedBox(width: double.infinity)
                            : Container(
                                key: ValueKey(_erreur),
                                width: double.infinity,
                                margin: const EdgeInsets.only(top: 16),
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: Colors.red.shade50,
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.error_outline_rounded,
                                      color: Colors.red.shade700,
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Text(
                                        _erreur!,
                                        style: GoogleFonts.inter(
                                          color: Colors.red.shade700,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                      ),
                    ),
                    const SizedBox(height: 28),

                    // Bouton Se connecter
                    Apparition(
                      ordre: 4,
                      child: EffetAppui(
                        child: ElevatedButton(
                          onPressed: _seConnecter,
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 200),
                            child: _chargement
                                ? const SizedBox(
                                    key: ValueKey('chargement'),
                                    width: 24,
                                    height: 24,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2.5,
                                      color: Colors.white,
                                    ),
                                  )
                                : const Text(
                                    'Se connecter',
                                    key: ValueKey('texte'),
                                  ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Apparition(
                      ordre: 5,
                      child: Text(
                        'Mot de passe oublié ? Contactez l\'administrateur.',
                        textAlign: TextAlign.center,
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
    );
  }
}
