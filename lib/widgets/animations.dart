import 'package:material_ui/material_ui.dart';

import '../theme.dart';

/// Fait apparaître [child] en fondu avec un léger glissement.
/// [ordre] décale l'apparition : 0, 1, 2… pour un effet en cascade.
class Apparition extends StatelessWidget {
  final Widget child;
  final int ordre;

  const Apparition({super.key, required this.child, this.ordre = 0});

  static const _dureeBase = 550;
  static const _decalage = 90;

  @override
  Widget build(BuildContext context) {
    final total = _dureeBase + ordre * _decalage;
    final debut = (ordre * _decalage) / total;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: total),
      curve: Interval(debut, 1, curve: Curves.easeOutCubic),
      builder: (context, valeur, child) => Opacity(
        opacity: valeur,
        child: Transform.translate(
          offset: Offset(0, 24 * (1 - valeur)),
          child: child,
        ),
      ),
      child: child,
    );
  }
}

/// Rétrécit légèrement son contenu quand on appuie dessus.
class EffetAppui extends StatefulWidget {
  final Widget child;
  const EffetAppui({super.key, required this.child});

  @override
  State<EffetAppui> createState() => _EffetAppuiState();
}

class _EffetAppuiState extends State<EffetAppui> {
  bool _appuye = false;

  void _changer(bool valeur) => setState(() => _appuye = valeur);

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerDown: (_) => _changer(true),
      onPointerUp: (_) => _changer(false),
      onPointerCancel: (_) => _changer(false),
      child: AnimatedScale(
        scale: _appuye ? 0.96 : 1,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        child: widget.child,
      ),
    );
  }
}

/// Logo arrondi avec ombre, partagé entre les pages (animation Hero).
/// Si [flotte] est vrai, il monte et descend doucement en boucle.
class LogoMboka extends StatefulWidget {
  final double taille;
  final bool flotte;

  const LogoMboka({super.key, this.taille = 150, this.flotte = false});

  @override
  State<LogoMboka> createState() => _LogoMbokaState();
}

class _LogoMbokaState extends State<LogoMboka>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controleur = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 3),
  );

  @override
  void initState() {
    super.initState();
    if (widget.flotte) _controleur.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controleur.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final logo = Hero(
      tag: 'logo-mboka',
      child: Container(
        width: widget.taille,
        height: widget.taille,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(widget.taille * 0.24),
          boxShadow: [
            BoxShadow(
              color: vertMboka.withValues(alpha: 0.18),
              blurRadius: 30,
              offset: const Offset(0, 14),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(widget.taille * 0.24),
          child: Image.asset('assets/images/logo.jpeg', fit: BoxFit.cover),
        ),
      ),
    );

    if (!widget.flotte) return logo;

    return AnimatedBuilder(
      animation: _controleur,
      builder: (context, child) {
        final t = Curves.easeInOut.transform(_controleur.value);
        return Transform.translate(offset: Offset(0, -8 * t), child: child);
      },
      child: logo,
    );
  }
}

/// Fond crème avec deux halos colorés discrets.
class FondMboka extends StatelessWidget {
  final Widget child;
  const FondMboka({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [cremeMboka, Color(0xFFF4EEE3)],
        ),
      ),
      child: Stack(
        children: [
          _halo(top: -90, right: -70, taille: 260, couleur: orangeMboka),
          _halo(bottom: -110, left: -80, taille: 300, couleur: vertMboka),
          child,
        ],
      ),
    );
  }

  Widget _halo({
    double? top,
    double? bottom,
    double? left,
    double? right,
    required double taille,
    required Color couleur,
  }) {
    return Positioned(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
      child: IgnorePointer(
        child: Container(
          width: taille,
          height: taille,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                couleur.withValues(alpha: 0.14),
                couleur.withValues(alpha: 0),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
