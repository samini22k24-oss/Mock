import 'package:material_ui/material_ui.dart';

class CalmScreen extends StatefulWidget {
  const CalmScreen({super.key});

  @override
  State<CalmScreen> createState() => _CalmScreenState();
}

class _CalmScreenState extends State<CalmScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _breathingController;

  @override
  void initState() {
    super.initState();
    _breathingController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    );
  }

  @override
  void dispose() {
    _breathingController.dispose();
    super.dispose();
  }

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
                  'Find your calm',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 7),
                Text(
                  'A small pause can help you feel a little more grounded.',
                  style: Theme.of(context).textTheme.bodyMedium
                      ?.copyWith(color: const Color(0xFF837B90)),
                ),
                const SizedBox(height: 20),
                _BreathingCard(
                  controller: _breathingController,
                  onToggle: _toggleBreathing,
                ),
                const SizedBox(height: 25),
                Text(
                  'Gentle ways to reset',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                const _CalmTipCard(
                  icon: Icons.self_improvement_rounded,
                  color: Color(0xFF8A76B3),
                  background: Color(0xFFF0EAF8),
                  title: 'Ground yourself',
                  description: 'Notice 5 things you see, 4 you can touch, and 3 you can hear.',
                  duration: '1 MIN',
                ),
                const SizedBox(height: 11),
                const _CalmTipCard(
                  icon: Icons.nature_outlined,
                  color: Color(0xFF678E7A),
                  background: Color(0xFFEAF3ED),
                  title: 'Step outside',
                  description: 'Feel the air on your skin. Let your attention rest on one small detail.',
                  duration: '2 MIN',
                ),
                const SizedBox(height: 11),
                const _CalmTipCard(
                  icon: Icons.edit_note_rounded,
                  color: Color(0xFF987956),
                  background: Color(0xFFF6F0E7),
                  title: 'Name the feeling',
                  description: 'Try saying, “I’m noticing that I feel…” without needing to change it.',
                  duration: '30 SEC',
                ),
                const SizedBox(height: 18),
                Text(
                  'Take what feels helpful. Leave the rest.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: const Color(0xFF9A92A5),
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _toggleBreathing() {
    if (_breathingController.isAnimating) {
      _breathingController.stop();
      _breathingController.value = 0;
    } else {
      _breathingController.repeat(reverse: true);
    }
    setState(() {});
  }
}

class _BreathingCard extends StatelessWidget {
  const _BreathingCard({required this.controller, required this.onToggle});

  final AnimationController controller;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final isRunning = controller.isAnimating;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(18, 19, 18, 18),
      decoration: BoxDecoration(
        color: const Color(0xFFF3EFFA),
        borderRadius: BorderRadius.circular(26),
      ),
      child: Column(
        children: [
          Text(
            'A moment to breathe',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 5),
          Text(
            'Follow the circle. There’s nowhere else to be.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium
                ?.copyWith(color: const Color(0xFF837B90)),
          ),
          const SizedBox(height: 18),
          AnimatedBuilder(
            animation: controller,
            builder: (context, child) {
              final progress = controller.value;
              return SizedBox(
                height: 164,
                child: Center(
                  child: Container(
                    width: 122 + (progress * 24),
                    height: 122 + (progress * 24),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0xFFDCD2EF),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF8A76B3)
                              .withValues(alpha: 0.13),
                          blurRadius: 22,
                          spreadRadius: 5 + progress * 5,
                        ),
                      ],
                    ),
                    child: Container(
                      margin: const EdgeInsets.all(13),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFF8A76B3),
                      ),
                      child: Center(
                        child: Text(
                          !isRunning
                              ? 'Ready?'
                              : progress < 0.5
                              ? 'Breathe in'
                              : 'Breathe out',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 11),
          OutlinedButton.icon(
            onPressed: onToggle,
            icon: Icon(
              isRunning ? Icons.stop_rounded : Icons.play_arrow_rounded,
            ),
            label: Text(
              isRunning ? 'Finish breathing' : 'Start a breathing pause',
            ),
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFF66558C),
              side: const BorderSide(color: Color(0xFFD7CDE8)),
              minimumSize: const Size(48, 48),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CalmTipCard extends StatelessWidget {
  const _CalmTipCard({
    required this.icon,
    required this.color,
    required this.background,
    required this.title,
    required this.description,
    required this.duration,
  });

  final IconData icon;
  final Color color;
  final Color background;
  final String title;
  final String description;
  final String duration;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Row(
          children: [
            Container(
              width: 45,
              height: 45,
              decoration: BoxDecoration(
                color: background,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: Theme.of(context).textTheme.bodySmall
                        ?.copyWith(color: const Color(0xFF837B90), height: 1.4),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Text(
              duration,
              style: const TextStyle(
                color: Color(0xFF958DA0),
                fontSize: 10,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
