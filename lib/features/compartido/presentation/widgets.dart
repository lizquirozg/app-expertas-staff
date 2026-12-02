import 'package:flutter/material.dart';

import '../../../kaizen/kaizen.dart';

/// Fondo de marca: degradado de primary-400 a primary-800.
class BrandBackground extends StatelessWidget {
  const BrandBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: AppColors.brandGradient,
        ),
      ),
      child: SizedBox.expand(child: child),
    );
  }
}

/// Logo de Salevale. [dark] = logo blanco para fondos oscuros.
class LogoSalevale extends StatelessWidget {
  const LogoSalevale({super.key, required this.dark});

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Salevale',
      image: true,
      child: Image.asset(
        dark
            ? 'assets/images/logo_salevale_dark.png'
            : 'assets/images/logo_salevale_light.png',
        width: AppLayout.logoWidth,
        fit: BoxFit.contain,
      ),
    );
  }
}

/// Título de pantalla (Title/Medium/Bold, color de marca, centrado).
class TituloPantalla extends StatelessWidget {
  const TituloPantalla(this.texto, {super.key});

  final String texto;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      header: true,
      child: Text(
        texto,
        textAlign: TextAlign.center,
        style: AppTypography.titleMediumBold.copyWith(color: AppColors.textBrand),
      ),
    );
  }
}

/// Texto de apoyo debajo del título (Subtitle/Regular, centrado).
class TextoPantalla extends StatelessWidget {
  const TextoPantalla(this.texto, {super.key, this.style});

  final String texto;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Text(
      texto,
      textAlign: TextAlign.center,
      style: style ??
          AppTypography.subtitleRegular.copyWith(color: AppColors.textPrimary),
    );
  }
}

/// Ícono de éxito de 68 (CheckCircle, success-600).
class IconoExito extends StatelessWidget {
  const IconoExito({super.key});

  @override
  Widget build(BuildContext context) {
    return const Icon(
      AppPhosphorIcons.checkCircle,
      size: AppIcons.size3xl,
      color: AppColors.success600,
    );
  }
}

/// Texto de versión de la bienvenida y el login.
class TextoVersion extends StatelessWidget {
  const TextoVersion({super.key, required this.version, required this.color});

  final String version;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Text(
      'Versión $version',
      textAlign: TextAlign.center,
      style: AppTypography.bodyMediumRegular.copyWith(color: color),
    );
  }
}

/// Ícono de tres puntos (menú) arriba a la derecha.
///
/// Por definir en el Master: el menú lleva a "Soy aval" (otro flujo). Hoy
/// no hace nada en App Expertas Staff.
class BotonMenuTresPuntos extends StatelessWidget {
  const BotonMenuTresPuntos({super.key, required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Más opciones',
      child: SizedBox(
        width: AppLayout.controlHeight,
        height: AppLayout.controlHeight,
        child: Align(
          alignment: Alignment.topRight,
          child: Icon(
            AppPhosphorIcons.dotsThreeOutlineVertical,
            size: AppIcons.sizeXs,
            color: color,
          ),
        ),
      ),
    );
  }
}
