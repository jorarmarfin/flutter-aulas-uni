import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../config/theme.dart';
import '../models/aula.dart';
import '../providers/aulas_provider.dart';
import 'info_screen.dart';

class AulasScreen extends ConsumerWidget {
  const AulasScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filteredAulas = ref.watch(filteredAulasProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Búsqueda de Aulas',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline, size: 28),
            tooltip: 'Información',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const InfoScreen()),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            // Campo de búsqueda
            _SearchField(),
            const SizedBox(height: 24),
            // Resultados de búsqueda
            Expanded(
              child: filteredAulas.when(
                data: (aulas) => _AulasList(aulas: aulas),
                loading: () => const Center(
                  child: CircularProgressIndicator(
                    color: AppColors.uniVino,
                  ),
                ),
                error: (error, stack) => Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.error_outline,
                        size: 64,
                        color: AppColors.uniVino.withValues(alpha: 0.7),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Error al cargar las aulas',
                        style: TextStyle(
                          fontSize: 18,
                          color: AppColors.uniTexto,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        error.toString(),
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.uniTexto.withValues(alpha: 0.7),
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SearchField extends ConsumerStatefulWidget {
  @override
  ConsumerState<_SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends ConsumerState<_SearchField> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      style: const TextStyle(fontSize: 18),
      decoration: InputDecoration(
        hintText: 'Buscar por código, nombre, sector, aula o sede...',
        hintStyle: TextStyle(
          fontSize: 16,
          color: AppColors.uniTexto.withValues(alpha: 0.5),
        ),
        prefixIcon: const Icon(
          Icons.search,
          color: AppColors.uniVino,
          size: 28,
        ),
        suffixIcon: _controller.text.isNotEmpty
            ? IconButton(
                icon: const Icon(Icons.clear, color: AppColors.uniVino),
                onPressed: () {
                  _controller.clear();
                  ref.read(searchQueryProvider.notifier).state = '';
                },
              )
            : null,
      ),
      onChanged: (value) {
        ref.read(searchQueryProvider.notifier).state = value;
        setState(() {}); // Para actualizar el botón de limpiar
      },
    );
  }
}

class _AulasList extends StatelessWidget {
  final List<Aula> aulas;

  const _AulasList({required this.aulas});

  @override
  Widget build(BuildContext context) {
    if (aulas.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off,
              size: 80,
              color: AppColors.uniVino.withValues(alpha: 0.3),
            ),
            const SizedBox(height: 16),
            Text(
              'No se encontraron aulas',
              style: TextStyle(
                fontSize: 20,
                color: AppColors.uniTexto.withValues(alpha: 0.6),
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Intenta con otro término de búsqueda',
              style: TextStyle(
                fontSize: 16,
                color: AppColors.uniTexto.withValues(alpha: 0.5),
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 16.0),
          child: Text(
            'Resultados: ${aulas.length} aula${aulas.length != 1 ? 's' : ''}',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.uniTexto.withValues(alpha: 0.8),
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: aulas.length,
            itemBuilder: (context, index) {
              final aula = aulas[index];
              return _AulaCard(aula: aula);
            },
          ),
        ),
      ],
    );
  }
}

class _AulaCard extends StatelessWidget {
  final Aula aula;

  const _AulaCard({required this.aula});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: AppColors.uniVino.withValues(alpha: 0.2),
          width: 2,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: [
              AppColors.uniFondo,
              AppColors.uniClaro,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Sede - esquina superior derecha
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.uniVinoClaro.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: AppColors.uniVinoClaro.withValues(alpha: 0.4),
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.domain,
                          size: 18,
                          color: AppColors.uniVino,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          aula.sede,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppColors.uniVino,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // SECTOR Y AULA - Lo más prominente
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Sector
                  Expanded(
                    flex: 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'SECTOR',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: AppColors.uniTexto.withValues(alpha: 0.6),
                            letterSpacing: 1.2,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            Icon(
                              Icons.location_on,
                              size: 28,
                              color: AppColors.uniVino,
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                aula.sector,
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.uniVino,
                                  height: 1.2,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Aula - Ocupa ~80% del ancho - MUCHO MÁS GRANDE
                  Expanded(
                    flex: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 24,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.uniVino,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.uniVino.withValues(alpha: 0.4),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'AULA',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: AppColors.uniFondo.withValues(alpha: 0.95),
                              letterSpacing: 2.0,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            aula.aula,
                            style: const TextStyle(
                              fontSize: 56,
                              fontWeight: FontWeight.bold,
                              color: AppColors.uniFondo,
                              height: 1.0,
                              letterSpacing: 1.0,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Divider
              Container(
                height: 1,
                color: AppColors.uniVino.withValues(alpha: 0.15),
              ),

              const SizedBox(height: 16),

              // CÓDIGO Y NOMBRE - Información secundaria
              Row(
                children: [
                  // Código
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.uniVinoClaro.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      aula.codigo,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.uniTexto.withValues(alpha: 0.7),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Nombre
                  Expanded(
                    child: Row(
                      children: [
                        Icon(
                          Icons.person,
                          size: 18,
                          color: AppColors.uniTexto.withValues(alpha: 0.5),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            aula.nombre,
                            style: TextStyle(
                              fontSize: 15,
                              color: AppColors.uniTexto.withValues(alpha: 0.7),
                              fontWeight: FontWeight.w500,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
