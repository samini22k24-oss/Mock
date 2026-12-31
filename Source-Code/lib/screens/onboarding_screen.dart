import 'package:material_ui/material_ui.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({
    super.key,
    required this.isSaving,
    required this.onComplete,
  });

  final bool isSaving;
  final Future<void> Function() onComplete;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const _stepCount = 4;

  final _pageController = PageController();
  int _currentPage = 0;
  int? _selectedPlan;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isLastPage = _currentPage == _stepCount - 1;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 18),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: const BoxDecoration(
                          color: Color(0xFFEDE7F7),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.spa_rounded,
                          size: 20,
                          color: Color(0xFF7862A7),
                        ),
                      ),
                      const SizedBox(width: 9),
                      const Text(
                        'WorryWindow',
                        style: TextStyle(
                          color: Color(0xFF51436F),
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const Spacer(),
                      if (!isLastPage)
                        TextButton(
                          onPressed: widget.isSaving ? null : _finish,
                          child: const Text('Skip'),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: List.generate(
                      _stepCount,
                      (index) => Expanded(
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 220),
                          height: 4,
                          margin: const EdgeInsets.only(right: 6),
                          decoration: BoxDecoration(
                            color: index <= _currentPage
                                ? const Color(0xFF8872B3)
                                : const Color(0xFFEAE5F0),
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: PageView(
                      controller: _pageController,
                      physics: const NeverScrollableScrollPhysics(),
                      onPageChanged: (page) =>
                          setState(() => _currentPage = page),
                      children: [
                        _OnboardingPage(
                          illustration: const _WelcomeIllustration(),
                          eyebrow: 'A LITTLE SPACE FOR YOU',
                          title: 'Welcome to\nWorryWindow',
                          description: 'A gentle place to set worries down, find a little perspective, and choose what to do next.',
                          bottom: const _Reassurance(
                            icon: Icons.lock_outline_rounded,
                            text: 'Your thoughts stay in your journal on this device.',
                          ),
                        ),
                        _OnboardingPage(
                          illustration: const _WindowIllustration(),
                          eyebrow: 'THE 15-MINUTE WORRY WINDOW',
                          title: 'Not now doesn’t\nmean never.',
                          description: 'When a worry interrupts your day, jot it down and gently postpone it. Choose a time for a 15-minute worry window, then give your attention back to now.',
                          bottom: const _Reassurance(
                            icon: Icons.schedule_rounded,
                            text: 'It’s a gentle practice, not a rule. You can return to a worry whenever you need.',
                          ),
                        ),
                        _OnboardingPage(
                          illustration: const _BenefitsIllustration(),
                          eyebrow: 'A GENTLER WAY TO MEET A WORRY',
                          title: 'Make room for\nwhat matters.',
                          description: 'A little distance can help you notice which worries need action and which may feel different with time.',
                          bottom: const Column(
                            children: [
                              _BenefitRow(
                                icon: Icons.center_focus_strong_rounded,
                                text: 'Come back to the moment you’re in',
                              ),
                              SizedBox(height: 10),
                              _BenefitRow(
                                icon: Icons.lightbulb_outline_rounded,
                                text: 'See a worry with a little more clarity',
                              ),
                            ],
                          ),
                        ),
                        _OnboardingPage(
                          illustration: const _PlanIllustration(),
                          eyebrow: 'YOUR SMALL, DOABLE NEXT STEP',
                          title: 'Choose what\ncomes next.',
                          description: 'When your worry window arrives, ask: “Is there something I can do about this?” Pick the approach that feels right for you.',
                          bottom: Column(
                            children: [
                              _PlanOption(
                                selected: _selectedPlan == 0,
                                icon: Icons.turn_right_rounded,
                                title: 'I can take one small step',
                                subtitle: 'Choose one doable action, not the whole solution.',
                                onTap: () => setState(() => _selectedPlan = 0),
                              ),
                              const SizedBox(height: 10),
                              _PlanOption(
                                selected: _selectedPlan == 1,
                                icon: Icons.event_note_rounded,
                                title: 'I’ll set it aside for now',
                                subtitle:
                                    'If it isn’t in your control, let it wait.',
                                onTap: () => setState(() => _selectedPlan = 1),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      if (_currentPage > 0)
                        OutlinedButton(
                          onPressed: widget.isSaving ? null : _goBack,
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size(54, 52),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                          ),
                          child: const Icon(Icons.arrow_back_rounded),
                        ),
                      if (_currentPage > 0) const SizedBox(width: 10),
                      Expanded(
                        child: FilledButton(
                          onPressed: widget.isSaving
                              ? null
                              : isLastPage
                              ? _finish
                              : _goForward,
                          child: widget.isSaving
                              ? const SizedBox(
                                  width: 21,
                                  height: 21,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      isLastPage ? 'Let’s begin' : 'Continue',
                                    ),
                                    const SizedBox(width: 8),
                                    Icon(
                                      isLastPage
                                          ? Icons.favorite_rounded
                                          : Icons.arrow_forward_rounded,
                                      size: 18,
                                    ),
                                  ],
                                ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${_currentPage + 1} of $_stepCount',
                    style: Theme.of(context).textTheme.bodySmall
                        ?.copyWith(color: const Color(0xFF958DA0)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _goForward() {
    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOutCubic,
    );
  }

  void _goBack() {
    _pageController.previousPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOutCubic,
    );
  }

  Future<void> _finish() => widget.onComplete();
}

class _OnboardingPage extends StatelessWidget {
  const _OnboardingPage({
    required this.illustration,
    required this.eyebrow,
    required this.title,
    required this.description,
    required this.bottom,
  });

  final Widget illustration;
  final String eyebrow;
  final String title;
  final String description;
  final Widget bottom;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxHeight < 610;
        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 8),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight - 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: compact ? 12 : 28),
                SizedBox(height: compact ? 155 : 205, child: illustration),
                SizedBox(height: compact ? 17 : 22),
                Text(
                  eyebrow,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Color(0xFF8872B3),
                    fontSize: 10,
                    letterSpacing: 1.15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 9),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium
                      ?.copyWith(fontSize: compact ? 27 : 31, height: 1.12),
                ),
                const SizedBox(height: 11),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text(
                    description,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: const Color(0xFF756D82),
                      height: 1.52,
                    ),
                  ),
                ),
                SizedBox(height: compact ? 16 : 22),
                bottom,
                SizedBox(height: compact ? 14 : 22),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _WelcomeIllustration extends StatelessWidget {
  const _WelcomeIllustration();

  @override
  Widget build(BuildContext context) {
    return const _IllustrationBackdrop(
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: 28,
            left: 47,
            child: _FloatingIcon(
              icon: Icons.favorite_rounded,
              background: Color(0xFFF8E6EC),
              foreground: Color(0xFFC7899C),
            ),
          ),
          Positioned(
            top: 35,
            right: 43,
            child: _FloatingIcon(
              icon: Icons.auto_awesome_rounded,
              background: Color(0xFFF8F0DF),
              foreground: Color(0xFFBB9964),
            ),
          ),
          Positioned(
            bottom: 30,
            left: 69,
            child: _FloatingIcon(
              icon: Icons.spa_rounded,
              background: Color(0xFFE6F0E8),
              foreground: Color(0xFF789783),
            ),
          ),
          Positioned(
            bottom: 28,
            right: 66,
            child: _FloatingIcon(
              icon: Icons.cloud_outlined,
              background: Color(0xFFE8E6F3),
              foreground: Color(0xFF8277A4),
            ),
          ),
          _WindowFrame(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.wb_twilight_rounded,
                  color: Color(0xFF9A82BC),
                  size: 42,
                ),
                SizedBox(height: 5),
                Text(
                  'a softer space',
                  style: TextStyle(
                    color: Color(0xFF76658E),
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _WindowIllustration extends StatelessWidget {
  const _WindowIllustration();

  @override
  Widget build(BuildContext context) {
    return const _IllustrationBackdrop(
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: 25,
            left: 76,
            child: _FloatingIcon(
              icon: Icons.more_horiz_rounded,
              background: Color(0xFFF8F0DF),
              foreground: Color(0xFFBB9964),
            ),
          ),
          Positioned(
            bottom: 31,
            right: 63,
            child: _FloatingIcon(
              icon: Icons.schedule_rounded,
              background: Color(0xFFE8E6F3),
              foreground: Color(0xFF8277A4),
            ),
          ),
          _WindowFrame(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.cloud_queue_rounded,
                  color: Color(0xFF9A82BC),
                  size: 39,
                ),
                SizedBox(height: 5),
                Text(
                  'there’s time for this',
                  style: TextStyle(
                    color: Color(0xFF76658E),
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BenefitsIllustration extends StatelessWidget {
  const _BenefitsIllustration();

  @override
  Widget build(BuildContext context) {
    return const _IllustrationBackdrop(
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: 28,
            left: 57,
            child: _FloatingIcon(
              icon: Icons.center_focus_strong_rounded,
              background: Color(0xFFE6F0E8),
              foreground: Color(0xFF789783),
            ),
          ),
          Positioned(
            top: 33,
            right: 57,
            child: _FloatingIcon(
              icon: Icons.lightbulb_outline_rounded,
              background: Color(0xFFF8F0DF),
              foreground: Color(0xFFBB9964),
            ),
          ),
          _WindowFrame(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.filter_vintage_rounded,
                  color: Color(0xFF9A82BC),
                  size: 42,
                ),
                SizedBox(height: 5),
                Text(
                  'room to breathe',
                  style: TextStyle(
                    color: Color(0xFF76658E),
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PlanIllustration extends StatelessWidget {
  const _PlanIllustration();

  @override
  Widget build(BuildContext context) {
    return const _IllustrationBackdrop(
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: 26,
            left: 67,
            child: _FloatingIcon(
              icon: Icons.check_rounded,
              background: Color(0xFFE6F0E8),
              foreground: Color(0xFF789783),
            ),
          ),
          Positioned(
            bottom: 28,
            right: 68,
            child: _FloatingIcon(
              icon: Icons.edit_note_rounded,
              background: Color(0xFFF8E6EC),
              foreground: Color(0xFFC7899C),
            ),
          ),
          _WindowFrame(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.route_rounded, color: Color(0xFF9A82BC), size: 42),
                SizedBox(height: 5),
                Text(
                  'one step at a time',
                  style: TextStyle(
                    color: Color(0xFF76658E),
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _IllustrationBackdrop extends StatelessWidget {
  const _IllustrationBackdrop({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AspectRatio(
        aspectRatio: 1.55,
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF5F1FA),
            borderRadius: BorderRadius.circular(32),
          ),
          child: child,
        ),
      ),
    );
  }
}

class _WindowFrame extends StatelessWidget {
  const _WindowFrame({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 139,
      height: 137,
      padding: const EdgeInsets.only(top: 14),
      decoration: BoxDecoration(
        color: const Color(0xFFDCD2EF),
        borderRadius: BorderRadius.circular(21),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF81709E).withValues(alpha: 0.13),
            blurRadius: 16,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: Container(
        margin: const EdgeInsets.fromLTRB(7, 0, 7, 7),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFFCFAFF), Color(0xFFF7F1FA)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: child,
      ),
    );
  }
}

class _FloatingIcon extends StatelessWidget {
  const _FloatingIcon({
    required this.icon,
    required this.background,
    required this.foreground,
  });

  final IconData icon;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(color: background, shape: BoxShape.circle),
      child: Icon(icon, size: 18, color: foreground),
    );
  }
}

class _Reassurance extends StatelessWidget {
  const _Reassurance({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
      decoration: BoxDecoration(
        color: const Color(0xFFF2F0FA),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF81709E), size: 18),
          const SizedBox(width: 9),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: Color(0xFF766E83),
                fontSize: 12,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BenefitRow extends StatelessWidget {
  const _BenefitRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 27,
          height: 27,
          decoration: const BoxDecoration(
            color: Color(0xFFEDE7F7),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 15, color: const Color(0xFF7862A7)),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: Color(0xFF655D70),
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}

class _PlanOption extends StatelessWidget {
  const _PlanOption({
    required this.selected,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final bool selected;
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final foreground = selected
        ? const Color(0xFF66558C)
        : const Color(0xFF766E83);
    return Semantics(
      button: true,
      selected: selected,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFF0EAF8) : Colors.white,
          border: Border.all(
            color: selected ? const Color(0xFF9A86C2) : const Color(0xFFEAE5F0),
            width: selected ? 1.5 : 1,
          ),
          borderRadius: BorderRadius.circular(17),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(17),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
            child: Row(
              children: [
                Icon(icon, color: foreground, size: 21),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          color: const Color(0xFF51436F),
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          color: Color(0xFF837B90),
                          fontSize: 11,
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
                if (selected)
                  const Icon(
                    Icons.check_circle_rounded,
                    color: Color(0xFF7862A7),
                    size: 19,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
