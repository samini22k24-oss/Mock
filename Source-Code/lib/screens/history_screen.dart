import 'package:material_ui/material_ui.dart';

import '../models/worry_entry.dart';

class JourneyScreen extends StatelessWidget {
  const JourneyScreen({super.key, required this.entries});

  final List<WorryEntry> entries;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(22, 24, 22, 28),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Your journey',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 7),
                Text(
                  'Every small moment of care counts.',
                  style: Theme.of(context).textTheme.bodyMedium
                      ?.copyWith(color: const Color(0xFF837B90)),
                ),
                const SizedBox(height: 20),
                _JourneySummary(count: entries.length),
                const SizedBox(height: 22),
                Text(
                  'A little reflection',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                _ReflectionCard(count: entries.length),
                const SizedBox(height: 23),
                Text(
                  entries.isEmpty ? 'A note for today' : 'Your recent notes',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                if (entries.isEmpty)
                  const _FirstStepCard()
                else
                  for (final entry in entries.take(3))
                    _RecentEntryCard(entry: entry),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEAF3ED),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.eco_outlined, color: Color(0xFF678E7A)),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Progress isn’t always a straight line. Showing up for yourself is enough.',
                          style: TextStyle(
                            color: Color(0xFF5F7869),
                            height: 1.45,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _JourneySummary extends StatelessWidget {
  const _JourneySummary({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFF1ECF9), Color(0xFFF8F3F4)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.auto_awesome_rounded,
              color: Color(0xFF8872B3),
              size: 26,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$count ${count == 1 ? 'thought' : 'thoughts'} shared',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 4),
                Text(
                  count == 0
                      ? 'Your story starts whenever you’re ready.'
                      : 'Each one is a moment you made space for yourself.',
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: const Color(0xFF837B90)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ReflectionCard extends StatelessWidget {
  const _ReflectionCard({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final title = count == 0
        ? 'What would feeling a little lighter look like today?'
        : 'You made room for $count ${count == 1 ? 'thought' : 'thoughts'}.';
    final detail = count == 0
        ? 'There’s no rush to answer. You can simply let the question be here.'
        : 'Notice how it feels to give your thoughts somewhere to land.';
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(19),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F1E9),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.lightbulb_outline_rounded, color: Color(0xFFA17C4D)),
          const SizedBox(height: 11),
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF51436F),
              fontSize: 16,
              fontWeight: FontWeight.w700,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            detail,
            style: const TextStyle(
              color: Color(0xFF837B90),
              fontSize: 13,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

class _FirstStepCard extends StatelessWidget {
  const _FirstStepCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(21),
        border: Border.all(color: const Color(0xFFF0ECF5)),
      ),
      child: const Row(
        children: [
          Icon(Icons.spa_outlined, color: Color(0xFF8A76B3)),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'Your notes will find a home here whenever you feel ready.',
              style: TextStyle(color: Color(0xFF766E83), height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}

class _RecentEntryCard extends StatelessWidget {
  const _RecentEntryCard({required this.entry});

  final WorryEntry entry;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 9),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${entry.createdAt.month}/${entry.createdAt.day}/${entry.createdAt.year}',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: const Color(0xFF91899C),
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 7),
            Text(
              entry.text,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(color: const Color(0xFF494254)),
            ),
          ],
        ),
      ),
    );
  }
}
