import 'package:flutter/material.dart';
import '../config/theme.dart';

class InfoScreen extends StatelessWidget {
  const InfoScreen({super.key});

  static const String version = '1.0.0.4';
  static const String developer = 'Ing. Luis Mayta';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Información',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Container(
              width: 500,
              padding: const EdgeInsets.all(48.0),
              decoration: BoxDecoration(
                color: AppColors.uniFondo,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Logo o ícono de la app
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: AppColors.uniVino,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: const Icon(
                      Icons.school,
                      size: 64,
                      color: AppColors.uniFondo,
                    ),
                  ),
                  const SizedBox(height: 32),
                  // Nombre de la app
                  const Text(
                    'Aulas UNI',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: AppColors.uniVino,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Descripción
                  Text(
                    'Sistema de búsqueda de aulas',
                    style: TextStyle(
                      fontSize: 18,
                      color: AppColors.uniTexto.withValues(alpha: 0.7),
                    ),
                  ),
                  const SizedBox(height: 48),
                  // Versión
                  _InfoRow(
                    icon: Icons.verified,
                    label: 'Versión',
                    value: version,
                  ),
                  const SizedBox(height: 16),
                  const Divider(),
                  const SizedBox(height: 16),
                  // Desarrollador
                  _InfoRow(
                    icon: Icons.engineering,
                    label: 'Desarrollado por',
                    value: developer,
                  ),
                  const SizedBox(height: 48),
                  // Año
                  Text(
                    '© 2026',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.uniTexto.withValues(alpha: 0.5),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          icon,
          size: 28,
          color: AppColors.uniVino,
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                color: AppColors.uniTexto.withValues(alpha: 0.6),
              ),
            ),
            Text(
              value,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: AppColors.uniTexto,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

