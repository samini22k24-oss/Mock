import 'package:material_ui/material_ui.dart';

import '../models/worry_entry.dart';

class JournalScreen extends StatelessWidget {
  const JournalScreen({
    super.key,
    required this.entries,
    required this.onAdd,
    required this.onDelete,
  });

  final List<WorryEntry> entries;
  final ValueChanged<String> onAdd;
  final ValueChanged<WorryEntry> onDelete;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(22, 24, 22, 16),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 620),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Your journal',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 7),
                  Text(
                    'No pressure to make sense of it all. Just start.',
                    style: Theme.of(context).textTheme.bodyMedium
                        ?.copyWith(color: const Color(0xFF837B90)),
                  ),
                  const SizedBox(height: 17),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () => _openComposer(context),
                      icon: const Icon(Icons.add_rounded),
                      label: const Text('Make a little space'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Expanded(
          child: entries.isEmpty
              ? _EmptyJournal(onWrite: () => _openComposer(context))
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(22, 4, 22, 24),
                  itemCount: entries.length,
                  itemBuilder: (context, index) {
                    final entry = entries[index];
                    return Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 620),
                        child: _EntryCard(
                          entry: entry,
                          onDelete: () => _confirmDelete(context, entry),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Future<void> _openComposer(BuildContext context) async {
    final text = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const _JournalComposer(),
    );
    if (text != null && text.trim().isNotEmpty) onAdd(text.trim());
  }

  Future<void> _confirmDelete(BuildContext context, WorryEntry entry) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Let this note go?'),
        content: const Text(
          'This journal note will be removed from your journal.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Keep it'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (shouldDelete == true) onDelete(entry);
  }
}

class _EmptyJournal extends StatelessWidget {
  const _EmptyJournal({required this.onWrite});

  final VoidCallback onWrite;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(28, 12, 28, 32),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 340),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 110,
                height: 110,
                decoration: const BoxDecoration(
                  color: Color(0xFFF0EAF8),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.markunread_mailbox_outlined,
                  size: 46,
                  color: Color(0xFF8975B1),
                ),
              ),
              const SizedBox(height: 21),
              Text(
                'This page is yours.',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                'Write down what’s weighing on you. You can decide what to do with it later.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(color: const Color(0xFF837B90)),
              ),
              const SizedBox(height: 15),
              TextButton(
                onPressed: onWrite,
                child: const Text('Write your first note'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EntryCard extends StatelessWidget {
  const _EntryCard({required this.entry, required this.onDelete});

  final WorryEntry entry;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final date = entry.createdAt;
    final dateLabel =
        '${_month(date.month)} ${date.day} · ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(18, 15, 8, 15),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    dateLabel,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: const Color(0xFF91899C),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 9),
                  Text(
                    entry.text,
                    style: Theme.of(context).textTheme.bodyLarge
                        ?.copyWith(color: const Color(0xFF494254)),
                  ),
                ],
              ),
            ),
            IconButton(
              tooltip: 'Delete note',
              onPressed: onDelete,
              icon: const Icon(Icons.more_horiz_rounded),
              color: const Color(0xFF8A8295),
            ),
          ],
        ),
      ),
    );
  }

  String _month(int month) => const [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ][month - 1];
}

class _JournalComposer extends StatefulWidget {
  const _JournalComposer();

  @override
  State<_JournalComposer> createState() => _JournalComposerState();
}

class _JournalComposerState extends State<_JournalComposer> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: Container(
        padding: const EdgeInsets.fromLTRB(22, 12, 22, 24),
        decoration: const BoxDecoration(
          color: Color(0xFFFCFAFF),
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 38,
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFFD8D1E2),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
              const SizedBox(height: 22),
              Text(
                'What’s on your mind?',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 7),
              Text(
                'This is a judgment-free space. Take your time.',
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(color: const Color(0xFF837B90)),
              ),
              const SizedBox(height: 17),
              TextField(
                controller: _controller,
                autofocus: true,
                minLines: 5,
                maxLines: 8,
                maxLength: 1000,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  hintText: 'Let the thoughts out, just as they are…',
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: const BorderSide(color: Color(0xFFEAE5F0)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: const BorderSide(color: Color(0xFFEAE5F0)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: const BorderSide(color: Color(0xFF9A86C2)),
                  ),
                ),
              ),
              const SizedBox(height: 9),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () {
                    final text = _controller.text.trim();
                    if (text.isNotEmpty) Navigator.pop(context, text);
                  },
                  child: const Text('Leave it here'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
