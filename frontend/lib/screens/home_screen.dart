import 'package:flutter/material.dart';
import '../core/constants.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    this.onBrowsePolls,
    this.onCreatePoll,
  });

  final VoidCallback? onBrowsePolls;
  final VoidCallback? onCreatePoll;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(kSpacingL),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.how_to_vote, size: 80, color: AppColors.primary),
            const SizedBox(height: kSpacingM),
            const Text(
              'QuickPoll',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: AppColors.text,
              ),
            ),
            const SizedBox(height: kSpacingXS),
            Text(
              'Create polls and vote in seconds.',
              style: TextStyle(fontSize: 16, color: Colors.grey[700]),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: kSpacingL),
            if (onBrowsePolls != null)
              FilledButton(
                onPressed: onBrowsePolls,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(kButtonRadius),
                  ),
                ),
                child: const Text('Browse polls'),
              ),
            if (onCreatePoll != null) ...[
              const SizedBox(height: kSpacingS),
              OutlinedButton(
                onPressed: onCreatePoll,
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(kButtonRadius),
                  ),
                ),
                child: const Text('Create a poll'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
