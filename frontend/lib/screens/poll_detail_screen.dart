import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../core/constants.dart';
import '../models/poll.dart';
import '../providers/auth_provider.dart';
import '../providers/poll_provider.dart';
import '../widgets/option_tile.dart';
import 'auth_screen.dart';

class PollDetailScreen extends StatefulWidget {
  const PollDetailScreen({super.key, required this.pollId});

  final int pollId;

  @override
  State<PollDetailScreen> createState() => _PollDetailScreenState();
}

class _PollDetailScreenState extends State<PollDetailScreen> {
  int? _selectedOptionId;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PollProvider>().loadPoll(widget.pollId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Poll'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () => _confirmDelete(context),
          ),
        ],
      ),
      body: Consumer<PollProvider>(
        builder: (context, provider, _) {
          if (provider.loading && provider.currentPoll == null) {
            return const Center(child: CircularProgressIndicator(color: AppColors.primary));
          }
          if (provider.error != null && provider.currentPoll == null) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(kSpacingM),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(provider.error!, textAlign: TextAlign.center),
                    const SizedBox(height: kSpacingS),
                    FilledButton(
                      onPressed: () => provider.loadPoll(widget.pollId),
                      style: FilledButton.styleFrom(backgroundColor: AppColors.primary),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            );
          }
          final poll = provider.currentPoll;
          if (poll == null) return const SizedBox.shrink();

          return SingleChildScrollView(
            padding: const EdgeInsets.all(kSpacingS),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(kCardRadius),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(kSpacingS),
                    child: Text(
                      poll.question,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: AppColors.text,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: kSpacingM),
                const Text(
                  'Poll Results',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.text,
                  ),
                ),
                const SizedBox(height: kSpacingXS),
                if (poll.options.isNotEmpty && poll.totalVotes > 0) ...[
                  SizedBox(
                    height: 180,
                    child: PieChart(
                      PieChartData(
                        sections: List<PieChartSectionData>.from(_buildPieSections(poll)),
                        sectionsSpace: 2,
                        centerSpaceRadius: 44,
                      ),
                    ),
                  ),
                  const SizedBox(height: kSpacingS),
                  _buildChartLegend(poll),
                  const SizedBox(height: kSpacingM),
                ],
                const Text(
                  'Vote',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.text,
                  ),
                ),
                const SizedBox(height: kSpacingXS),
                ...poll.options.map(
                  (opt) => Padding(
                    padding: const EdgeInsets.only(bottom: kSpacingXS),
                    child: OptionTile(
                      option: opt,
                      selected: _selectedOptionId == opt.id,
                      showVoteCount: false,
                      onVote: () => setState(() => _selectedOptionId = opt.id),
                    ),
                  ),
                ),
                const SizedBox(height: kSpacingL),
                FilledButton(
                  onPressed: _selectedOptionId == null
                      ? null
                      : () => _submitVote(context),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.accent,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(kButtonRadius),
                    ),
                  ),
                  child: const Text('Submit Vote'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  /// One unique color per option — no limit on how many options (ללא הגבלה).
  /// Spreads hue evenly around the color wheel so each option is always different.
  static Color _colorForOptionIndex(int index, int total) {
    if (total <= 0) return AppColors.primary;
    final hue = (index / total) * 360.0 % 360.0;
    return HSVColor.fromAHSV(1, hue, 0.75, 0.92).toColor();
  }

  List<PieChartSectionData> _buildPieSections(Poll poll) {
    final int total = poll.totalVotes;
    if (total == 0) return <PieChartSectionData>[];
    final int n = poll.options.length;

    final List<PieChartSectionData> out = <PieChartSectionData>[];
    for (int i = 0; i < n; i++) {
      final opt = poll.options[i];
      final int pct = (opt.votesCount / total * 100).round();
      out.add(
        PieChartSectionData(
          value: opt.votesCount.toDouble(),
          title: '$pct%',
          color: _colorForOptionIndex(i, n),
          radius: 52,
          titleStyle: const TextStyle(
            fontSize: 12,
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      );
    }
    return out;
  }

  Widget _buildChartLegend(Poll poll) {
    final int total = poll.totalVotes;
    final int n = poll.options.length;
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(kCardRadius)),
      child: Padding(
        padding: const EdgeInsets.all(kSpacingS),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: kSpacingXS),
            ...List.generate(poll.options.length, (i) {
              final opt = poll.options[i];
              final int pct = total > 0 ? (opt.votesCount / total * 100).round() : 0;
              final color = _colorForOptionIndex(i, n);
              return Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  children: [
                    Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        opt.text,
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppColors.text,
                          fontWeight: FontWeight.w500,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      '$pct%',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Future<void> _submitVote(BuildContext context) async {
    if (_selectedOptionId == null) return;
    final auth = context.read<AuthProvider>();
    if (!auth.isAuthenticated) {
      final loggedIn = await Navigator.of(context).push<bool>(
        MaterialPageRoute(builder: (_) => const AuthScreen()),
      );
      if (loggedIn != true && !auth.isAuthenticated) {
        return;
      }
    }
    final provider = context.read<PollProvider>();
    final ok = await provider.vote(widget.pollId, _selectedOptionId!);
    if (!context.mounted) return;
    if (ok) {
      setState(() => _selectedOptionId = null);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vote submitted!'), backgroundColor: AppColors.accent),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(provider.error ?? 'Failed to submit vote'), backgroundColor: Colors.red),
      );
    }
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete poll?'),
        content: const Text('This cannot be undone.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    final provider = context.read<PollProvider>();
    final ok = await provider.deletePoll(widget.pollId);
    if (!context.mounted) return;
    if (ok) {
      provider.clearCurrentPoll();
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Poll deleted'), backgroundColor: AppColors.accent),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(provider.error ?? 'Failed to delete'), backgroundColor: Colors.red),
      );
    }
  }
}
