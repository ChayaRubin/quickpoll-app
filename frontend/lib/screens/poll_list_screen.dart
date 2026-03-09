import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants.dart';
import '../providers/poll_provider.dart';
import '../models/poll.dart';
import '../widgets/poll_card.dart';
import 'activity_screen.dart';
import 'create_poll_screen.dart';
import 'home_screen.dart';
import 'poll_detail_screen.dart';
import 'profile_tab_screen.dart';

class PollListScreen extends StatefulWidget {
  const PollListScreen({super.key});

  @override
  State<PollListScreen> createState() => _PollListScreenState();
}

class _PollListScreenState extends State<PollListScreen> {
  int _selectedIndex = 1;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PollProvider>().loadPolls();
    });
  }

  @override
  Widget build(BuildContext context) {
    const List<String> _titles = ['QuickPoll', 'Polls', 'Activity', 'Profile'];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          HomeScreen(
            onBrowsePolls: () => setState(() => _selectedIndex = 1),
            onCreatePoll: () async {
              final created = await Navigator.of(context).push<bool>(
                MaterialPageRoute(builder: (_) => const CreatePollScreen()),
              );
              if (created == true && context.mounted) {
                context.read<PollProvider>().loadPolls();
                setState(() => _selectedIndex = 1);
              }
            },
          ),
          _PollsBody(
            onTapPoll: (poll) => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => PollDetailScreen(pollId: poll.id),
              ),
            ),
          ),
          const ActivityScreen(),
          const ProfileTabScreen(),
        ],
      ),
      floatingActionButton: _selectedIndex == 1
          ? FloatingActionButton(
              onPressed: () async {
                final created = await Navigator.of(context).push<bool>(
                  MaterialPageRoute(builder: (_) => const CreatePollScreen()),
                );
                if (created == true && context.mounted) {
                  context.read<PollProvider>().loadPolls();
                }
              },
              backgroundColor: AppColors.primary,
              child: const Icon(Icons.add, color: Colors.white),
            )
          : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.poll_outlined), label: 'Polls'),
          NavigationDestination(icon: Icon(Icons.history), label: 'Activity'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}

class _PollsBody extends StatelessWidget {
  const _PollsBody({required this.onTapPoll});

  final void Function(Poll poll) onTapPoll;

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
                  Icon(Icons.poll_outlined, size: 64, color: Colors.grey[400]),
                  const SizedBox(height: kSpacingS),
                  Text(
                    'No polls yet. Create one!',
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
                  onTap: () => onTapPoll(poll),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
