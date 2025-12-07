import 'package:flutter/material.dart';

/// Widget personnalisé pour afficher un indicateur de statut horizontal
/// Remplace le package status_change qui n'est pas compatible avec Flutter 3.9+
class StatusIndicator extends StatelessWidget {
  final int itemCount;
  final int currentIndex;
  final double itemWidth;
  final Widget Function(BuildContext, int) contentBuilder;
  final Widget Function(BuildContext, int) nameBuilder;
  final Widget Function(BuildContext, int) indicatorBuilder;
  final Widget? Function(int) lineBuilder;

  const StatusIndicator({
    Key? key,
    required this.itemCount,
    required this.currentIndex,
    required this.itemWidth,
    required this.contentBuilder,
    required this.nameBuilder,
    required this.indicatorBuilder,
    required this.lineBuilder,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Ligne horizontale avec tous les indicateurs
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: List.generate(itemCount, (index) {
            final isLast = index == itemCount - 1;
            return Expanded(
              child: Row(
                children: [
                  // Ligne de connexion avant l'indicateur (entre index-1 et index)
                  if (index > 0)
                    Expanded(
                      child: Container(
                        height: 1.0,
                        child: lineBuilder(index) ?? Container(),
                      ),
                    ),
                  // Indicateur
                  indicatorBuilder(context, index),
                  // Ligne de connexion après l'indicateur (entre index et index+1)
                  if (!isLast)
                    Expanded(
                      child: Container(
                        height: 1.0,
                        child: lineBuilder(index + 1) ?? Container(),
                      ),
                    ),
                ],
              ),
            );
          }),
        ),
        // Contenu et noms sous chaque indicateur
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: List.generate(itemCount, (index) {
            return Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  contentBuilder(context, index),
                  nameBuilder(context, index),
                ],
              ),
            );
          }),
        ),
      ],
    );
  }
}

/// Widget pour un indicateur de point rempli
class FilledDotIndicator extends StatelessWidget {
  final double size;
  final Color color;
  final Border? border;
  final Widget? child;

  const FilledDotIndicator({
    Key? key,
    required this.size,
    required this.color,
    this.border,
    this.child,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
        border: border,
      ),
      child: child,
    );
  }
}

/// Widget pour un indicateur de point avec bordure
class OutlinedDotIndicator extends StatelessWidget {
  final double size;
  final double borderWidth;
  final Color color;

  const OutlinedDotIndicator({
    Key? key,
    required this.size,
    required this.borderWidth,
    required this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: color,
          width: borderWidth,
        ),
      ),
    );
  }
}

/// Widget pour une ligne de connexion solide
class SolidLineConnector extends StatelessWidget {
  final Color color;
  final double thickness;

  const SolidLineConnector({
    Key? key,
    required this.color,
    this.thickness = 1.0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: thickness,
      color: color,
    );
  }
}

/// Widget pour une ligne de connexion avec dégradé
class DecoratedLineConnector extends StatelessWidget {
  final BoxDecoration decoration;
  final double thickness;

  const DecoratedLineConnector({
    Key? key,
    required this.decoration,
    this.thickness = 1.0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: thickness,
      decoration: decoration,
    );
  }
}

