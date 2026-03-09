import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants.dart';
import '../providers/poll_provider.dart';
import '../widgets/poll_card.dart';
import 'poll_detail_screen.dart';

/// Shows recent polls (same data as Polls tab, framed as "Activity").
class ActivityScreen extends StatelessWidget {
  const ActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<PollProvider>(
      builder: (context, provider, _) {
        if (provider.loading && provider.polls.isEmpty) {
          return const Center(child: CircularProgressIndicator(color: AppColors.primary));
        }
        if (provider.error != null && provider.polls.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(kSpacingM),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(provider.error!, textAlign: TextAlign.center),
                  const SizedBox(height: kSpacingS),
                  FilledButton(
                    onPressed: () => provider.loadPolls(),
                    style: FilledButton.styleFrom(backgroundColor: AppColors.primary),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          );
        }
        if (provider.polls.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(kSpacingM),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.history, size: 64, color: Colors.grey[400]),
                  const SizedBox(height: kSpacingS),
                  Text(
                    'No activity yet.\nCreate or vote on a poll.',
                    style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        }
        return RefreshIndicator(
          onRefresh: () => provider.loadPolls(),
          color: AppColors.primary,
          child: ListView.builder(
            padding: const EdgeInsets.all(kSpacingS),
            itemCount: provider.polls.length,
            itemBuilder: (context, i) {
              final poll = provider.polls[i];
              return Padding(
                padding: const EdgeInsets.only(bottom: kSpacingS),
                child: PollCard(
                  poll: poll,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => PollDetailScreen(pollId: poll.id),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
