import 'package:flutter/material.dart';
import '../core/constants.dart';
import '../models/option.dart';
import '../models/poll.dart';

class ResultBar extends StatelessWidget {
  const ResultBar({
    super.key,
    required this.option,
    required this.poll,
  });

  final Option option;
  final Poll poll;

  @override
  Widget build(BuildContext context) {
    final total = poll.totalVotes;
    final pct = total > 0 ? (option.votesCount / total) : 0.0;
    return Padding(
      padding: const EdgeInsets.only(bottom: kSpacingXS),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                option.text,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.text,
                ),
              ),
              Text(
                total > 0 ? '${option.votesCount} (${(pct * 100).round()}%)' : '${option.votesCount}',
                style: TextStyle(fontSize: 13, color: Colors.grey[700]),
              ),
            ],
          ),
          const SizedBox(height: 4),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: pct,
              minHeight: 8,
              backgroundColor: Colors.grey[200],
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
            ),
          ),
        ],
      ),
    );
  }
}
