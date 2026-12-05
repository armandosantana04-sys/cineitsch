import 'package:e301_cinemapedia/presentation/providers/actors/actor_details_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ActorScreen extends ConsumerWidget {
  static const name = 'actor-screen';

  final int actorId;

  const ActorScreen({super.key, required this.actorId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final actorAsync = ref.watch(actorDetailsProvider(actorId));

    return Scaffold(
      appBar: AppBar(title: const Text('Información del actor')),
      body: actorAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.error_outline_rounded, size: 48),
                const SizedBox(height: 12),
                const Text(
                  'No se pudo cargar la información del actor.',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: () => ref.invalidate(actorDetailsProvider(actorId)),
                  child: const Text('Reintentar'),
                ),
              ],
            ),
          ),
        ),
        data: (actor) {
          final colors = Theme.of(context).colorScheme;

          return SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(18),
                        child: actor.profilePath == null
                            ? Container(
                                width: 170,
                                height: 220,
                                color: colors.surfaceContainerHighest,
                                child: const Icon(Icons.person, size: 72),
                              )
                            : Image.network(
                                actor.profilePath!,
                                width: 170,
                                height: 220,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    Container(
                                      width: 170,
                                      height: 220,
                                      color: colors.surfaceContainerHighest,
                                      child: const Icon(Icons.person, size: 72),
                                    ),
                              ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        actor.name,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      if (actor.knownForDepartment.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Text(
                          actor.knownForDepartment,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(color: colors.primary),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                Text(
                  'Biografía',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 10),
                Text(
                  actor.biography.isEmpty
                      ? 'No hay una biografía disponible para esta persona.'
                      : actor.biography,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'Información personal',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 10),
                if (actor.birthday != null)
                  _ActorInfoRow(label: 'Nacimiento', value: actor.birthday!),
                if (actor.deathday != null)
                  _ActorInfoRow(label: 'Fallecimiento', value: actor.deathday!),
                if (actor.placeOfBirth != null &&
                    actor.placeOfBirth!.isNotEmpty)
                  _ActorInfoRow(
                    label: 'Lugar de nacimiento',
                    value: actor.placeOfBirth!,
                  ),
                if (actor.birthday == null &&
                    actor.deathday == null &&
                    (actor.placeOfBirth == null ||
                        actor.placeOfBirth!.isEmpty))
                  const Text('No hay información personal disponible.'),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _ActorInfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _ActorInfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 145,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
